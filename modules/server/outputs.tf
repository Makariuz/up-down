output "instance_ip" {
  description = "Public IP address of the HCLOUD instance"
  value       = hcloud_server.web.ipv4_address
}