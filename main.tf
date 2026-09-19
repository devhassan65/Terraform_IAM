# Provider
provider "aws" {
  region = "us-east-1"
}

# IAM USER

resource "aws_iam_user" "user" {
  name = "devops-user-hassan"
}

# IAM GROUP

resource "aws_iam_group" "group" {
  name = "DevOpsGroup-hassan"
}

# IAM USER to GROUP

resource "aws_iam_user_group_membership" "membership" {
  user   = aws_iam_user.user.name
  groups = [aws_iam_group.group.name]
}

# Attach policies directly

resource "aws_iam_group_policy_attachment" "group_policies" {

  for_each = {
    "AmazonEC2FullAccess" = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
    "AmazonS3FullAccess"  = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
  }

  group      = aws_iam_group.group.name
  policy_arn = each.value
}

# IAM ROLE FOR EC2

resource "aws_iam_role" "ec2_role" {
  name = "EC2Role-hassan"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# Attach same policies to EC2 role

resource "aws_iam_role_policy_attachment" "ec2_role_policies" {
  for_each = {
    "AmazonEC2FullAccess" = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
    "AmazonS3FullAccess"  = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
   
  }

  role       = aws_iam_role.ec2_role.name
  policy_arn = each.value
}


# INSTANCE PROFILE FOR EC2


resource "aws_iam_instance_profile" "ec2_instance_profile" {
  name = "EC2InstanceProfile-hassan"
  role = aws_iam_role.ec2_role.name
}
