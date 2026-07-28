# ADR-005: Managed PostgreSQL Database Architecture

## Context

The Scalable Web Application requires a relational database that is highly available, secure, and managed through Infrastructure as Code. The objective of this project is to demonstrate AWS architectural best practices while minimizing operational overhead and ensuring all infrastructure can be recreated consistently using Terraform.

The database must integrate with the existing network and security architecture, remain inaccessible from the public Internet, and support future application growth.

---

## Decision

The application database will be deployed using **Amazon RDS for PostgreSQL**.

The database will:

* Use PostgreSQL 17 as the database engine.
* Be deployed in private database subnets using a dedicated DB Subnet Group.
* Use a custom PostgreSQL Parameter Group managed through Terraform.
* Enable Multi-AZ deployment for high availability.
* Encrypt storage at rest.
* Restrict network access using a dedicated Database Security Group.
* Disable public accessibility.
* Enable automated backups.
* Be fully provisioned and managed through Terraform.

Development-specific lifecycle settings will prioritize rapid iteration by enabling immediate application of changes and allowing infrastructure to be destroyed without requiring a final snapshot.

---

## Rationale

### Amazon RDS instead of self-managed PostgreSQL

Amazon RDS removes the operational burden of managing database infrastructure, including operating system maintenance, storage management, automated backups, patching, monitoring, and failover. This allows the infrastructure to focus on application architecture rather than database administration.

### PostgreSQL

PostgreSQL was selected because it is a mature, open-source relational database with strong ACID compliance, broad community support, and widespread adoption across enterprise workloads.

### Private Deployment

The database is deployed exclusively within private database subnets and is not assigned a public endpoint. All database access originates from the application layer through Security Groups.

This enforces network isolation and follows the principle of least exposure.

### Multi-AZ

A Multi-AZ deployment is used to improve availability.

Amazon RDS maintains a synchronous standby instance in a separate Availability Zone and performs automatic failover if the primary instance or Availability Zone becomes unavailable.

This configuration improves resilience but does not increase read performance.

### Storage Encryption

Encryption at rest is enabled for all database storage.

Encryption is considered a baseline security requirement rather than an optional feature and is applied consistently across environments.

### Custom Parameter Group

A custom PostgreSQL Parameter Group is created and managed through Terraform.

No database parameters are currently overridden because the application has no workload-specific tuning requirements.

Managing the Parameter Group through Infrastructure as Code establishes ownership of database configuration while preserving AWS's default PostgreSQL behavior until operational requirements justify customization.

### Database Security

Access to the database is controlled exclusively through the dedicated Database Security Group.

Only application instances associated with the Application Security Group are permitted to connect on PostgreSQL port 5432.

No direct Internet access is permitted.

### Development Lifecycle Configuration

For the development environment:

* `apply_immediately` is enabled to simplify iterative development.
* `skip_final_snapshot` is enabled to avoid accumulating unnecessary snapshots during frequent deployments.
* `deletion_protection` is disabled to allow Terraform destroy operations during development.

These settings are appropriate for development but should be reviewed before introducing a production environment.

---

## Consequences

### Advantages

* Fully managed relational database service.
* High availability through Multi-AZ deployment.
* Secure private network architecture.
* Encryption enabled by default.
* Infrastructure fully reproducible using Terraform.
* Database configuration managed through Infrastructure as Code.
* Minimal operational overhead compared to self-managed databases.

### Disadvantages

* Higher operational cost than a Single-AZ deployment.
* Development lifecycle settings are not suitable for production.
* The master database credentials are supplied through Terraform variables rather than an external secrets management solution.
* PostgreSQL configuration remains at AWS defaults until tuning requirements emerge.

---

## Alternatives Considered

### Self-managed PostgreSQL on Amazon EC2

Rejected because it introduces additional operational responsibilities including operating system maintenance, patching, backups, monitoring, and failover management, none of which contribute to the objectives of this project.

### Single-AZ Amazon RDS

Rejected because the project architecture prioritizes demonstrating a highly available production-style design.

### Default AWS Parameter Group

Rejected because database configuration should be managed through Terraform to maintain Infrastructure as Code ownership, even when default PostgreSQL settings are sufficient.

### Publicly Accessible Database

Rejected because the application architecture requires all database access to occur through the private application layer. Exposing the database directly to the Internet unnecessarily increases the attack surface.

---

## Future Improvements

* Integrate AWS Secrets Manager for database credential management.
* Enable Performance Insights and Enhanced Monitoring where appropriate.
* Introduce workload-specific PostgreSQL tuning through the custom Parameter Group.
* Review lifecycle policies when adding production and staging environments.
* Consider read replicas if future application requirements include read-heavy workloads.
