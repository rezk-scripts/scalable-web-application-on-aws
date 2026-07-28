resource "aws_cloudfront_distribution" "main" {

  enabled = true

  is_ipv6_enabled = true

  web_acl_id = aws_wafv2_web_acl.main.arn

  origin {

    domain_name = var.alb_dns_name

    origin_id = "application-alb"

    custom_origin_config {

      http_port = 80

      https_port = 443

      origin_protocol_policy = "http-only"

      origin_ssl_protocols = ["TLSv1.2"]

    }

  }

  default_cache_behavior {

    target_origin_id = "application-alb"

    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS",
      "PUT",
      "POST",
      "PATCH",
      "DELETE"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    compress = true

    cache_policy_id          = data.aws_cloudfront_cache_policy.caching_disabled.id
    origin_request_policy_id = data.aws_cloudfront_origin_request_policy.all_viewer.id

  }

  restrictions {

    geo_restriction {

      restriction_type = "none"

    }

  }

  viewer_certificate {

    cloudfront_default_certificate = true

  }

  tags = merge(

    local.common_tags,

    {

      Name = "${local.name_prefix}-cloudfront"

    }

  )

}
