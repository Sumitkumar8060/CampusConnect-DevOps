output "public_ec2_sg_id" {
  description = "Public EC2 security group ID"
  value       = module.security_groups.public_ec2_sg_id
}

output "private_ec2_sg_id" {
  description = "Private EC2 security group ID"
  value       = module.security_groups.private_ec2_sg_id
}

output "ssm_endpoint_sg_id" {
  description = "SSM Endpoint security group ID"
  value       = module.security_groups.ssm_endpoint_sg_id
}

output "public_ec2_id" {
  description = "Public application EC2 ID"
  value       = module.ec2.public_instance_id
}

output "public_ec2_ip" {
  description = "Public application EC2 IP"
  value       = module.ec2.public_instance_public_ip
}

# output "private_ec2_id" {
#   description = "Private database EC2 ID"
#   value       = module.ec2.private_instance_id
# }

# output "private_ec2_ip" {
#   description = "Private database EC2 private IP"
#   value       = module.ec2.private_instance_private_ip
# }

output "key_pair_name" {
  description = "Name of the EC2 key pair used for SSH access"
  value       = module.ec2.key_pair_name
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = module.iam.iam_role_name
}

output "iam_role_arn" {
  description = "EC2 IAM role ARN"
  value       = module.iam.iam_role_arn
}

output "instance_profile_name" {
  description = "EC2 instance profile name"
  value       = module.iam.instance_profile_name
}

output "ssm_endpoint_ids" {
  description = "Created SSM endpoint IDs"
  value       = module.ssm_endpoints.ssm_endpoint_ids
}
