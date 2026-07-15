####################
# S3 outputs
####################
output "s3_sam_artifacts_id" {
  description = "The names of the s3 bucket for ops assets"
  value       = one(module.sam-artifacts-s3[*].bucket_id)
}