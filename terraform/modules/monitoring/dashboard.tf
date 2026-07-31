resource "aws_cloudwatch_dashboard" "main" {

  dashboard_name = "${local.name_prefix}-dashboard"

  dashboard_body = templatefile(
    "${path.module}/dashboard.json.tftpl",
    {
      aws_region                  = var.aws_region
      autoscaling_group_name      = var.autoscaling_group_name
      load_balancer_arn_suffix    = var.load_balancer_arn_suffix
      target_group_arn_suffix     = var.target_group_arn_suffix
      db_instance_identifier      = var.db_instance_identifier
      cloudfront_distribution_id  = var.cloudfront_distribution_id
    }
  )

}