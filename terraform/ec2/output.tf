output "public_ip1" {
  value = aws_instance.main[0].public_ip
}

output "public_ip2" {
  value = aws_instance.main[1].public_ip
}

output "public_ip3" {
  value = aws_instance.main[2].public_ip
}