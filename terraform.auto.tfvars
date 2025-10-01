# VPC
cidr_block  = "10.133.72.0/26"
vpc_name    = "10.133.72.0/26-VPC-Naturgi-Fidelizacion"
country     = "Espana"
platform    = "Terraform"
project     = "Naturgy Fidelizacion"
bucket_name = "grabaciones-naturgy-fidelizacion"
igw_name    = "IGW-Naturgi-Fidelizacion"

# Public Subnets
public1_cidr = "10.133.72.32/28"
public1_az   = "eu-west-1a"
public1_name = "10.133.72.32/28-Public1-eu-west-1a"

public2_cidr = "10.133.72.48/28"
public2_az   = "eu-west-1b"
public2_name = "10.133.72.48/28-Public2-eu-west-1b"

# Private Subnets
private1_cidr = "10.133.72.0/28"
private1_az   = "eu-west-1a"
private1_name = "10.133.72.0/28-Private1-eu-west-1a"

private2_cidr = "10.133.72.16/28"
private2_az   = "eu-west-1b"
private2_name = "10.133.72.16/28-Private2-eu-west-1b"

# Route Tables
rtb_public1_name  = "RT-Public1"
rtb_public2_name  = "RT-Public2"
rtb_private1_name = "RT-Private1"
rtb_private2_name = "RT-Private2"

# NAT / EIP
eip_nat1_name = "EIP-Naturgi-Fidelizacion-1"
eip_nat2_name = "EIP-Naturgi-Fidelizacion-2"
nat1_name     = "NAT-Naturgi-Fidelizacion-1"
nat2_name     = "NAT-Naturgi-Fidelizacion-2"

# TGW
transit_gateway_cidr = "172.15.0.0/16"
transit_gateway_id   = "tgw-0f6739e2525074a0a"

# Security group
https_source_cidr = "10.133.72.0/26"
sg_default_name   = "SG-Naturgi-Fidelizacion-Default"

# Acls
nacl_name = "ACL-Naturgi-Fidelizacion-Default"

# IAM
user_name          = "naturgy_kcrm_backup.prog"
group_developers   = "Developers"
group_managed_mfa  = "ManagedMFA"
group_required_mfa = "RequiredMFA"

# Secret Manager
secret_name = "naturgy_kcrm_backup.prog"
