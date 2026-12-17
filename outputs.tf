output "instance_id" {
  description = "ID da instancia EC2"
  value       = aws_instance.vm_lab.id
}

output "private_ip" {
  description = "IP privado da instancia"
  value       = aws_instance.vm_lab.private_ip
}

output "public_ip" {
  description = "IP publico, caso atribuido"
  value       = aws_instance.vm_lab.public_ip
}
