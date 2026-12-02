module "network" {
  source = "./modules/network"
}
module "security" {
  source            = "./modules/security"
  vpc_id            = module.network.vpc_id
  admin_cidr        = var.admin_cidr
  nodeport          = var.nodeport
  enable_app_access = var.enable_app_access
}
module "compute" {
  source            = "./modules/compute"
  create_instances  = var.create_instances
  worker_count      = var.worker_count
  instance_type     = var.instance_type
  key_name          = var.key_name
  root_disk_gib     = var.root_disk_gib
  subnet_id         = module.network.public_subnet_id
  security_group_id = module.security.security_group_id
}
