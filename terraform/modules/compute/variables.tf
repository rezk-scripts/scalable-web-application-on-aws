variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}


##################################
# Compute Variables
##################################

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "min_size" {
  description = "Minimum number of EC2 instances"
  type        = number
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances"
  type        = number
}

variable "max_size" {
  description = "Maximum number of EC2 instances"
  type        = number
}

variable "root_volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
}

##################################
# Network Variables
##################################

variable "vpc_id" {
  type = string
}
variable "public_subnet_ids" {
  type = list(string)
}
variable "private_app_subnet_ids" {
  type = list(string)
}

##################################
# Security Variables
##################################
variable "instance_profile_name" {
  type = string
}
variable "app_security_group_id" {
  type = string
}

variable "alb_security_group_id" {
  type = string
}