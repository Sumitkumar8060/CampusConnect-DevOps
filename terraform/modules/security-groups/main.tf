# --------------------------------
# 1. Public EC2 Security Group
# --------------------------------

resource "aws_security_group" "public_ec2" {
  name        = "CampusConnect-Public-EC2-SG"
  description = "Security group for public application EC2"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "CampusConnect-Public-EC2-SG"
  })
}

# Allow HTTP from internet
resource "aws_vpc_security_group_ingress_rule" "web_http" {
  security_group_id = aws_security_group.public_ec2.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}

# Allow HTTPS from internet
resource "aws_vpc_security_group_ingress_rule" "web_https" {
  security_group_id = aws_security_group.public_ec2.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}

# Allow SSH from specified public IP
resource "aws_vpc_security_group_ingress_rule" "web_ssh" {
  security_group_id = aws_security_group.public_ec2.id

  cidr_ipv4   = var.ssh_allowed_cidr
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
}

# Allow MySQL traffic to private EC2
# resource "aws_vpc_security_group_egress_rule" "web_to_database" {
#   security_group_id = aws_security_group.public_ec2.id

#   referenced_security_group_id = aws_security_group.private_ec2.id
#   from_port                    = 3306
#   to_port                      = 3306
#   ip_protocol                  = "tcp"
# }
# Allow SSH from Public EC2 to Private EC2
# resource "aws_vpc_security_group_ingress_rule" "private_ec2_ssh" {
#   security_group_id = aws_security_group.private_ec2.id

#   referenced_security_group_id = aws_security_group.public_ec2.id

#   from_port   = 22
#   to_port     = 22
#   ip_protocol = "tcp"
# }

# Allow all outbound traffic
resource "aws_vpc_security_group_egress_rule" "web_all_outbound" {
  security_group_id = aws_security_group.public_ec2.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"
}


# --------------------------------
# 2. Private EC2 Security Group
# --------------------------------

resource "aws_security_group" "private_ec2" {
  name        = "CampusConnect-Private-EC2-SG"
  description = "Security group for private MySQL database"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "CampusConnect-Private-EC2-SG"
  })
}

# Allow MySQL only from public EC2
resource "aws_vpc_security_group_ingress_rule" "private_mysql" {
  security_group_id = aws_security_group.private_ec2.id

  referenced_security_group_id = aws_security_group.public_ec2.id
  from_port                    = 3306
  to_port                      = 3306
  ip_protocol                  = "tcp"
}

# Allow outbound traffic
resource "aws_vpc_security_group_egress_rule" "private_all_outbound" {
  security_group_id = aws_security_group.private_ec2.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"
}

# --------------------------------
# 3. SSM Endpoint Security Group
# --------------------------------

resource "aws_security_group" "ssm_endpoint" {
  name        = "CampusConnect-SSM-Endpoint-SG"
  description = "Allow HTTPS from CampusConnect EC2 instances"
  vpc_id      = var.vpc_id

  tags = merge(var.tags, {
    Name = "CampusConnect-SSM-Endpoint-SG"
  })
}

# Allow HTTPS from Public EC2
resource "aws_vpc_security_group_ingress_rule" "ssm_from_public" {
  security_group_id = aws_security_group.ssm_endpoint.id

  referenced_security_group_id = aws_security_group.public_ec2.id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}

# Allow HTTPS from Private EC2
resource "aws_vpc_security_group_ingress_rule" "ssm_from_private" {
  security_group_id = aws_security_group.ssm_endpoint.id

  referenced_security_group_id = aws_security_group.private_ec2.id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}


