# IAM Role for EC2
resource "aws_iam_role" "ec2_ssm_role" {
  name = "CampusConnect-EC2-SSM-Role"

  # Allows EC2 instances to assume this IAM role
  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = merge(var.tags, {
    Name = "CampusConnect-EC2-SSM-Role"
  })
}


# Attach AWS-managed SSM policy
resource "aws_iam_role_policy_attachment" "ssm_policy" {
  role = aws_iam_role.ec2_ssm_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}


# Create IAM Instance Profile
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "CampusConnect-EC2-Instance-Profile"

  role = aws_iam_role.ec2_ssm_role.name

  tags = merge(var.tags, {
    Name = "CampusConnect-EC2-Instance-Profile"
  })
}