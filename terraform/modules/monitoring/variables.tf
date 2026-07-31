variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "aws_region" {
  type = string
}

variable "autoscaling_group_name" {
  description = "Auto Scaling Group name"
  type        = string
}

variable "load_balancer_arn_suffix" {
  description = "ALB ARN suffix used for CloudWatch metrics"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Target Group ARN suffix used for CloudWatch metrics"
  type        = string
}

variable "db_instance_identifier" {
  description = "RDS instance identifier"
  type        = string
}

variable "cloudfront_distribution_id" {
  description = "CloudFront distribution ID."
  type        = string
}

#########################################
# Alarm Thresholds
#########################################

variable "cloudfront_5xx_threshold" {
  description = "CloudFront 5XX error rate percentage."
  type        = number
  default     = 5
}

variable "alb_target_5xx_threshold" {
  description = "Maximum ALB target 5XX errors."
  type        = number
  default     = 5
}

variable "healthy_host_count_threshold" {
  description = "Minimum healthy hosts."
  type        = number
  default     = 2
}

variable "asg_in_service_threshold" {
  description = "Minimum number of in-service instances."
  type        = number
  default     = 2
}

variable "rds_cpu_threshold" {
  description = "Maximum RDS CPU utilization percentage."
  type        = number
  default     = 80
}

variable "rds_free_storage_threshold" {
  description = "Minimum free storage in bytes."
  type        = number
  default     = 10737418240
}