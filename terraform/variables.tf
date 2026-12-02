variable "aws_region" {
  type    = string
  default = "us-east-1"
}
variable "admin_cidr" {
  description = "Your current public IPv4 address with /32"
  type        = string
  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && endswith(var.admin_cidr, "/32")
    error_message = "Use one IPv4 address with /32."
  }
}
variable "key_name" {
  type    = string
  default = "vockey"
}
variable "create_instances" {
  type    = bool
  default = false
}
variable "worker_count" {
  type    = number
  default = 1
  validation {
    condition     = contains([1, 2], var.worker_count)
    error_message = "Choose 1 or 2 workers."
  }
}
variable "instance_type" {
  type    = string
  default = "t3.medium"
}
variable "nodeport" {
  type    = number
  default = 30080
}
variable "enable_app_access" {
  type    = bool
  default = false
}
variable "root_disk_gib" {
  type    = number
  default = 20
}
