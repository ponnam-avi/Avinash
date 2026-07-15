resource "aws_ecr_repository" "vpp_image_repo" { // Create ECR repo
    name                    = "vpp_image_repo"
    image_tag_mutability    = "IMMUTABLE"

    tags = {
        "nrg:Component" = "repository-namespace"
    }
}

data "aws_ecr_image" "ecr_latest_image" {
    repository_name = "vpp_image_repo"
    most_recent     = true
}