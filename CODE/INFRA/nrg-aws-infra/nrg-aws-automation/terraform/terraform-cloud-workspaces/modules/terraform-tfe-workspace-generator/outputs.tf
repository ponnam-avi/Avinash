#  Output
output "workspace_ids" {
  value       = {for workspace in tfe_workspace.nrg_workspaces: workspace.name => workspace.id}
  description = "The workspace external IDs (e.g. ws-123abc) by name"
}
