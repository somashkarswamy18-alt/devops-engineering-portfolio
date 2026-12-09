
#CIDR 
resource "aws_vpc" "three-tier-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "three-tier-vpc"
  }
}

# Public Subnets
resource "aws_subnet" "public-subnets" {
  vpc_id     = aws_vpc.three-tier-vpc.id 
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "three-tier-public-subnets"
  }
}

# Private Subnets
resource "aws_subnet" "private-subnets" {
  vpc_id     = aws_vpc.three-tier-vpc.id 
  cidr_block = "10.0.2.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "three-tier-private-subnets"
  }
}

#IGW 
resource "aws_internet_gateway" "three-tier-igw" {
  vpc_id = aws_vpc.three-tier-vpc.id

  tags = {
    Name = "three-tier-igw"
  }
}

#route table 
resource "aws_route_table" "three-tier-public-rt" {
  vpc_id = aws_vpc.three-tier-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.three-tier-igw.id
  }

  tags = {
    Name = "three-tier-public-rt"
  }
}

#Route Table association 
resource "aws_route_table_association" "example" {
  subnet_id      = aws_subnet.public-subnets.id
  route_table_id = aws_route_table.three-tier-public-rt.id
}

#Elestic IP 
resource "aws_eip" "three-tier-eip" {
  domain = "vpc"
  tags = {
    Name = "three-tier-eip"
  }
}

#NAT gateway 
resource "aws_nat_gateway" "three-tier-NGW" {
  allocation_id = aws_eip.three-tier-eip.id
  subnet_id     = aws_subnet.public-subnets.id

  tags = {
    Name = "three-tier-NGW"
  }

  depends_on = [aws_internet_gateway.three-tier-igw]
}

#Private Route Table 
resource "aws_route_table" "three-tier-private-rt" {
  vpc_id = aws_vpc.three-tier-vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.three-tier-NGW.id
  }

  tags = {
    Name = "three-tier-private-rt"
  }
}

#Route Table association 
resource "aws_route_table_association" "three-tier-private-rta" {
  subnet_id      = aws_subnet.private-subnets.id
  route_table_id = aws_route_table.three-tier-private-rt.id
}

#Security Group 
resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow ssh inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.three-tier-vpc.id

  tags = {
    Name = "3-tier-allow_ssh"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ssh" {
  security_group_id = aws_security_group.allow_ssh.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_ssh.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  security_group_id = aws_security_group.allow_ssh.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "first_ec2_instance" {
  ami           = "ami-0d97d7f07b25dd693"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public-subnets.id

  vpc_security_group_ids = [
    aws_security_group.allow_ssh.id
  ]

  tags = {
    Name = "HelloWorld"
  }
}
