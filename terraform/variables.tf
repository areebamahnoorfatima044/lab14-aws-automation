variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"

  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "Use t2.micro or t3.micro."
  }
}

variable "server_count" {
  type    = number
  default = 2

  validation {
    condition     = var.server_count >= 2 && var.server_count <= 4 && floor(var.server_count) == var.server_count
    error_message = "Server count must be an integer between 2 and 4."
  }
}

variable "my_ip" {
  type        = string
  description = "Trusted SSH source IPv4 CIDR"
}

variable "public_key" {
  type        = string
  description = "SSH public key"
}
