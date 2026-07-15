#!/usr/bin/env python3
"""
Estimate hours worked in the current sprint by analysing git commits,
match them to ADO work items, and suggest tasks that may be missing.

Requires:
    AZURE_DEVOPS_ORG_URL, AZURE_DEVOPS_PROJECT, AZURE_DEVOPS_TEAM,
    AZURE_DEVOPS_PAT, GIT_WORK_DIR (default: parent of this script's repo),
    GIT_AUTHOR (default: first part of display name from ADO profile)
"""

import os
import pathlib
import subprocess
import urllib3
from collections import defaultdict
from datetime import datetime, timezone

from azure.devops.connection import Connection
from azure.devops.v7_1.work_item_tracking.models import Wiql, TeamContext
from azure.devops.v7_0.work.models import TeamContext as WorkTeamContext
from msrest.authentication import BasicAuthentication
from dotenv import load_dotenv

urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)

load_dotenv()

ORG_URL  = os.getenv("AZURE_DEVOPS_ORG_URL", "")
PROJECT  = os.getenv("AZURE_DEVOPS_PROJECT", "")
TEAM     = os.getenv("AZURE_DEVOPS_TEAM", "").strip()
PAT      = os.getenv("AZURE_DEVOPS_PAT", "")
# Default: the immediate child of the home directory that contains cwd
#   e.g. cwd = C:\Users\dhuu\work\build-deploy-template-library -> C:\Users\dhuu\work
_home = pathlib.Path.home()
_cwd  = pathlib.Path.cwd()
try:
    _relative_to_home = _cwd.relative_to(_home)
    # Use the first component under home, if any; otherwise fall back to home itself
    _default_work_dir = str(_home / _relative_to_home.parts[0]) if _relative_to_home.parts else str(_home)
except ValueError:
    # If cwd is not under the home directory, fall back to using cwd itself
    _default_work_dir = str(_cwd)

WORK_DIR = os.getenv("GIT_WORK_DIR", _default_work_dir)
def get_default_git_author():
    try:

        author = subprocess.check_output([
            "git", "config", "--global", "user.name"
        ], stderr=subprocess.DEVNULL, text=True).strip()
        if author:
            return author
        else:
            raise RuntimeError("git global user.name is not set. Please set GIT_AUTHOR or configure git user.name globally.")
    except Exception as e:
        raise RuntimeError(f"Failed to retrieve git global user.name using 'git config --global user.name': {e}. Set GIT_AUTHOR explicitly or configure git user.name globally.")

GIT_AUTHOR = os.getenv("GIT_AUTHOR", get_default_git_author())

if not all([ORG_URL, PROJECT, TEAM, PAT]):
    raise ValueError("Missing required env vars: AZURE_DEVOPS_ORG_URL, PROJECT, TEAM, PAT")

# ---------------------------------------------------------------------------
# ADO connection
# ---------------------------------------------------------------------------
creds      = BasicAuthentication("", PAT)
conn       = Connection(base_url=ORG_URL, creds=creds)
wit_client = conn.clients.get_work_item_tracking_client()
work_client = conn.clients.get_work_client()

# ---------------------------------------------------------------------------
# 1. Get current sprint dates
# ---------------------------------------------------------------------------
team_ctx   = WorkTeamContext(project=PROJECT, team=TEAM)
iterations = work_client.get_team_iterations(team_ctx, timeframe="current")

if not iterations:
    raise RuntimeError(f"No current iteration found for team '{TEAM}'")

sprint       = iterations[0]
sprint_name  = sprint.name
sprint_path  = sprint.path
sprint_start = sprint.attributes.start_date
sprint_end   = sprint.attributes.finish_date

# Normalise to date objects
if hasattr(sprint_start, "date"):
    sprint_start = sprint_start.date()
if hasattr(sprint_end, "date"):
    sprint_end = sprint_end.date()

print(f"Sprint : {sprint_name}")
print(f"Dates  : {sprint_start}  to  {sprint_end}")
print(f"Author : {GIT_AUTHOR}  |  Work dir: {WORK_DIR}")
print()

# ---------------------------------------------------------------------------
# 2. Fetch work items assigned to @Me in this sprint (Tasks only for hours)
# ---------------------------------------------------------------------------
wiql = Wiql(query=f"""
    SELECT [System.Id]
    FROM WorkItems
    WHERE [System.TeamProject] = '{PROJECT}'
      AND [System.AssignedTo] = @Me
      AND [System.IterationPath] = '{sprint_path}'
    ORDER BY [System.WorkItemType], [System.State]
""")
tc = TeamContext(project=PROJECT, team=TEAM)
result = wit_client.query_by_wiql(wiql, team_context=tc, top=200)
all_ids = [wi.id for wi in result.work_items]

