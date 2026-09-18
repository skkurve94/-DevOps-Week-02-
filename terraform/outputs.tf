output "server_container_name" {
  description = "Name of the Docker server container"
  value       = module.server.container_name
}

output "server_container_id" {
  description = "ID of the Docker server container"
  value       = module.server.container_id
}