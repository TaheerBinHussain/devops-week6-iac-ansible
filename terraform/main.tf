# Pull Ubuntu base image for server environment
resource "docker_image" "app_server_image" {
  name         = var.image_name
  keep_locally = true
}

# Provision Docker Container acting as Application Server target
resource "docker_container" "app_server" {
  name  = var.container_name
  image = docker_image.app_server_image.image_id

  # Keep container running continuously like a server
  command = ["tail", "-f", "/dev/null"]

  ports {
    internal = var.container_port
    external = var.host_port
  }

  labels {
    label = "environment"
    value = var.environment
  }

  labels {
    label = "managed_by"
    value = "terraform"
  }

  labels {
    label = "role"
    value = "application_server"
  }
}
