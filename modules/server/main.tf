

resource "hcloud_ssh_key" "main" {
  name       = var.ssh_key.name
  public_key = var.ssh_key.ssh_key
}

resource "hcloud_server" "web" {
  name        = var.hcloud_server.name
  image       = var.hcloud_server.image
  server_type = var.hcloud_server.server_type
  ssh_keys    = [hcloud_ssh_key.main.id]
  firewall_ids = var.hcloud_server.firewall_ids

  labels = {
    "owner" = var.hcloud_server.owner
  }
  user_data = var.hcloud_server.user_data

}