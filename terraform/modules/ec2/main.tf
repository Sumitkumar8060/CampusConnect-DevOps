# EC2 Key Pair for SSH access
resource "aws_key_pair" "ec2_key" {
  key_name   = var.key_pair_name
  public_key = var.public_key_content != "" ? var.public_key_content : file(pathexpand(var.public_key_path))

  tags = merge(var.tags, {
    Name = var.key_pair_name
  })
}

# Public EC2 - Application Server
resource "aws_instance" "public_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [var.public_sg_id]

  key_name = aws_key_pair.ec2_key.key_name

  associate_public_ip_address = true

  iam_instance_profile = var.iam_instance_profile

  tags = merge(var.tags, {
    Name = "CampusConnect-Public-EC2"
  })
}

# Private EC2 - Database Server
# resource "aws_instance" "private_ec2" {
#   ami                    = var.ami_id
#   instance_type          = var.instance_type
#   subnet_id              = var.private_subnet_id
#   vpc_security_group_ids = [var.private_sg_id]

#   key_name = aws_key_pair.ec2_key.key_name

#   associate_public_ip_address = false

#   iam_instance_profile = var.iam_instance_profile

#   tags = merge(var.tags, {
#     Name = "CampusConnect-Private-EC2"
#   })
# }
