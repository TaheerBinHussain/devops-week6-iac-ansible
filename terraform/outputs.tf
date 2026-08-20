output "container_id" {
  description = "Unique ID of the provisioned container"
  value       = docker_container.app_server.id
}

output "container_name" {
  description = "Name of the provisioned container host"
  value       = docker_container.app_server.name
}

output "web_access_url" {
  description = "HTTP Endpoint to access provisioned application server"
  value       = "http://localhost:${var.host_port}"
}

output "container_status" {
  description = "Deployment environment tag"
  value       = var.environment
}
