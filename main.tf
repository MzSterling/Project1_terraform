//VPC creation
resource "aws_vpc" "vpc_project1" {
  cidr_block = "10.0.0.0/16"
  //instance_tenancy = "default"

  tags = {
    Name = "Terraform_vpc_project"
    env  = "Dev"
  }
}

//Public subnet1 creation
resource "aws_subnet" "poject1_public_subnet1" {
  vpc_id            = aws_vpc.vpc_project1.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "project1_public_subnet1"
    env  = "Dev"
  }
}

//Public subnet2 creation
resource "aws_subnet" "poject1_public_subnet2" {
  vpc_id            = aws_vpc.vpc_project1.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "project1_public_subnet2"
    env  = "Dev"
  }
}

//Private subnet1 Creation
resource "aws_subnet" "poject1_private_subnet1" {
  vpc_id            = aws_vpc.vpc_project1.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "project1_private_subnet1"
    env  = "Dev"
  }
}

//Private subnet2 creation
resource "aws_subnet" "poject1_private_subnet2" {
  vpc_id            = aws_vpc.vpc_project1.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "project1_private_subnet2"
    env  = "Dev"
  }
}

//Internet Gateway Creation
resource "aws_internet_gateway" "project1_gw" {
  vpc_id = aws_vpc.vpc_project1.id

  tags = {
    Name = "pjoject1_gateway"
  }
}

//Security group creation to allow web traffic
resource "aws_security_group" "allow_web" {
  name        = "project1_allow_web"
  description = "Allow inbound traffic and all outbound traffic, ports 22.80.443.8080"
  vpc_id      = aws_vpc.vpc_project1.id

  tags = {
    Name = "allow_tls_traffic"
  }
}

//Ingress rule for portS
resource "aws_vpc_security_group_ingress_rule" "allow_https" {
  security_group_id = aws_security_group.allow_web.id
  cidr_ipv4         = aws_vpc.vpc_project1.cidr_block
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
  description       = "HTTPS"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.allow_web.id
  cidr_ipv4         = aws_vpc.vpc_project1.cidr_block
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
  description       = "SSH"
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.allow_web.id
  cidr_ipv4         = aws_vpc.vpc_project1.cidr_block
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
  description       = "HTTP"
}

resource "aws_vpc_security_group_ingress_rule" "allow_altrnative" {
  security_group_id = aws_security_group.allow_web.id
  cidr_ipv4         = aws_vpc.vpc_project1.cidr_block
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
  description       = "HTTP Alternative"
}


/*resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv6" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv6         = aws_vpc.vpc_project1.ipv6_cidr_block
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}
*/

//Egress rule 
resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}






/*resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
*/






/*Security group- SG's
resource "aws_security_group" "student" {
  name        = "student"
  description = "Security group with TCP ports 22, 80,445 and 8080 open"
  vpc_id      = aws_vpc.vpc_project1.id # Replace with your actual VPC ID

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

ingress {
    description = "Allow HTTP"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

ingress {
    description = "Allow HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow custom app on port 8080"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "non-tls"
  }
}
*/
