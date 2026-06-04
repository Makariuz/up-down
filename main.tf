module "server" {
  source = "./modules/server"

  hcloud_server = {
    name        = "<user>-server-3"
    image       = "ubuntu-24.04"
    server_type = "cx23"
    owner       = "<user>"
    user_data   = file("scripts/start-script.sh")
  }



  ssh_key = {
    name    = "<user>-ssh-key"
    ssh_key = file("~/.ssh/id_ed25519.pub")

  }
}

