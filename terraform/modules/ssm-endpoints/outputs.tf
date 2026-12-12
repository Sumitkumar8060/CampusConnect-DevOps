output "ssm_endpoint_ids" {
  description = "IDs of the created SSM VPC endpoints"
  value = {
    for name, endpoint in aws_vpc_endpoint.ssm :
    name => endpoint.id
  }
}

output "ssm_endpoint_dns_entries" {
  description = "DNS entries for the SSM VPC endpoints"
  value = {
    for name, endpoint in aws_vpc_endpoint.ssm :
    name => endpoint.dns_entry
  }
}