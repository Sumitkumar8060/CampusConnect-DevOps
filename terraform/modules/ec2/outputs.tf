output "public_instance_id" {
  description = "ID of the public EC2 instance"
  value       = aws_instance.public_ec2.id
}

output "public_instance_public_ip" {
  description = "Public IP of the application EC2"
  value       = aws_instance.public_ec2.public_ip
}

# output "private_instance_id" {
#   description = "ID of the private EC2 instance"
#   value       = aws_instance.private_ec2.id
# }

# output "private_instance_private_ip" {
#   description = "Private IP of the database EC2"
#   value       = aws_instance.private_ec2.private_ip
# }

output "key_pair_name" {
  description = "Name of the EC2 Key Pair used by instances"
  value       = aws_key_pair.ec2_key.key_name
}
