
output "server" {
  description = "HCLOUD server details"
  value       = module.server.instance_ip
}

output "id" {
  description = "HCLOUD server id"
  value = module.server.instance_id
}