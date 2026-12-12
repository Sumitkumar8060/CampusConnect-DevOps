data "aws_availability_zones" "available" {
  state = "available"
}

# Select the first two available AZs
locals {
  availability_zones = slice(
    data.aws_availability_zones.available.names,
    0,
    var.availability_zone_count
  )
}

# Create public subnets
resource "aws_subnet" "public" {
  # count = var.availability_zone_count
  count = var.public_subnet_count

  vpc_id                  = var.vpc_id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = local.availability_zones[0]
  map_public_ip_on_launch = true

  tags = merge(var.tags, {
    Name = "CampusConnect-Public-${count.index + 1}"
    Type = "Public"
  })
}

# Create private subnets
resource "aws_subnet" "private" {
  # count = var.availability_zone_count
  count = var.private_subnet_count

  vpc_id            = var.vpc_id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = local.availability_zones[count.index]

  tags = merge(var.tags, {
    Name = "CampusConnect-Private-${count.index + 1}"
    Type = "Private"
  })
}


# Create Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = "CampusConnect-IGW"
  })
}


# Public route table
resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = "CampusConnect-Public-RT"
  })
}

# Route public traffic to Internet Gateway
resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

# Associate public subnets with public route table
resource "aws_route_table_association" "public" {
  # count = var.availability_zone_count
  count = var.public_subnet_count

  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}