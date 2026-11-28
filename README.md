# E-Commerce Application — AWS Deployment Record

## Project overview

This repository contains a React e-commerce storefront and four backend microservices:

- **Product Service** — product catalogue
- **Cart Service** — shopping cart operations
- **User Service** — user-related operations
- **Order Service** — order processing

The application was deployed in AWS Region `ap-south-1`. The frontend is hosted in S3 and delivered through CloudFront. The backend services are containerized with Docker, stored in ECR and run through ECS/Fargate. API Gateway and an internal Application Load Balancer provide the API routing path.

## AWS components used

| Area | AWS services |
|---|---|
| Frontend hosting and delivery | S3, CloudFront |
| API access | API Gateway, VPC Link |
| Backend routing | Internal Application Load Balancer |
| Container image storage | ECR |
| Container execution | ECS, Fargate |
| Authentication integration | Cognito |
| Product and cart data | DynamoDB |
| Relational data configuration | RDS for PostgreSQL |
| Order event integration | SNS, SQS |
| Network foundation | VPC, subnets, route tables, gateways and security groups |

## Deployment work — module summary

### Module 0 — Workstation and AWS CLI readiness
Prepared the WSL deployment environment and used AWS CLI, Docker, Git, Node.js and npm. The recorded AWS commands use the Mumbai region (`ap-south-1`).

### Module 1 — Network foundation
The deployed backend networking includes an internal ALB in a VPC. The captured ALB details show subnet placement across two Availability Zones and four target groups for the microservices.

### Module 2 — Cognito authentication integration
The frontend contains Cognito configuration and the captured application session shows a signed-in user. The available evidence does not include a Cognito console screenshot, so no additional User Pool settings are claimed here.

### Module 3 — React frontend delivery
Built the React application and deployed the build output to the `ecommerce-frontend-0001` S3 bucket. The CloudFront distribution `d2qjqhj17g9cvt.cloudfront.net` served the deployed storefront. The evidence includes the bucket, distribution and live application.

### Module 4 — Product assets and data
Uploaded 20 product images to the S3 product-image path, updated product image URLs to the CloudFront domain and loaded product records into DynamoDB. The console evidence confirms 20 items in `ecommerce-products`; the `ecommerce-cart` table and a cart record are also shown. RDS PostgreSQL is represented in the application configuration, but the supplied evidence does not establish its final state.

### Module 5 — Backend container deployment
Built and pushed Docker images for all four services — Product, Cart, User and Order — to ECR. The ECS console evidence shows the `ecommerce-cluster` with four services and active task definitions. The Product service capture shows an active service with one running task. The internal ALB has four target groups and path-based routing for the service endpoints.

### Module 6 — API Gateway integration
The recorded API Gateway `/products` request returned product records. The API endpoint was used as the frontend-facing API path and is integrated with the private backend routing architecture.

### Module 7 — Storefront integration
Updated the frontend API configuration, generated a new production build and synchronized it to S3. The CloudFront-hosted application evidence shows the Products, Shopping Cart and My Orders pages.

### Module 8 — Order event integration
The `ecommerce-order-events` SNS topic is present in the AWS console evidence. Its SQS subscription is shown as **Confirmed**. An end-to-end email delivery test is not included in the supplied evidence.

### Module 9 — Custom domain and SSL
The project retains a custom-domain/SSL module, but no supplied deployment screenshot or command record confirms completion. It is therefore not represented as a completed deployment task.

### Module 10 — Cleanup record
Cleanup documentation remains available in the deployment folder. No cleanup execution is claimed because the supplied records do not show that the cleanup was run.

## Application validation

The captured storefront demonstrates the product catalogue, cart and order-history views. The command record also contains a successful response from the API Gateway products endpoint.

## Project folders

- `frontend/` — React application
- `services/` — Product, Cart, User and Order FastAPI services
- `data/` — product data and S3/DynamoDB-related scripts
- `deployment/` — module-level deployment summaries
- `local-deployment/` — local deployment assets, where present

The application code, dependencies, data, Dockerfiles and deployment scripts are retained without intentional changes in this documentation revision.
