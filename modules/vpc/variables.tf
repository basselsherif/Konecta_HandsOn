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

variable "igw_name" {
  type = string
}

# NAT & EIP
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

variable "rtb_public1_name" {
  type = string
}

variable "rtb_public2_name" {
  type = string
}

variable "rtb_private1_name" {
  type = string
}

variable "rtb_private2_name" {
  type = string
}


variable "transit_gateway_cidr" {
  type = string
}

variable "transit_gateway_id" {
  type = string
}

variable "https_source_cidr" {
  type = string
}

variable "sg_default_name" {
  type = string
}

variable "nacl_name" {
  type        = string
}

