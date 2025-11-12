resource "digitalocean_ssh_key" "my_ssh_key" {
  name       = "my_ssh_key"
  public_key = var.ssh-pub-key
}

resource "digitalocean_droplet" "jump_box" {
  image   = "debian-12-x64"
  name    = "jump-box"
  region  = "fra1"
  size    = "s-1vcpu-1gb"
  backups = false
  ssh_keys = [digitalocean_ssh_key.my_ssh_key.id]

  monitoring        = false
}

resource "digitalocean_droplet" "server" {
  image   = "debian-12-x64"
  name    = "server"
  region  = "fra1"
  size    = "s-1vcpu-2gb"
  backups = false
  ssh_keys = [digitalocean_ssh_key.my_ssh_key.id]

  monitoring        = false
}

resource "digitalocean_droplet" "node-0" {
  image   = "debian-12-x64"
  name    = "node-0"
  region  = "fra1"
  size    = "s-1vcpu-2gb"
  backups = false
  ssh_keys = [digitalocean_ssh_key.my_ssh_key.id]

  monitoring        = false
}

resource "digitalocean_droplet" "node-1" {
  image   = "debian-12-x64"
  name    = "node-1"
  region  = "fra1"
  size    = "s-1vcpu-2gb"
  backups = false
  ssh_keys = [digitalocean_ssh_key.my_ssh_key.id]

  monitoring        = false
}