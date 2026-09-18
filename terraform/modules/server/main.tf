terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

variable "container_name" {
  type = string
}

resource "docker_image" "server" {
  name = "week6-server:1.0"

  build {
    context    = path.module
    dockerfile = "Dockerfile"
  }
}

resource "docker_container" "server" {
  name  = var.container_name
  image = docker_image.server.image_id

  ports {
    internal = 22
    external = 2222
  }
}

output "container_name" {
  value = docker_container.server.name
}

output "container_id" {
  value = docker_container.server.id
}
