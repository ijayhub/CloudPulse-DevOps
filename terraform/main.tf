
# Create the CloudPulse Elastic Beanstalk application
resource "aws_elastic_beanstalk_application" "cloudpulse" {
  name        = "cloudpulse"
  description = "CloudPulse Node.js monitoring dashboard"

  appversion_lifecycle {
    service_role          = aws_iam_role.eb_service.arn
    max_count             = 5
    delete_source_from_s3 = true
  }

  tags = {
    Name    = "cloudpulse"
    Project = "CloudPulse"
  }
}


# Create the CloudPulse environment
resource "aws_elastic_beanstalk_environment" "cloudpulse" {
  name                   = "cloudpulse-env"
  application            = aws_elastic_beanstalk_application.cloudpulse.name
  platform_arn           = "arn:aws:elasticbeanstalk:us-east-1::platform/Node.js 24 running on 64bit Amazon Linux 2023/6.12.5"
  tier                   = "WebServer"
  wait_for_ready_timeout = "20m"

  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name      = "EnvironmentType"
    value     = "SingleInstance"
  }

  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name      = "ServiceRole"
    value     = aws_iam_role.eb_service.name
  }

  setting {
    namespace = "aws:ec2:vpc"
    name      = "VPCId"
    value     = aws_vpc.cloudpulse_vpc.id
  }

  setting {
    namespace = "aws:ec2:vpc"
    name      = "Subnets"
    value     = aws_subnet.cloudpulse_public_subnet.id
  }

  setting {
    namespace = "aws:ec2:vpc"
    name      = "AssociatePublicIpAddress"
    value     = "true"
  }

  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name      = "IamInstanceProfile"
    value     = aws_iam_instance_profile.eb_instance.name
  }

  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name      = "SecurityGroups"
    value     = aws_security_group.cloudpulse.id
  }

  tags = {
    Name    = "cloudpulse-env"
    Project = "CloudPulse"
  }
}

# Allow GitHub Actions to deploy to Elastic Beanstalk
resource "aws_iam_role_policy_attachment" "github_actions_beanstalk" {
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess-AWSElasticBeanstalk"
}
