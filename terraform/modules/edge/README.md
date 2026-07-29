# Edge Module

## Overview

The Edge module provides the public entry point for the Scalable Web Application. It uses Amazon CloudFront to securely deliver content to users and AWS WAF to inspect incoming requests before they reach the application.

This module is responsible for:

* Deploying an Amazon CloudFront distribution
* Configuring the Application Load Balancer (ALB) as the CloudFront origin
* Enforcing HTTPS for viewer connections
* Applying AWS WAF managed security rules
* Exposing CloudFront outputs for use by other modules

---

## Architecture

```text
                Internet
                    │
                    ▼
          Amazon CloudFront
                    │
             AWS WAF Web ACL
                    │
                    ▼
 Application Load Balancer (Origin)
                    │
                    ▼
          Amazon EC2 Auto Scaling
```

CloudFront acts as the application's public entry point. Requests are inspected by AWS WAF at AWS edge locations before being forwarded to the Application Load Balancer.

---

## Components

### Amazon CloudFront

CloudFront provides:

* Global content delivery through AWS edge locations
* HTTPS termination using the default CloudFront certificate
* HTTP to HTTPS redirection
* Response compression
* Request forwarding to the Application Load Balancer

The distribution is configured for a dynamic web application. Caching is disabled using the AWS managed **Managed-CachingDisabled** cache policy to ensure users always receive current application responses.

---

### AWS WAF

AWS WAF protects the application before requests reach the origin.

The following AWS Managed Rule Groups are enabled:

* AWSManagedRulesCommonRuleSet
* AWSManagedRulesKnownBadInputsRuleSet
* AWSManagedRulesAmazonIpReputationList
* AWSManagedRulesAnonymousIpList

CloudWatch metrics and sampled requests are enabled for monitoring and troubleshooting.

---

## Request Flow

1. A client sends a request to the CloudFront distribution.
2. CloudFront redirects HTTP requests to HTTPS.
3. AWS WAF evaluates the request against the configured managed rule groups.
4. Approved requests are forwarded to the Application Load Balancer.
5. The ALB routes the request to a healthy EC2 instance in the Auto Scaling Group.
6. The application processes the request and returns the response through CloudFront.

---

## Inputs

| Variable       | Description                                 |
| -------------- | ------------------------------------------- |
| `project_name` | Project name used for resource naming       |
| `environment`  | Deployment environment (for example, `dev`) |
| `alb_dns_name` | DNS name of the Application Load Balancer   |

---

## Outputs

| Output                       | Description                                    |
| ---------------------------- | ---------------------------------------------- |
| `cloudfront_distribution_id` | CloudFront distribution ID                     |
| `cloudfront_domain_name`     | Public CloudFront domain name                  |
| `cloudfront_hosted_zone_id`  | Hosted Zone ID used for Route 53 Alias records |

---

## Files

| File            | Purpose                                                                                                |
| --------------- | ------------------------------------------------------------------------------------------------------ |
| `cloudfront.tf` | Creates the CloudFront distribution and configures origin, cache behavior, HTTPS, and request handling |
| `waf.tf`        | Creates the AWS WAF Web ACL and managed rule groups                                                    |
| `data.tf`       | Retrieves AWS-managed CloudFront cache and origin request policies                                     |
| `locals.tf`     | Local values used throughout the module                                                                |
| `variables.tf`  | Module input variables                                                                                 |
| `outputs.tf`    | Module outputs                                                                                         |
| `providers.tf`  | Required provider declarations and aliases                                                             |
| `versions.tf`   | Terraform and provider version requirements                                                            |

---

## Validation

After deployment, verify the following:

* The CloudFront distribution status is **Deployed**.
* The application is accessible using the CloudFront domain name.
* HTTP requests are automatically redirected to HTTPS.
* The AWS WAF Web ACL is associated with the CloudFront distribution.
* The configured managed rule groups are active.
* CloudWatch metrics and sampled requests are being collected.

---

## Security Considerations

* HTTPS is enforced between clients and CloudFront.
* AWS WAF inspects requests before they reach the application.
* CloudFront serves as the intended public entry point for the application.
* AWS-managed rule groups provide baseline protection against common web attacks and known malicious traffic.

---

## Current Limitations

To keep the project simple and cost-effective:

* The default CloudFront certificate (`*.cloudfront.net`) is used instead of a custom domain and ACM certificate.
* Communication between CloudFront and the Application Load Balancer uses HTTP because the ALB does not currently have an HTTPS listener or ACM certificate.
* The Application Load Balancer remains internet-facing for testing purposes. In a production environment, direct access to the ALB should be restricted so that CloudFront is the only public entry point.

---

## Future Improvements

Potential production enhancements include:

* Configure a custom domain with Amazon Route 53.
* Attach an ACM certificate to the Application Load Balancer and enable HTTPS between CloudFront and the origin.
* Restrict inbound access to the ALB so only CloudFront can communicate with it.
* Add separate cache behaviors for static content stored in Amazon S3.
* Introduce CloudFront Functions or Lambda@Edge for edge-side request processing.
* Implement Origin Access Control (OAC) if static assets are moved to Amazon S3.
