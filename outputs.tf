output "security_group_id" {
  value       = join("", aws_security_group.this.*.id)
  description = "Security Group ID to control access to the Elasticsearch domain"
}

output "domain_arn" {
  value       = join("", aws_opensearch_domain.this.*.arn)
  description = "ARN of the Elasticsearch domain"
}

output "domain_id" {
  value       = join("", aws_opensearch_domain.this.*.domain_id)
  description = "Unique identifier for the Elasticsearch domain"
}

output "domain_name" {
  value       = join("", aws_opensearch_domain.this.*.domain_name)
  description = "Name of the Elasticsearch domain"
}

output "domain_endpoint" {
  value       = join("", aws_opensearch_domain.this.*.endpoint)
  description = "Domain-specific endpoint used to submit index, search, and data upload requests"
}
