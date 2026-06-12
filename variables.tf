variable "project_name" {
  description = "Name prefix used for AWS resources."
  type        = string
  default     = "cpu-alarm-sns-lab"
}

variable "aws_region" {
  description = "AWS region where resources will be created."
  type        = string
  default     = "us-east-1"
}

variable "alert_email" {
  description = "Email address that receives SNS notifications from the CloudWatch alarm."
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "alert_email must be a valid email address."
  }
}

variable "instance_type" {
  description = "EC2 instance type. t2.micro is Free Tier eligible in many accounts."
  type        = string
  default     = "t3.micro"
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to SSH to the EC2 instance. Use your public IP with /32 for a safer setup."
  type        = string
  default     = "0.0.0.0/0"

  validation {
    condition     = can(cidrhost(var.ssh_allowed_cidr, 0))
    error_message = "ssh_allowed_cidr must be a valid CIDR block, for example 203.0.113.10/32."
  }
}
