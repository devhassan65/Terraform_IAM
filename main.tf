

# IAM USER

resource "aws_iam_user" "user" {
  name = var.iam_user
}

# IAM GROUP

resource "aws_iam_group" "group" {
  name = var.iam_group
}

# IAM USER to GROUP

resource "aws_iam_user_group_membership" "membership" {
  user   = aws_iam_user.user.name
  groups = [aws_iam_group.group.name]
}

# Attach policies directly

resource "aws_iam_group_policy_attachment" "group_policies" {

  for_each = toset(var.iam_policies)

  group      = aws_iam_group.group.name
  policy_arn = each.value
}


# # Least-privilege policy for EC2
# resource "aws_iam_policy" "ec2_custom_policy" {
#   name        = "EC2CustomPolicy"
#   description = "Least-privilege policy for EC2 instance"

#   policy = jsonencode({
#     Version = "2012-10-17",
#     Statement = [
#       {
#         Effect = "Allow",
#         Action = [
#           "ec2:DescribeInstances",
#           "ec2:StartInstances",
#           "ec2:StopInstances",
#           "ec2:RebootInstances"
#         ],
#         Resource = "*"
#       },
#       {
#         Effect = "Allow",
#         Action = [
#           "ec2:DescribeVolumes",
#           "ec2:AttachVolume",
#           "ec2:DetachVolume"
#         ],
#         Resource = "*"
#       },
#       {
#         Effect = "Allow",
#         Action = [
#           "logs:CreateLogGroup",
#           "logs:CreateLogStream",
#           "logs:PutLogEvents"
#         ],
#         Resource = "*"
#       }
#     ]
#   })
# }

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
