output "instance_id" {
    description = "ID of EC2 instance"
    value = aws_instance.app_instance.id
}


output "instance_public_ip" {
    description = "public IP of EC2 instance"
    value = aws_instance.app_instance.public_ip
}