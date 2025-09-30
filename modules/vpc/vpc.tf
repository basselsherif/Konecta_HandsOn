# --------------------------------------------------------------------
# VPC
# --------------------------------------------------------------------
resource "aws_vpc" "this" {
  cidr_block = var.cidr_block

  tags = {
    Name     = var.vpc_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}


# --------------------------------------------------------------------
# Internet Gateway
# --------------------------------------------------------------------
resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name     = var.igw_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

# ---------------------------------------------------------------------
# Public Subnets
# ---------------------------------------------------------------------
resource "aws_subnet" "public1" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.public1_cidr
  availability_zone = var.public1_az


  tags = {
    Name     = var.public1_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

resource "aws_subnet" "public2" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.public2_cidr
  availability_zone = var.public2_az

  tags = {
    Name     = var.public2_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

# ------------------------------------------------------------------
# Private Subnets
# ------------------------------------------------------------------
resource "aws_subnet" "private1" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private1_cidr
  availability_zone = var.private1_az

  tags = {
    Name     = var.private1_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

resource "aws_subnet" "private2" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private2_cidr
  availability_zone = var.private2_az

  tags = {
    Name     = var.private2_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}



# ------------------------------------------------------------------------
# Elastic IPs for NAT
# ------------------------------------------------------------------------
resource "aws_eip" "nat1" {
  domain = "vpc"

  tags = {
    Name     = var.eip_nat1_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

resource "aws_eip" "nat2" {
  domain = "vpc"

  tags = {
    Name     = var.eip_nat2_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}




# -----------------------------------------------------------------------------
# NAT Gateways
# -----------------------------------------------------------------------------
resource "aws_nat_gateway" "nat1" {
  allocation_id = aws_eip.nat1.allocation_id
  subnet_id     = aws_subnet.public1.id

  tags = {
    Name     = var.nat1_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }

  depends_on = [aws_internet_gateway.this]
}

resource "aws_nat_gateway" "nat2" {
  allocation_id = aws_eip.nat2.allocation_id
  subnet_id     = aws_subnet.public2.id

  tags = {
    Name     = var.nat2_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }

  depends_on = [aws_internet_gateway.this]
}



# --------------------------------------------------------------------
# Public Route Tables
# --------------------------------------------------------------------
resource "aws_route_table" "public1" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = {
    Name     = var.rtb_public1_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

resource "aws_route_table_association" "public1_assoc" {
  subnet_id      = aws_subnet.public1.id
  route_table_id = aws_route_table.public1.id
}

resource "aws_route_table" "public2" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = {
    Name     = var.rtb_public2_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

resource "aws_route_table_association" "public2_assoc" {
  subnet_id      = aws_subnet.public2.id
  route_table_id = aws_route_table.public2.id
}

# --------------------------------------------------------------------
# Private Route Tables
# --------------------------------------------------------------------
resource "aws_route_table" "private1" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat1.id
  }

  route {
    cidr_block         = var.transit_gateway_cidr
    transit_gateway_id = var.transit_gateway_id
  }

  tags = {
    Name     = var.rtb_private1_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

resource "aws_route_table_association" "private1_assoc" {
  subnet_id      = aws_subnet.private1.id
  route_table_id = aws_route_table.private1.id
}

resource "aws_route_table" "private2" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat2.id
  }

  route {
    cidr_block         = var.transit_gateway_cidr
    transit_gateway_id = var.transit_gateway_id
  }

  tags = {
    Name     = var.rtb_private2_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}

resource "aws_route_table_association" "private2_assoc" {
  subnet_id      = aws_subnet.private2.id
  route_table_id = aws_route_table.private2.id
}



# ---------------------------------------------------------------------------
# Transit Gateway
# ---------------------------------------------------------------------------
resource "aws_ec2_transit_gateway" "this" {
  auto_accept_shared_attachments = "enable"
}




# ---------------------------------------------------------------------------
# Security groups
# ---------------------------------------------------------------------------
resource "aws_security_group" "default_sg" {
  name        = "default"
  description = "default VPC security group"
  vpc_id      = aws_vpc.this.id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.https_source_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name     = var.sg_default_name
    Project  = var.project
    Platform = var.platform
    Country  = var.country
  }
}

# ---------------------------------------------------------
# Default Network ACL
# ---------------------------------------------------------
resource "aws_default_network_acl" "default_acl" {
  default_network_acl_id = aws_vpc.this.default_network_acl_id

  subnet_ids = [
    aws_subnet.public1.id,
    aws_subnet.public2.id,
    aws_subnet.private1.id,
    aws_subnet.private2.id,
  ]

  ingress {
    rule_no    = 100
    protocol   = "-1"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }

  egress {
    rule_no    = 100
    protocol   = "-1"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }

  tags = {
    Name     = var.nacl_name
    Country  = var.country
    Platform = var.platform
    Project  = var.project
  }
}
