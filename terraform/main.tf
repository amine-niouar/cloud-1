provider "aws" {
  region = "eu-north-1" # Stockholm (Cost-effective and good latency)
}

# 1. Fetch the official Ubuntu 22.04 LTS AMI dynamically
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical's official AWS account ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

# 2. Inject your public SSH key for Ansible access
resource "aws_key_pair" "deployer" {
  key_name   = "cloud1-key"
  public_key = file("~/Documents/cloud-1.pem.pub")
}

# 3. Define the Firewall (Security Group)
resource "aws_security_group" "cloud1_sg" {
  name        = "cloud1_sg"
  description = "Allow SSH, HTTP, and HTTPS traffic"

  ingress {
    description = "SSH for Ansible configuration"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["196.117.188.178/32"]
  }

  ingress {
    description = "HTTP for WordPress"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS for secure web traffic"
    from_port   = 443
    to_port     = 443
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
}

# 4. Provision the EC2 Instance
resource "aws_instance" "app_server" {
  ami             = data.aws_ami.ubuntu.id
  instance_type   = "t3.micro"
  key_name        = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.cloud1_sg.name]

  tags = {
    Name    = "Cloud-1-Inception"
    Project = "42-Cloud-1"
  }
}

# 5. Output the final IP address
output "server_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.app_server.public_ip
}
