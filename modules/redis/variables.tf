variable "rg_name" {}
variable "location" {}
variable "env_id" {}
variable "acr_server" {}
variable "redis_image_tag" {}
variable "redis_app_name" { type = string }
variable "target_port" { type = number }
variable "acr_admin_username" {}
variable "acr_admin_password" {}
variable "volume_name" { type = string }
variable "volume_mount_path" { type = string }
variable "env_storage_name" { type = string }
variable "redis_password" { }

