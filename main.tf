# terraform {
#   required_providers {
#     docker = {
#       source  = "kreuzwerker/docker"
#       version = "~> 2.25.0"
#     }
#   }
# }

# provider "docker" {
#   # Let Terraform auto-detect DOCKER_HOST,
#   # or configure via environment variable DOCKER_HOST.
#   # If you need to explicitly set it on Linux:
#   # host = "unix:///var/run/docker.sock"
#   # On Windows (PowerShell/WSL2):
#   # host = "npipe:////./pipe/docker_engine"
# }

# resource "docker_image" "node-app" {
#   name         = "dhaval26/nodejs-app"
#   keep_locally = false
# }

# resource "docker_container" "nginx_server" {
#   name  = "tf-nginx"
#   image = docker_image.nginx.name

#   ports {
#     internal = 3033
#     external = 8080
#   }
# }


terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.25.0"
    }
  }
}

provider "docker" {
  # Auto-detects your local Docker engine.
  # If needed, override via DOCKER_HOST environment var:
  # export DOCKER_HOST=unix:///var/run/docker.sock
}

resource "docker_image" "nodejs_app" {
  name         = "dhaval26/nodejs-app:latest"
  keep_locally = false
}

resource "docker_container" "nodejs_app" {
  name  = "tf-nodejs-app"
  image = docker_image.nodejs_app.name

  # Adjust ports if your app listens on a different port
  ports {
    internal = 3033
    external = 3000
  }

  # (Optional) Pass environment variables
  # env = [
  #   "NODE_ENV=production",
  #   "PORT=3000",
  # ]
}
