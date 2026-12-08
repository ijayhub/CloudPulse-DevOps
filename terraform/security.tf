
# Security group for CloudPulse
resource "aws_security_group" "cloudpulse" {
  name        = "cloudpulse-security-group"
  description = "Controls network access to CloudPulse"
  vpc_id      = aws_vpc.cloudpulse_vpc.id

  # Allow HTTP traffic
  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow HTTPS traffic
  ingress {
    description = "Allow HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow outbound traffic
  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "cloudpulse-security-group"
    Project = "CloudPulse"
  }
}
