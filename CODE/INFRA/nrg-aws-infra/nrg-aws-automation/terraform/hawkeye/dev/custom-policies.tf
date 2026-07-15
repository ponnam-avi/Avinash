#########################################################
# Create an IAM Role for EC2 instance to access s3 bucket
#########################################################
resource "aws_iam_role" "EC2_S3_Access_Role" {
  name = "${local.company}-${local.brand}-${local.environment}-EC2S3AccessRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = "sts:AssumeRole",
        Effect = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}
###############################################
# Create an policy attachment for the IAM Role
###############################################
resource "aws_iam_role_policy_attachment" "EC2_S3_Access_Policy" {
  role       = aws_iam_role.EC2_S3_Access_Role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}
###################################################
#Create an instace profile for the ec2 instance
###################################################
resource "aws_iam_instance_profile" "EC2_S3_AccessProfile" {
  name = "${local.company}-${local.brand}-${local.environment}-EC2S3AccessProfile"
  role = aws_iam_role.EC2_S3_Access_Role.name
}


