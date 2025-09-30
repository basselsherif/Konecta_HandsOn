variable "user_name" {
  type        = string
  description = "IAM User name"
}

variable "group_developers" {
  type        = string
  description = "IAM Developers group name"
}

variable "group_managed_mfa" {
  type        = string
  description = "IAM ManagedMFA group name"
}

variable "group_required_mfa" {
  type        = string
  description = "IAM RequiredMFA group name"
}

variable "project" {
  type = string
}

variable "platform" {
  type = string
}

variable "country" {
  type = string
}
