output "public_ips" {
  description = "Public IP addresses of web servers"
  value       = aws_instance.web[*].public_ip
}

output "website_url" {
  description = "Tech Fest website address"
  value       = "http://${aws_lb.techfest.dns_name}"
}

output "vpc_id" {
  value = aws_vpc.techfest.id
}

output "subnet_ids" {
  value = aws_subnet.public[*].id
}
