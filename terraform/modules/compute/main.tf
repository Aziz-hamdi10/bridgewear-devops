locals {
  node_names = var.create_instances ? toset(concat(["master-01"], [for i in range(var.worker_count) : format("worker-%02d", i + 1)])) : toset([])
}
data "aws_ami" "ubuntu" {
  count       = var.create_instances ? 1 : 0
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
data "aws_key_pair" "ssh" {
  count    = var.create_instances ? 1 : 0
  key_name = var.key_name
}
resource "aws_instance" "node" {
  for_each                    = local.node_names
  ami                         = data.aws_ami.ubuntu[0].id
  instance_type               = var.instance_type
  key_name                    = data.aws_key_pair.ssh[0].key_name
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = true
  credit_specification {
    cpu_credits = "standard"
  }
  root_block_device {
    volume_type           = "gp3"
    volume_size           = var.root_disk_gib
    encrypted             = true
    delete_on_termination = true
  }
  metadata_options {
    http_tokens = "required"
  }
  tags = { Name = each.key }
  lifecycle {
    ignore_changes = [ami]
  }
}
