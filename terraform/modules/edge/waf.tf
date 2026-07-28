resource "aws_wafv2_web_acl" "main" {

  provider = aws.global

  name = "${local.name_prefix}-web-acl"

  description = "AWS WAF protecting the CloudFront distribution."

  scope = "CLOUDFRONT"

  default_action {

    allow {}

  }

  visibility_config {

    cloudwatch_metrics_enabled = true

    metric_name = "${local.name_prefix}-web-acl"

    sampled_requests_enabled = true

  }

  rule {

    name = "AWSManagedRulesCommonRuleSet"

    priority = 1

    override_action {

      none {}

    }

    statement {

      managed_rule_group_statement {

        vendor_name = "AWS"

        name = "AWSManagedRulesCommonRuleSet"

      }

    }

    visibility_config {

      cloudwatch_metrics_enabled = true

      metric_name = "CommonRuleSet"

      sampled_requests_enabled = true

    }

  }

  rule {

    name     = "AWSManagedRulesKnownBadInputsRuleSet"
    priority = 2

    override_action {
      none {}
    }

    statement {

      managed_rule_group_statement {

        vendor_name = "AWS"
        name        = "AWSManagedRulesKnownBadInputsRuleSet"

      }

    }

    visibility_config {

      cloudwatch_metrics_enabled = true
      metric_name                = "KnownBadInputs"
      sampled_requests_enabled   = true

    }

  }

  rule {

    name     = "AWSManagedRulesAmazonIpReputationList"
    priority = 3

    override_action {
      none {}
    }

    statement {

      managed_rule_group_statement {

        vendor_name = "AWS"
        name        = "AWSManagedRulesAmazonIpReputationList"

      }

    }

    visibility_config {

      cloudwatch_metrics_enabled = true
      metric_name                = "AmazonIpReputation"
      sampled_requests_enabled   = true

    }

  }

  rule {

  name     = "AWSManagedRulesAnonymousIpList"
  priority = 4

  override_action {
    none {}
  }

  statement {

    managed_rule_group_statement {

      vendor_name = "AWS"
      name        = "AWSManagedRulesAnonymousIpList"

    }

  }

  visibility_config {

    cloudwatch_metrics_enabled = true
    metric_name                = "AnonymousIP"
    sampled_requests_enabled   = true

  }

}

}