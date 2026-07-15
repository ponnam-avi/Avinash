
#The Trust Policy (data block + aws_iam_role): You cannot create an IAM role without a trust policy. 
#AWS requires you to explicitly state who (e.g., an EC2 instance, an ECS Fargate task, or another user) is allowed to assume it.

data "aws_iam_policy_document" "assume_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      identifiers = var.trusted_arns
      type        = var.policy_type
    }
  }
}

resource "aws_iam_role" "this" {
  name        = var.role_name
  description = var.role_description
  tags        = var.role_tags
  path        = var.role_path

  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
}

#Standard Permissions (attachment block): You need this to quickly grant pre-built AWS policies 
#(like AmazonS3ReadOnlyAccess) without rewriting the JSON yourself.

resource "aws_iam_role_policy_attachment" "managed_policy" {
  for_each   = toset(var.managed_policy_names)
  policy_arn = "arn:aws:iam::aws:policy/${each.key}"
  role       = aws_iam_role.this.id
}


# Custom Permissions (inline_policy block): You need this to grant highly specific permissions 
#(like access to one exact S3 bucket name) that AWS does not have a pre-built managed policy for.


resource "aws_iam_role_policy" "inline_policy" {
  for_each = var.inline_policies

  name   = each.key
  policy = each.value
  role   = aws_iam_role.this.id
}

resource "type of a resource" "name of the resource" {
  # Configuration for the resource
}
resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-unique-bucket-name"
  acl    = "private"
}

variable "iam_role_name" {
  description = "The name of the IAM role to create."
  type        = string
  default     = "my-iam-role"
}