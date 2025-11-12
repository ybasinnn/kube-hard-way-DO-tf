output "jump_box" {
    value = digitalocean_droplet.jump_box.ipv4_address
}

output "server" {
    value = digitalocean_droplet.server.ipv4_address
}

output "node-0" {
    value = digitalocean_droplet.node-0.ipv4_address
}

output "node-1" {
    value = digitalocean_droplet.node-1.ipv4_address
}