all_items = wit_client.get_work_items(all_ids, fields=[
    "System.Id", "System.WorkItemType", "System.State", "System.Title",
    "Custom.CompletedWork", "Microsoft.VSTS.Scheduling.RemainingWork",
])

# Separate tasks (have hours) from other types
tasks       = [i for i in all_items if i.fields.get("System.WorkItemType") == "Task"]
other_items = [i for i in all_items if i.fields.get("System.WorkItemType") != "Task"]

# ---------------------------------------------------------------------------
# 3. Build keyword -> work-item mapping from task titles
#    Keywords are derived from the task title and used to match repo names
# ---------------------------------------------------------------------------
def title_keywords(title: str) -> list[str]:
    """Extract meaningful lowercase tokens from a work item title."""
    import re
    # strip ADO prefixes like TASK2605, MEET2605
    title = re.sub(r'\b(TASK|MEET)\d+\b', '', title, flags=re.IGNORECASE)
    tokens = re.findall(r'[a-z0-9]+', title.lower())
    # drop very short / generic tokens
    stop = {"w1", "w2", "the", "for", "and", "to", "in", "of",
            "a", "on", "with", "pr", "from", "into", "fix", "add", "update"}
    # Allow callers to extend stopwords via environment variable, e.g.:
    # ESTIMATE_SPRINT_STOPWORDS="duy,foo,bar"
    extra_stopwords = os.getenv("ESTIMATE_SPRINT_STOPWORDS")
    if extra_stopwords:
        stop |= {w.strip().lower() for w in extra_stopwords.split(",") if w.strip()}
    return [t for t in tokens if len(t) > 2 and t not in stop]

task_keywords: dict[int, list[str]] = {}
for item in tasks:
    wid   = item.fields["System.Id"]
    title = item.fields.get("System.Title", "")
    task_keywords[wid] = title_keywords(title)

def best_task_match(repo: str) -> list[int]:
    """Return task IDs whose keywords best overlap with the repo name."""
    repo_tokens = set(repo.lower().replace("-", " ").replace("_", " ").split())
    scores: dict[int, int] = {}
    for wid, kws in task_keywords.items():
        score = sum(1 for k in kws if k in repo_tokens or
                    any(k in rt for rt in repo_tokens))
        if score > 0:
            scores[wid] = score
    if not scores:
        return []
    max_score = max(scores.values())
    return [wid for wid, s in scores.items() if s == max_score]

# ---------------------------------------------------------------------------
# 4. Scan git repos for commits since sprint start
# ---------------------------------------------------------------------------
git_repos = [
    d for d in os.listdir(WORK_DIR)
    if os.path.isdir(os.path.join(WORK_DIR, d, ".git"))
]

# commits: repo → date → list of (datetime, message)
commits_by_repo: dict[str, dict] = defaultdict(lambda: defaultdict(list))

for repo in sorted(git_repos):
    repo_path = os.path.join(WORK_DIR, repo)
    try:
        out = subprocess.check_output(
            ["git", "log", f"--author={GIT_AUTHOR}",
             f"--since={sprint_start}", f"--until={sprint_end}",
             "--format=%ai|%s", "--all"],
            cwd=repo_path, stderr=subprocess.DEVNULL, text=True,
        ).strip()
        if out:
            for line in out.splitlines():
                parts = line.split("|", 1)
                if len(parts) == 2:
                    dt  = datetime.fromisoformat(parts[0].strip())
                    msg = parts[1].strip()
                    commits_by_repo[repo][dt.date()].append((dt, msg))
    except Exception:
        pass

# ---------------------------------------------------------------------------
# 5. Estimate hours per repo per day
#    Method: (last_commit_time - first_commit_time) + 0.5h baseline
# ---------------------------------------------------------------------------
# repo_hours[repo] = total estimated hours
repo_hours: dict[str, float] = defaultdict(float)
# daily_detail[repo][date] = (est_hours, [(time, msg), ...])
daily_detail: dict[str, dict] = {}

for repo, days in commits_by_repo.items():
    daily_detail[repo] = {}
    for day, entries in sorted(days.items()):
        times = [e[0] for e in entries]
        span  = (max(times) - min(times)).total_seconds() / 3600
        est   = round(max(span + 0.5, 0.5), 1)
        repo_hours[repo] += est
        daily_detail[repo][day] = (est, sorted(entries, key=lambda x: x[0]))

