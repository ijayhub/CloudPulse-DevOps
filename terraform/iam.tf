
# Trust policy for Elastic Beanstalk
data "aws_iam_policy_document" "eb_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["elasticbeanstalk.amazonaws.com"]
    }
  }
}

# Elastic Beanstalk service role
resource "aws_iam_role" "eb_service" {
  name               = "cloudpulse-eb-service-role"
  assume_role_policy = data.aws_iam_policy_document.eb_assume_role.json

  tags = {
    Project = "CloudPulse"
  }
}

# Allow Elastic Beanstalk enhanced health monitoring
resource "aws_iam_role_policy_attachment" "eb_health" {
  role       = aws_iam_role.eb_service.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSElasticBeanstalkEnhancedHealth"
}

# Allow managed platform updates
resource "aws_iam_role_policy_attachment" "eb_updates" {
  role       = aws_iam_role.eb_service.name
  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkManagedUpdatesCustomerRolePolicy"
}

# Trust policy for EC2
data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

# EC2 instance role
resource "aws_iam_role" "eb_instance" {
  name               = "cloudpulse-eb-instance-role"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

  tags = {
    Project = "CloudPulse"
  }
}

# Permissions for Elastic Beanstalk web instances
resource "aws_iam_role_policy_attachment" "eb_web_tier" {
  role       = aws_iam_role.eb_instance.name
  policy_arn = "arn:aws:iam::aws:policy/AWSElasticBeanstalkWebTier"
}

# EC2 instance profile
resource "aws_iam_instance_profile" "eb_instance" {
  name = "cloudpulse-eb-instance-profile"
  role = aws_iam_role.eb_instance.name

  tags = {
    Project = "CloudPulse"
  }
}
