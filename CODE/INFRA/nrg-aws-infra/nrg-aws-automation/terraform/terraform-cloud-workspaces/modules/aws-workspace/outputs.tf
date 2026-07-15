output "workspace_id" {
  value       = tfe_workspace.this.id
  description = "The workspace external ID (e.g. ws-123abc)"
}
