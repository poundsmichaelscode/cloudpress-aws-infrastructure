variable "aws_region" {
  description = "AWS region used for the CloudPress lab."
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Project name used in resource tags."
  type        = string
  default     = "cloudpress"
}

variable "ami_id" {
  description = "Ubuntu AMI ID for the selected region. Set this manually before applying."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name."
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "Trusted administrator public IP in CIDR form, for example 203.0.113.10/32."
  type        = string
}
