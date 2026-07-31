# ADR-011: Protect the Application Using AWS WAF on CloudFront

## Status

Accepted

---

## Context

The application is exposed to the public Internet and requires protection against common web attacks and malicious traffic.

AWS WAF can be associated with either the CloudFront distribution or the regional Application Load Balancer.

---

## Decision

The AWS WAF Web ACL is associated with the CloudFront distribution rather than the Application Load Balancer.

The Web ACL uses AWS Managed Rule Groups to provide baseline protection against common attack patterns without requiring custom rule development.

The selected managed rule groups are:

* AWSManagedRulesCommonRuleSet
* AWSManagedRulesKnownBadInputsRuleSet
* AWSManagedRulesAmazonIpReputationList
* AWSManagedRulesAnonymousIpList

CloudWatch metrics and sampled requests are enabled.

---

## Consequences

### Advantages

* Requests are evaluated before reaching the regional infrastructure.
* Reduces unnecessary traffic to the Application Load Balancer.
* Uses AWS-maintained security rules that are regularly updated.
* Simplifies operational overhead compared to maintaining custom rules.

### Trade-offs

* CloudFront-scoped Web ACLs must be managed in the `us-east-1` region.
* Managed rule groups may occasionally require tuning in production environments.

---

## Alternatives Considered

### Associate AWS WAF with the Application Load Balancer

Rejected because CloudFront is the application's public entry point. Associating the Web ACL with CloudFront provides protection earlier in the request path.
