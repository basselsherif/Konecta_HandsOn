# -------------------------------------------------------------
# S3 bucket variables
# -------------------------------------------------------------
variable "bucket_name" {
  type = string
}

# -------------------------------------------------------------
# VPC variables
# -------------------------------------------------------------
variable "cidr_block" {
  type = string
}

variable "vpc_name" {

  type = string
}

variable "country" {
  type = string
}

variable "platform" {
  type = string
}

variable "project" {
  type = string
}

# ----------------------------------------------------
# Public Subnets Variables
# ----------------------------------------------------
variable "public1_cidr" {
  type = string
}

variable "public1_az" {
  type = string
}

variable "public1_name" {
  type = string
}

variable "public2_cidr" {
  type = string
}
variable "public2_az" {
  type = string
}

variable "public2_name" {
  type = string
}


# ----------------------------------------------------
# Private Subnets Variables
# ----------------------------------------------------
variable "private1_cidr" {
  type = string
}

variable "private1_az" {
  type = string
}

variable "private1_name" {
  type = string
}

variable "private2_cidr" {
  type = string
}

variable "private2_az" {
  type = string
}

variable "private2_name" {
  type = string
}

# ----------------------------------------------------
# IGW Variables
# ----------------------------------------------------
variable "igw_name" {
  type = string
}

# ----------------------------------------------------
# NAT & EIP Variables
# ----------------------------------------------------
variable "eip_nat1_name" {
  type = string
}

variable "eip_nat2_name" {
  type = string
}

variable "nat1_name" {
  type = string
}

variable "nat2_name" {
  type = string
}

# ----------------------------------------------------
# Public Rtbs Variables
# ----------------------------------------------------
variable "rtb_public1_name" {
  type = string
}

variable "rtb_public2_name" {
  type = string
}

# ----------------------------------------------------
# Private Rtbs Variables
# ----------------------------------------------------
variable "rtb_private1_name" {
  type = string
}

variable "rtb_private2_name" {
  type = string
}

# ----------------------------------------------------
# TGW Variables
# ----------------------------------------------------
variable "transit_gateway_cidr" {
  type = string
}

variable "transit_gateway_id" {
  type = string
}

# ----------------------------------------------------------
# Security Group Variables
# ----------------------------------------------------------
variable "sg_default_name" {
  type = string
}

variable "https_source_cidr" {
  type = string
}

# ----------------------------------------------------------
# Default Network ACL variables
# ----------------------------------------------------------
variable "nacl_name" {
  type = string
}


# ----------------------------------------------------------
# IAM Variables
# ----------------------------------------------------------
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


# --------------------------------------------------------------------
# Secrets Manager Secret
# --------------------------------------------------------------------
variable "secret_name" {
  type        = string
  description = "Name of the secret"
}