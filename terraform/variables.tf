variable "container_name" {
  description = "Name of the application server container"
  type        = string
  default     = "week6-server"
}

variable "ubuntu_image" {
  description = "Ubuntu Docker image used for the server"
  type        = string
  default     = "ubuntu:22.04"
}