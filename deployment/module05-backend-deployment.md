# Module 5 — Backend Microservices Deployment

## Deployment record

The backend consists of four FastAPI services:

| Service | Application port |
|---|---:|
| Product | 8001 |
| Cart | 8002 |
| User | 8003 |
| Order | 8004 |

### Container images

Docker images were built for all four services and pushed to their corresponding Amazon ECR repositories:

- `ecommerce/product-service`
- `ecommerce/cart-service`
- `ecommerce/user-service`
- `ecommerce/order-service`

The recorded terminal history contains successful push activity for all four images. The ECR console screenshots also show the repositories and a pushed Product service image.

### ECS services

The AWS console evidence shows the `ecommerce-cluster` with four services and active task definitions. The Product service detail shows an active service with one running task.

### Internal load balancing

The `ecommerce-internal-alb` is configured with four target groups and path-based routing for the service paths. The screenshots show the listener rules and target-group associations.

## Outcome

The four backend service images were published to ECR, and the ECS cluster contains four application services. The internal ALB provides the service routing layer used by the API architecture.

## Evidence

- ECR repositories and Product image
- ECS cluster service list
- Active service/task-definition views
- Internal ALB, listener rules and four target groups
- Recorded Docker build, tag and push commands

The evidence is a snapshot of the environment at the time of capture; it does not imply that the AWS services remain running today.
