output "cloudpulse_url" {
  description = "CloudPulse application URL"
  value       = "http://${aws_elastic_beanstalk_environment.cloudpulse.endpoint_url}"
}

output "github_actions_role_arn" {
  description = "IAM role ARN for GitHub Actions"
  value       = aws_iam_role.github_actions.arn
}
