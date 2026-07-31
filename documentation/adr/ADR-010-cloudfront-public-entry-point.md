# ADR-010: Use Amazon CloudFront as the Public Entry Point

## Status

Accepted

---

## Context

The application requires a globally accessible entry point that improves user experience, provides HTTPS support, and integrates with edge security services.

The project currently serves a dynamic web application running behind an Application Load Balancer (ALB) within a Virtual Private Cloud (VPC).

---

## Decision

Amazon CloudFront is deployed as the application's public entry point.

The CloudFront distribution uses the Application Load Balancer as its origin and forwards viewer requests to the ALB.

HTTP requests from clients are automatically redirected to HTTPS.

Caching is intentionally disabled because the application primarily serves dynamic content.

---

## Consequences

### Advantages

* Provides a globally distributed entry point.
* Enables HTTPS using the default CloudFront certificate.
* Integrates directly with AWS WAF.
* Supports future expansion to additional origins and cache behaviors.
* Reduces architectural changes required when introducing a custom domain.

### Trade-offs

* Adds another managed service to the request path.
* Distribution deployments require several minutes to propagate.
* Does not provide significant caching benefits for the current dynamic workload.

---

## Alternatives Considered

### Direct access to the Application Load Balancer

Rejected because it would not provide CDN capabilities or edge security integration.

### Amazon API Gateway

Rejected because the project hosts a web application rather than an API-centric workload.
