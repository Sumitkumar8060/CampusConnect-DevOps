# Get the current AWS region
data "aws_region" "current" {}


# Create SSM VPC Interface Endpoints
resource "aws_vpc_endpoint" "ssm" {
  for_each = toset([
    "ssm",
    "ssmmessages",
    "ec2messages"
  ])

  vpc_id = var.vpc_id

  service_name = "com.amazonaws.${data.aws_region.current.region}.${each.value}"

  vpc_endpoint_type = "Interface"

  subnet_ids = var.subnet_ids

  security_group_ids = [
    var.endpoint_sg_id
  ]

  private_dns_enabled = true

  tags = merge(var.tags, {
    Name = "CampusConnect-${each.value}-Endpoint"
  })
}