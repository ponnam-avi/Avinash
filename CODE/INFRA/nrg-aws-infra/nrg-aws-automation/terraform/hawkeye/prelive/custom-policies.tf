#########################################################
# Create an IAM Role for EC2 instance to access s3 bucket
#########################################################
resource "aws_iam_role" "ec2_s3_access_role" {
  name = "${local.company}-${local.brand}-${local.environment}-ec2-s3-accessrole"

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
resource "aws_iam_role_policy_attachment" "ec2_s3_access_policy" {
  role       = aws_iam_role.ec2_s3_access_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}
###################################################
#Create an instace profile for the ec2 instance
###################################################
resource "aws_iam_instance_profile" "ec2_s3_access_profile" {
  name = "${local.company}-${local.brand}-${local.environment}-ec2_s3_access_profile"
  role = aws_iam_role.ec2_s3_access_role.name
}


