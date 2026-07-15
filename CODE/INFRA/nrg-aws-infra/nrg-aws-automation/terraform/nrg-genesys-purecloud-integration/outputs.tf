####################
# S3 outputs
####################
output "s3_genesys_purecloud_bucket_id" {
  description = "The name of the s3 bucket to store Pure Cloud recordings"
  value       = aws_s3_bucket.nrg_pci_prod_genesys_purecloud.id
}