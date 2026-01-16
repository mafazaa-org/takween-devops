

resource "digitalocean_app" "dev_backend" {
  spec {
    name   = "takween-api-dev"
    region = "blr"
    

    service {
      name               = "api"
      instance_count     = 1
      instance_size_slug = "basic-xs"

      git {
        repo_clone_url = var.nest_github_repo
        branch         = "dev"
      }

      build_command = "npm install && npm run build"
      run_command   = "npm run start"

      http_port = 3000

      env {
        key   = "NODE_ENV"
        value = "development"
        type  = "GENERAL"
      }

      env {
        key   = "PORT"
        value = "3000"
        type  = "GENERAL"
      }

      env {
        key   = "MONGODB_URI"
        value = var.dev_mongodb_connection_string
        type  = "SECRET"
      }

      env {
        key   = "JWT_ACCESS_SECRET"
        value = "JWT_ACCESS_SECRET"
        type  = "SECRET"
      }

      env {
        key   = "JWT_ACCESS_EXPIRES_IN"
        value = "15m"
        type  = "SECRET"
      }

      env {
        key   = "REFRESH_EXPIRES_IN"
        value = "30d"
        type  = "SECRET"
      }
      
    }

    
  }
}

