# ==========================================
# Ubuntu AMI
# ==========================================

data "aws_ami" "jenkins_ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

# ==========================================
# Jenkins Security Group
# ==========================================

resource "aws_security_group" "jenkins" {
  name        = "bridgewear-jenkins-sg"
  description = "Security group for Jenkins CI/CD"
  vpc_id      = module.network.vpc_id

  tags = {
    Name = "bridgewear-jenkins-sg"
  }
}

# SSH access

resource "aws_vpc_security_group_ingress_rule" "jenkins_ssh" {
  security_group_id = aws_security_group.jenkins.id
  cidr_ipv4         = var.admin_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

# Internet access

resource "aws_vpc_security_group_egress_rule" "jenkins_internet" {
  security_group_id = aws_security_group.jenkins.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# Jenkins access to Kubernetes API

resource "aws_vpc_security_group_ingress_rule" "jenkins_to_kubernetes" {
  security_group_id            = module.security.security_group_id
  referenced_security_group_id = aws_security_group.jenkins.id
  from_port                    = 6443
  to_port                      = 6443
  ip_protocol                  = "tcp"
}

# ==========================================
# Jenkins EC2 Instance
# ==========================================

resource "aws_instance" "jenkins" {
  ami                         = data.aws_ami.jenkins_ubuntu.id
  instance_type               = "t3.medium"
  key_name                    = var.key_name
  subnet_id                   = module.network.public_subnet_id
  vpc_security_group_ids      = [aws_security_group.jenkins.id]
  associate_public_ip_address = true

  credit_specification {
    cpu_credits = "standard"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 30
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name    = "jenkins-01"
    Project = "bridgewear"
    Role    = "cicd"
  }

  lifecycle {
    ignore_changes = [ami]
  }
}

# ==========================================
# Jenkins Outputs
# ==========================================

output "jenkins_public_ip" {
  value = aws_instance.jenkins.public_ip
}

output "jenkins_private_ip" {
  value = aws_instance.jenkins.private_ip
}

output "jenkins_instance_id" {
  value = aws_instance.jenkins.id
}

output "jenkins_inventory" {
  value = <<-EOT
    [jenkins]
    jenkins-01 ansible_host=${aws_instance.jenkins.public_ip} private_ip=${aws_instance.jenkins.private_ip}

    [all:vars]
    ansible_user=ubuntu
  EOT
}