# ---------------------------------------------------------------------------
# 6. Match repos to work items; accumulate hours per task
# ---------------------------------------------------------------------------
task_commit_hours: dict[int, float] = defaultdict(float)
unmatched_repos: list[str] = []

repo_to_tasks: dict[str, list[int]] = {}
for repo in repo_hours:
    matched = best_task_match(repo)
    repo_to_tasks[repo] = matched
    if matched:
        share = repo_hours[repo] / len(matched)
        for wid in matched:
            task_commit_hours[wid] += share
    else:
        unmatched_repos.append(repo)

# ---------------------------------------------------------------------------
# 7. Print report
# ---------------------------------------------------------------------------
print("=" * 90)
print("COMMIT ACTIVITY")
print("=" * 90)
for repo in sorted(daily_detail):
    matched_ids = repo_to_tasks.get(repo, [])
    item_str    = ", ".join(f"#{i}" for i in matched_ids) if matched_ids else "[no match]"
    total_repo  = repo_hours[repo]
    print(f"\n  {repo}  ({total_repo:.1f}h estimated)  =>  {item_str}")
    for day, (est, entries) in sorted(daily_detail[repo].items()):
        print(f"    {day}  {est:.1f}h")
        for dt, msg in entries:
            print(f"      {dt.strftime('%H:%M')}  {msg[:75]}")

print()
print("=" * 90)
print("HOURS SUMMARY - Tasks with commit activity")
print("=" * 90)
print(f"  {'ID':<8} {'ADO Done':>8} {'Commit Est':>10} {'Rem':>6}  {'State':<13} Title")
print(f"  {'-'*80}")

total_ado  = 0.0
total_est  = 0.0
for item in tasks:
    f      = item.fields
    wid    = f["System.Id"]
    state  = f.get("System.State", "")
    title  = f.get("System.Title", "")[:50]
    ado_h  = f.get("Custom.CompletedWork") or 0
    rem_h  = f.get("Microsoft.VSTS.Scheduling.RemainingWork") or 0
    est_h  = task_commit_hours.get(wid, 0)
    total_ado += ado_h
    total_est += est_h
    ado_s  = f"{ado_h}h" if ado_h else "-"
    est_s  = f"{est_h:.1f}h" if est_h else "-"
    rem_s  = f"{rem_h}h" if rem_h else "-"
    flag   = "  << no commits" if est_h == 0 and state not in ("Done", "To Do") else ""
    print(f"  {wid:<8} {ado_s:>8} {est_s:>10} {rem_s:>6}  {state:<13} {title}{flag}")

print(f"  {'-'*80}")
print(f"  {'TOTAL':<8} {total_ado:>7}h {total_est:>9.1f}h")
# ---------------------------------------------------------------------------
# 8. Unmatched repos — may need new tasks
# ---------------------------------------------------------------------------
if unmatched_repos:
    print()
    print("=" * 90)
    print("SUGGESTED MISSING TASKS  (repos with commits but no matching work item)")
    print("=" * 90)
    for repo in unmatched_repos:
        hrs = repo_hours[repo]
        days_list = sorted(daily_detail[repo].keys())
        # Safely extract a sample of the last commit message, if available
        if not days_list:
            # No days recorded for this repo; skip showing a last commit message
            print(f"\n  Repo : {repo}  ({hrs:.1f}h)")
            print(f"  Last : (no commit details available)")
            print(f"  => Consider adding a Task in sprint '{sprint_name}' for this work")
            continue

        last_day = days_list[-1]
        _, commit_list = daily_detail[repo][last_day]   # unpack (est, [(dt, msg), ...])
        if not commit_list:
            print(f"\n  Repo : {repo}  ({hrs:.1f}h)")
            print(f"  Last : (no commit details available)")
            print(f"  => Consider adding a Task in sprint '{sprint_name}' for this work")
            continue

        sample = commit_list[-1][1]  # last commit message

        print(f"\n  Repo : {repo}  ({hrs:.1f}h)")
        print(f"  Last : {sample[:75]}")
        print(f"  => Consider adding a Task in sprint '{sprint_name}' for this work")

# ---------------------------------------------------------------------------
# 9. Tasks with no commits and still open — possible stale items
# ---------------------------------------------------------------------------
stale = [
    i for i in tasks
    if i.fields["System.Id"] not in task_commit_hours
    and i.fields.get("System.State") not in ("Done", "To Do", "Approved", "Removed")
]
if stale:
    print()
    print("=" * 90)
    print("OPEN TASKS WITH NO COMMITS THIS SPRINT")
    print("=" * 90)
    for item in stale:
        f = item.fields
        print(f"  #{f['System.Id']}  [{f.get('System.State')}]  {f.get('System.Title','')[:70]}")
