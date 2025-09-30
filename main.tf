terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}


module "vpc" {
  # VPC
  source     = "./modules/vpc"
  cidr_block = var.cidr_block
  vpc_name   = var.vpc_name
  country    = var.country
  platform   = var.platform
  project    = var.project
  igw_name   = var.igw_name

  # Public Subnet1
  public1_cidr = var.public1_cidr
  public1_az   = var.public1_az
  public1_name = var.public1_name

  # Public Subnet2
  public2_cidr = var.public2_cidr
  public2_az   = var.public2_az
  public2_name = var.public2_name

  # Private Subnet1
  private1_cidr = var.private1_cidr
  private1_az   = var.private1_az
  private1_name = var.private1_name

  # Private Subnet2
  private2_cidr = var.private2_cidr
  private2_az   = var.private2_az
  private2_name = var.private2_name

  # Nat & Eip
  eip_nat1_name = var.eip_nat1_name
  eip_nat2_name = var.eip_nat2_name
  nat1_name     = var.nat1_name
  nat2_name     = var.nat2_name

  # Route Tables
  rtb_public1_name  = var.rtb_public1_name
  rtb_public2_name  = var.rtb_public2_name
  rtb_private1_name = var.rtb_private1_name
  rtb_private2_name = var.rtb_private2_name


  # Transit gateway
  transit_gateway_cidr = var.transit_gateway_cidr
  transit_gateway_id   = var.transit_gateway_id

  # Security Group
  https_source_cidr = var.https_source_cidr
  sg_default_name   = var.sg_default_name

  # Acls
  nacl_name = var.nacl_name
}

# S3
module "s3" {
  source      = "./modules/s3"
  bucket_name = var.bucket_name
  project     = var.project
  country     = var.country
  platform    = var.platform
}



module "iam" {
  source             = "./modules/iam"
  user_name          = var.user_name
  group_developers   = var.group_developers
  group_managed_mfa  = var.group_managed_mfa
  group_required_mfa = var.group_required_mfa
  project            = var.project
  platform           = var.platform
  country            = var.country
}


module "secretmanager" {
  source      = "./modules/secretmanager"
  secret_name = var.secret_name
  project     = var.project
  platform    = var.platform
  country     = var.country
}
