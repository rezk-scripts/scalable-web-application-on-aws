# ADR-012: Use the CloudFront Default Domain for Initial Deployment

## Status

Accepted

---

## Context

The project is intended to demonstrate AWS infrastructure and security best practices while remaining cost-effective and easy to reproduce.

A custom domain would require domain registration, DNS configuration, and an ACM certificate for the Application Load Balancer.

---

## Decision

The application is exposed using the default CloudFront domain (`*.cloudfront.net`).

CloudFront uses the AWS-managed default certificate to provide HTTPS for client connections.

The Application Load Balancer communicates with CloudFront over HTTP because no custom domain or ACM certificate has been configured for the origin.

---

## Consequences

### Advantages

* No domain registration is required.
* No DNS configuration is required.
* HTTPS is still provided for client connections.
* Simplifies deployment for learning and portfolio purposes.

### Trade-offs

* The Application Load Balancer does not use HTTPS.
* The ALB remains publicly reachable for testing.
* End-to-end TLS is not implemented.

---

## Alternatives Considered

### Purchase a custom domain and configure ACM

Deferred.

This approach would provide end-to-end TLS and allow the Application Load Balancer to expose an HTTPS listener. It is considered a future enhancement rather than a requirement for the current project.
