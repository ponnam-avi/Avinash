import sys
from jinja2 import Environment, FileSystemLoader
from pathlib import Path

def load_roles(file_path):
    """Load roles from an external file."""
    roles = {}
    try:
        with open(file_path, 'r') as file:
            for line in file:
                key, value = line.strip().split(':')
                roles[key.strip()] = value.strip()
    except FileNotFoundError:
        print(f"Error: Roles file '{file_path}' not found.")
        sys.exit(1)
    except Exception as e:
        print(f"Error loading roles: {e}")
        sys.exit(1)
    return roles

def task_render(roles):
    """Render Jinja2 templates."""
    cwd = Path(".")
    environment = Environment(loader=FileSystemLoader(cwd))
    j2_templates = cwd.glob(template_name)

    def render_template(template_path):
        """Render template."""
        template = environment.get_template(str(template_path))
        with open(f"_{template_path.stem}", "w") as output_file:
            output_file.write(template.render(roles=roles))

    for j2_template in j2_templates:
        render_template(j2_template)
        print(j2_template)

if len(sys.argv) != 3:
    print("Usage: python render.py <file.txt> <template.tf.j2>")
    sys.exit(1)

roles_file = sys.argv[1]
template_name = sys.argv[2]
roles = load_roles(roles_file)
task_render(roles)
