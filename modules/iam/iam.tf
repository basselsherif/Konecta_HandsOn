# --------------------------------------------------------------------
# IAM User
# --------------------------------------------------------------------
resource "aws_iam_user" "this" {
  name = var.user_name
  path = "/"

  tags = {
    name     = "Programatico para acceso a S3 naturgy kcrm"
  }
}


# --------------------------------------------------------------------
# IAM Groups
# --------------------------------------------------------------------
resource "aws_iam_group" "developers" {
  name = var.group_developers
  path = "/"
}

resource "aws_iam_group" "managed_mfa" {
  name = var.group_managed_mfa
  path = "/"
}

resource "aws_iam_group" "required_mfa" {
  name = var.group_required_mfa
  path = "/"
}
