variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-2"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "pathnex-eks"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "Worker node instance type"
  type        = string
  default     = "t3.small"
}

variable "cluster_version" {
  description = "Kubernetes cluster version"
  type        = string
  default     = "1.37"
}

variable "node_group_name" {
  description = "EKS managed node group name"
  type        = string
  default     = "pathnex-workers"
}

variable "public_access_cidrs" {
  description = "Allowed CIDR blocks for EKS public API access"
  type        = list(string)
}

variable "console_role_arn" {
  description = "IAM role ARN for AWS Console access to EKS"
  type        = string
}
