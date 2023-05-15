variable "name" {
  description = "OpenSearch cluster name"
  type        = string
}

variable "enviroment" {
  description = "Environment name"
  type        = string
  default     = null
}

variable "security_groups" {
  type        = list(string)
  default     = []
  description = "List of security group IDs to be allowed to connect to the cluster or the security group IDs to apply to the cluster when the `create_security_group` variable is set to false."
}

variable "create_security_group" {
  type        = bool
  default     = true
  description = "Whether to create a dedicated security group for the OpenSearch domain. Set it to `false` if you already have security groups that you want to attach to the domain and specify them in the `security_groups` variable."
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
  default     = null
}

variable "vpc_enabled" {
  type        = bool
  description = "Set to false if OpenSearch should be deployed outside of VPC."
  default     = true
}

variable "subnet_ids" {
  type        = list(string)
  description = "VPC Subnet IDs"
  default     = []
}

variable "zone_awareness_enabled" {
  type        = bool
  default     = true
  description = "Enable zone awareness for OpenSearch cluster"
}

variable "engine_version" {
  type        = string
  default     = "OpenSearch_2.3"
  description = "Engine version of OpenSearch to deploy (_e.g._ `OpenSearch_2.3`"
}

variable "instance_type" {
  type        = string
  default     = "t3.medium.search"
  description = "OpenSearch instance type for data nodes in the cluster"
}

variable "instance_count" {
  type        = number
  description = "Number of data nodes in the cluster"
  default     = 1
}

variable "ebs_volume_size" {
  type        = number
  description = "EBS volumes for data storage in GB"
  default     = 50
}

variable "ebs_volume_type" {
  type        = string
  default     = "gp3"
  description = "Storage type of EBS volumes"
}

variable "ebs_iops" {
  type        = number
  default     = 3000
  description = "The baseline input/output (I/O) performance of EBS volumes attached to data nodes. Applicable only for the Provisioned IOPS EBS volume type"
}

variable "encrypt_at_rest_enabled" {
  type        = bool
  default     = true
  description = "Whether to enable encryption at rest"
}

variable "advanced_options" {
  type        = map(string)
  default     = {}
  description = "Key-value string pairs to specify advanced configuration options"
}

variable "node_to_node_encryption_enabled" {
  type        = bool
  default     = false
  description = "Whether to enable node-to-node encryption"
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}
