output "nodes" {
  value = { for name, node in aws_instance.node : name => {
    instance_id = node.id
    public_ip   = node.public_ip
    private_ip  = node.private_ip
  } }
}
