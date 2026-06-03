
output "server" {
  description = "HCLOUD server details"
  value       = module.server.instance_ip
}