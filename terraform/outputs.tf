output "vpc_id" {
  value = module.network.vpc_id
}
output "public_subnet_id" {
  value = module.network.public_subnet_id
}
output "private_subnet_id" {
  value = module.network.private_subnet_id
}
output "nodes" {
  value = module.compute.nodes
}
output "ansible_inventory" {
  value = join("\n", concat(["[control_plane]"], [for name, node in module.compute.nodes : "${name} ansible_host=${node.public_ip} private_ip=${node.private_ip}" if name == "master-01"], ["", "[workers]"], [for name, node in module.compute.nodes : "${name} ansible_host=${node.public_ip} private_ip=${node.private_ip}" if name != "master-01"], ["", "[all:vars]", "ansible_user=ubuntu"]))
}
