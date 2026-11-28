# Module 1 — AWS Networking Foundation

## Deployment record

The backend application runs behind an internal Application Load Balancer in a VPC-based network. The captured AWS console evidence shows:

- An internal ALB named `ecommerce-internal-alb`
- ALB subnet placement in `ap-south-1a` and `ap-south-1b`
- Four target groups associated with the application services
- HTTP listener routing based on service paths

The ALB routes the application paths to the Product, Cart, User and Order service target groups.

## Outcome

The internal load-balancing layer was present in the deployed backend architecture and connected to the ECS service target groups. This provided the private routing layer used by the API integration.

## Evidence

The supplied screenshots show the ALB details, listener rules and target-group configuration. Exact VPC and subnet identifiers are environment-specific and are not repeated in this summary.
