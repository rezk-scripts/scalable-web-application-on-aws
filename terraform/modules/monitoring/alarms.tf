resource "aws_cloudwatch_metric_alarm" "cloudfront_5xx" {

  alarm_name          = "${local.name_prefix}-cloudfront-5xx"
  alarm_description   = "CloudFront 5XX error rate is high."
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 5
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/CloudFront"
  metric_name = "5xxErrorRate"
  statistic   = "Average"
  period      = 300

  dimensions = {
    DistributionId = var.cloudfront_distribution_id
    Region         = "Global"
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-cloudfront-5xx"
    }
  )

}

resource "aws_cloudwatch_metric_alarm" "alb_target_5xx" {

  alarm_name          = "${local.name_prefix}-alb-target-5xx"
  alarm_description   = "Application is returning 5XX responses."
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 5
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ApplicationELB"
  metric_name = "HTTPCode_Target_5XX_Count"
  statistic   = "Sum"
  period      = 300

  dimensions = {
    LoadBalancer = var.load_balancer_arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-alb-target-5xx"
    }
  )

}

resource "aws_cloudwatch_metric_alarm" "healthy_hosts" {

  alarm_name          = "${local.name_prefix}-healthy-hosts"
  alarm_description   = "Healthy host count is below the expected minimum."
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = var.healthy_host_count_threshold
  treat_missing_data  = "breaching"

  namespace   = "AWS/ApplicationELB"
  metric_name = "HealthyHostCount"
  statistic   = "Average"
  period      = 300

  dimensions = {
    LoadBalancer = var.load_balancer_arn_suffix
    TargetGroup  = var.target_group_arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-healthy-hosts"
    }
  )

}

resource "aws_cloudwatch_metric_alarm" "asg_in_service" {

  alarm_name          = "${local.name_prefix}-asg-in-service"
  alarm_description   = "Auto Scaling Group has fewer in-service instances than expected."
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = var.asg_in_service_threshold
  treat_missing_data  = "breaching"

  namespace   = "AWS/AutoScaling"
  metric_name = "GroupInServiceInstances"
  statistic   = "Average"
  period      = 300

  dimensions = {
    AutoScalingGroupName = var.autoscaling_group_name
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-asg-in-service"
    }
  )

}

resource "aws_cloudwatch_metric_alarm" "rds_cpu" {

  alarm_name          = "${local.name_prefix}-rds-cpu"
  alarm_description   = "Database CPU utilization is high."
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  threshold           = var.rds_cpu_threshold
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "CPUUtilization"
  statistic   = "Average"
  period      = 300

  dimensions = {
    DBInstanceIdentifier = var.db_instance_identifier
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-rds-cpu"
    }
  )

}

resource "aws_cloudwatch_metric_alarm" "rds_storage" {

  alarm_name          = "${local.name_prefix}-rds-storage"
  alarm_description   = "Database free storage space is low."
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = var.rds_free_storage_threshold
  treat_missing_data  = "breaching"

  namespace   = "AWS/RDS"
  metric_name = "FreeStorageSpace"
  statistic   = "Average"
  period      = 300

  dimensions = {
    DBInstanceIdentifier = var.db_instance_identifier
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-rds-storage"
    }
  )

}