# GitHub Actions OIDC trust policy
data "aws_iam_policy_document" "github_actions_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type = "Federated"
      identifiers = [
        "arn:aws:iam::266735847504:oidc-provider/token.actions.githubusercontent.com"
      ]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:ijayhub/CloudPulse-DevOps:*"]
    }
  }
}

# IAM role assumed by GitHub Actions
resource "aws_iam_role" "github_actions" {
  name               = "cloudpulse-github-actions-role"
  assume_role_policy = data.aws_iam_policy_document.github_actions_assume_role.json

  tags = {
    Name    = "cloudpulse-github-actions-role"
    Project = "CloudPulse"
  }
}
