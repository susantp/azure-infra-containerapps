resource "azurerm_container_app" "webapp" {
  name                         = var.app_name
  resource_group_name          = var.rg_name
  container_app_environment_id = var.env_id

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

  secret {
    name  = "session-secret"
    value = var.session_secret
  }

  secret {
    name  = "snowflake-client-id"
    value = var.snowflake_client_id
  }
  secret {
    name  = "snowflake-client-secret"
    value = var.snowflake_client_secret
  }
  secret {
    name  = "snowflake-scope"
    value = var.snowflake_scope
  }
  secret {
    name  = "snowflake-account"
    value = var.snowflake_account
  }

  registry {
    server               = var.acr_server
    username             = var.acr_admin_username
    password_secret_name = "acr-password"
  }

  ingress {
    external_enabled = true
    target_port      = 8000
    transport        = "auto"

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  revision_mode = "Single"

  template {
    max_replicas = 5
    min_replicas = 1
    container {
      name   = var.app_name
      image  = "${var.acr_server}/sellthru-webapp:${var.webapp_image_tag}"
      cpu    = 0.5
      memory = "1Gi"

      env {
        name  = "PORT"
        value = "8000"
      }

      env {
        name        = "SESSION_SECRET"
        secret_name = "session-secret"
      }

      env {
        name  = "SNOWFLAKE_CLIENT_ID"
        secret_name = "snowflake-client-id"
      }

      env {
        name  = "SNOWFLAKE_CLIENT_SECRET"
        secret_name = "snowflake-client-secret"
      }

      env {
        name  = "SNOWFLAKE_SCOPE"
        secret_name = "snowflake-scope"
      }

      env {
        name  = "SNOWFLAKE_ACCOUNT"
        secret_name = "snowflake-account"
      }

      env {
        name  = "SERVER_URL"
        value = ""
      }

      env {
        name  = "REDIS_HOST"
        value = ""
      }

      env {
        name  = "REDIS_PORT"
        value = ""
      }

      env {
        name        = "REDIS_PASSWORD"
        secret_name = "redis-password"
      }
    }
  }
}
