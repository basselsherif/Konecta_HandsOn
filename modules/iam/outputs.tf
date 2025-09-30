output "iam_user_name" {
  value       = aws_iam_user.this.name
  description = "The IAM user name"
}

output "iam_user_arn" {
  value       = aws_iam_user.this.arn
  description = "The ARN of the IAM user"
}

output "iam_group_names" {
  value = [
    aws_iam_group.developers.name,
    aws_iam_group.managed_mfa.name,
    aws_iam_group.required_mfa.name
  ]
  description = "List of IAM group names"
}
