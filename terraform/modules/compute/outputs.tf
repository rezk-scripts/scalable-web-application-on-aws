output "ami_id" {
  description = "Latest Amazon Linux 2023 AMI ID"
  value       = data.aws_ami.amazon_linux.id
}

output "autoscaling_group_arn" {
  value = aws_autoscaling_group.app.arn
}

output "launch_template_latest_version" {
  value = aws_launch_template.app.latest_version
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer."
  value       = aws_lb.app.dns_name
}

output "alb_zone_id" {
  description = "Canonical hosted zone ID of the Application Load Balancer."
  value       = aws_lb.app.zone_id
}

output "alb_arn" {
  description = "ARN of the Application Load Balancer."
  value       = aws_lb.app.arn
}

output "target_group_arn" {
  description = "ARN of the target group."
  value       = aws_lb_target_group.app.arn
}

output "launch_template_id" {
  description = "Launch Template ID."
  value       = aws_launch_template.app.id
}

output "autoscaling_group_name" {
  description = "Auto Scaling Group name."
  value       = aws_autoscaling_group.app.name
}

output "load_balancer_arn_suffix" {

  description = "ALB ARN suffix."

  value = aws_lb.app.arn_suffix

}

output "target_group_arn_suffix" {

  description = "Target Group ARN suffix."

  value = aws_lb_target_group.app.arn_suffix

}