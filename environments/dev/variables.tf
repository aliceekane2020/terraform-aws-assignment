
variable "project_name" {
  description = "Project name"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "public_subnet_cidr" {
  description = "First public subnet CIDR"
  type        = string
}

variable "private_subnet_cidr" {
  description = "First private subnet CIDR"
  type        = string
}

variable "availability_zone" {
  description = "First Availability Zone"
  type        = string
}

variable "availability_zone_2" {
  description = "Second Availability Zone"
  type        = string
}

variable "public_subnet_2_cidr" {
  description = "Second public subnet CIDR"
  type        = string
}

variable "private_subnet_2_cidr" {
  description = "Second private subnet CIDR"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
