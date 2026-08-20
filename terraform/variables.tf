variable "container_name" {
  description = "Name of the Docker target container for Ansible configuration"
  type        = string
  default     = "devops_app_server"
}

variable "image_name" {
  description = "Base Docker image for the target infrastructure"
  type        = string
  default     = "ubuntu:24.04"
}

variable "host_port" {
  description = "Host port bound to web server"
  type        = number
  default     = 8080
}

variable "container_port" {
  description = "Container port exposing web service"
  type        = number
  default     = 80
}

variable "environment" {
  description = "Deployment environment tag"
  type        = string
  default     = "DevOps-Internship-Week6"
}
