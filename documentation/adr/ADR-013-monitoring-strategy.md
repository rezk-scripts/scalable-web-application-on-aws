# ADR-005: Monitoring Strategy

**Status:** Accepted

## Context

The infrastructure consists of the following components:

- Amazon CloudFront
- AWS WAF
- Application Load Balancer (ALB)
- Auto Scaling Group (ASG)
- Amazon EC2
- Amazon RDS

The application requires operational visibility into availability, performance, and infrastructure health while maintaining a simple, cost-effective monitoring solution suitable for a development environment and portfolio project.

The monitoring solution should:

- Provide centralized visibility into the application's health.
- Alert operators when intervention is required.
- Minimize unnecessary operational noise.
- Use AWS-native services that integrate seamlessly with the deployed infrastructure.

## Decision

The monitoring solution is implemented using:

- Amazon CloudWatch Dashboard
- Amazon CloudWatch Alarms
- Amazon SNS

The CloudWatch Dashboard provides centralized visibility into the health of the application by monitoring:

- CloudFront Requests
- CloudFront 5XX Error Rate
- ALB Request Count
- ALB Target Response Time
- Healthy Target Count
- ALB Target 5XX Errors
- Auto Scaling Group Desired Capacity
- Auto Scaling Group In-Service Instances
- RDS CPU Utilization
- RDS Free Storage Space

CloudWatch Alarms are configured only for metrics that require operational action:

- CloudFront 5XX Error Rate
- ALB Target 5XX Errors
- Healthy Target Count
- Auto Scaling Group In-Service Instances
- RDS CPU Utilization
- RDS Free Storage Space

Alarm thresholds are parameterized within the Monitoring module using Terraform variables with sensible default values. This allows future environments (such as staging or production) to customize thresholds without modifying the module itself.

Amazon SNS is used as the notification mechanism for CloudWatch Alarms, allowing future integration with email, SMS, or other notification endpoints.

## Consequences

### Advantages

- Centralized operational dashboard.
- Immediate visibility into application health and performance.
- Automated alerting through CloudWatch and SNS.
- Reusable and modular Terraform implementation.
- Environment-specific alarm thresholds through Terraform variables.
- Low operational overhead using fully managed AWS services.

### Trade-offs

- WAF metrics are intentionally excluded from the initial dashboard to keep operational monitoring focused on application availability and performance.
- Advanced observability features such as CloudTrail, AWS Config, VPC Flow Logs, and centralized logging are outside the scope of this project.
- SNS notifications require subscribers before alerts can be received.

## Alternatives Considered

### Monitor all available AWS metrics

Rejected because monitoring every available metric increases dashboard complexity, creates alert fatigue, and provides limited operational value for this project's scope.

### Use a third-party monitoring platform

Rejected because Amazon CloudWatch integrates natively with AWS resources and satisfies the project's monitoring requirements without introducing additional infrastructure, cost, or operational complexity.

### Include WAF metrics in the dashboard

Rejected for the initial implementation because the primary objective is monitoring application availability, latency, capacity, and infrastructure health. Security-focused monitoring can be introduced later as a dedicated enhancement.

## Validation

The monitoring solution was validated by:

- Successfully deploying the CloudWatch Dashboard using Terraform.
- Successfully deploying CloudWatch Alarms.
- Verifying SNS topic creation.
- Confirming CloudFront metrics were displayed after generating traffic.
- Confirming ALB, Auto Scaling Group, and RDS metrics were displayed correctly.
- Verifying alarm state transitions.
- Confirming the dashboard accurately reflects the deployed infrastructure.

## Operational Note

Auto Scaling Group metrics collection must be enabled for metrics such as `GroupInServiceInstances` and `GroupDesiredCapacity` to be published to CloudWatch.

If metrics collection is disabled:

- Related dashboard widgets will display **No data**.
- CloudWatch Alarms configured with `treat_missing_data = "breaching"` may enter the **ALARM** state despite the Auto Scaling Group operating correctly.

This behavior was encountered during implementation and resolved by enabling Auto Scaling Group metrics collection.