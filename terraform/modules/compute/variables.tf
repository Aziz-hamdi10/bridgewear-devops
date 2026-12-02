variable "create_instances" {
  type = bool
}
variable "worker_count" {
  type = number
}
variable "instance_type" {
  type = string
}
variable "key_name" {
  type = string
}
variable "root_disk_gib" {
  type = number
}
variable "subnet_id" {
  type = string
}
variable "security_group_id" {
  type = string
}
