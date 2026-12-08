
# Get an available Availability Zone
data "aws_availability_zones" "available" {
  state = "available"
}

# Create a VPC
resource "aws_vpc" "cloudpulse_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "cloudpulse-vpc"
    Project     = "CloudPulse"
    Environment = "development"
  }
}

# Create a public subnet
resource "aws_subnet" "cloudpulse_public_subnet" {
  vpc_id                  = aws_vpc.cloudpulse_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name    = "cloudpulse-public-subnet"
    Project = "CloudPulse"
  }
}

# Create an Internet Gateway
resource "aws_internet_gateway" "cloudpulse_igw" {
  vpc_id = aws_vpc.cloudpulse_vpc.id

  tags = {
    Name    = "cloudpulse-igw"
    Project = "CloudPulse"
  }
}

# Create a route table
resource "aws_route_table" "cloudpulse_public_rt" {
  vpc_id = aws_vpc.cloudpulse_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.cloudpulse_igw.id
  }

  tags = {
    Name    = "cloudpulse-public-route-table"
    Project = "CloudPulse"
  }
}

# Associate the route table with the subnet
resource "aws_route_table_association" "cloudpulse_public_association" {
  subnet_id      = aws_subnet.cloudpulse_public_subnet.id
  route_table_id = aws_route_table.cloudpulse_public_rt.id
}
