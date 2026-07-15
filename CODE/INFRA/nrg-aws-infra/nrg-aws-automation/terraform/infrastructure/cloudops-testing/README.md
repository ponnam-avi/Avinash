# CloudOps Testing
This code and associated AWS account is used by CloudOps to test and verify
terraform and AWS resource changes before deploying to production if there could be a large impact.

# Resources
The code provisions a VPC, Transit Gateway, and relevant subnets and route tables.

It is meant to act as a hub account like nrg-shared-network.

A TGW attachment will be created for the cloudops-testing-spoke account.
