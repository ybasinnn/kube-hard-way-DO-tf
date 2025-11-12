variable "dotoken" {
  description = "DigitalOcean API token"
  type        = string
}

variable "ssh-pub-key" {
  description = "SSH public key string"
  type        = string
  sensitive   = false
}