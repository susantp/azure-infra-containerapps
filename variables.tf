variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "acr_name" { type = string }
variable "redis_image_tag" { type = string }
variable "webapp_app_name" { type = string }
variable "webapp_image_tag" { type = string }
variable "redis_storage_account_name" { type = string }
variable "redis_file_share_name" { type = string }
variable "redis_env_storage_name" { type = string }
variable "redis_volume_name" { type = string }
variable "redis_volume_mount_path" { type = string }
variable "redis_app_name" { type = string }
variable "redis_target_port" { type = number }
#secrets
variable "redis_password" {}
variable "session_secret" {}
variable "snowflake_client_id" {}
variable "snowflake_client_secret" {}
variable "snowflake_scope" {}
variable "snowflake_account" {}
