resource "azurerm_container_app" "redis" {
  name                         = var.redis_app_name
  resource_group_name          = var.rg_name
  container_app_environment_id = var.env_id

  ingress {
    external_enabled = false   # internal-only ingress
    target_port      = var.target_port

    traffic_weight {
      percentage       = 100
      latest_revision  = true
    }
  }
  # ACR secrets
  secret {
    name  = "acr-username"
    value = var.acr_admin_username
  }

  secret {
    name  = "acr-password"
    value = var.acr_admin_password
  }

  secret {
    name  = "redis-password"
    value = var.redis_password
  }

  registry {
    server               = var.acr_server
    username             = var.acr_admin_username
    password_secret_name = "acr-password"
  }
  revision_mode = "Single"

  template {
    max_replicas = 2
    min_replicas = 1
    volume {
      name         = var.volume_name
      storage_type = "AzureFile"
      storage_name = var.env_storage_name
    }
    container {
      name   = var.redis_app_name
      image  = "${var.acr_server}/sellthru-redis:${var.redis_image_tag}"
      cpu    = 0.25
      memory = "0.5Gi"

      volume_mounts {
        name = var.volume_name
        path = var.volume_mount_path
      }
      env {
        name        = "REDIS_PASSWORD"
        secret_name = "redis-password"
      }
    }
  }
}
