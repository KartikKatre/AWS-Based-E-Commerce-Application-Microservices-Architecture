# AWS Deployment — Module Summary

This folder records the modules associated with the AWS deployment of the e-commerce application. The pages describe the work and observed deployment outcomes; they are not step-by-step setup tutorials.

| Module | Area | Deployment record |
|---|---|---|
| [00 — Environment](./module00-prerequisites.md) | WSL, AWS CLI, Docker, Git, Node.js and npm | Workstation tools used for deployment; AWS CLI activity recorded in `ap-south-1` |
| [01 — Networking](./module01-networking.md) | VPC and private backend path | Internal ALB deployed in a VPC, with subnets across two AZs and four target groups |
| [02 — Authentication](./module02-cognito-authentication.md) | Cognito | Cognito configuration in frontend and signed-in storefront evidence |
| [03 — Frontend](./module03-frontend-deployment.md) | S3 and CloudFront | React build hosted in S3 and delivered through CloudFront |
| [04 — Data layer](./module04-data-layer.md) | S3, DynamoDB and RDS configuration | 20 product records and cart table shown in DynamoDB; product images stored in S3 |
| [05 — Backend](./module05-backend-deployment.md) | Docker, ECR, ECS/Fargate and ALB | Four service images pushed to ECR; four ECS services and four ALB target groups shown |
| [06 — API Gateway](./module06-api-gateway.md) | API Gateway and VPC Link | Products endpoint returned product data during recorded validation |
| [07 — Integration](./module07-frontend-backend-integration.md) | React, API Gateway, S3 and CloudFront | Frontend configuration updated and deployed; Products, Cart and Orders views captured |
| [08 — Notifications](./module08-notification.md) | SNS and SQS | Order-events topic and confirmed SQS subscription captured |
| [09 — Custom domain](./module09-custom-domain-and-ssl.md) | Route 53 and ACM | Module retained; completion is not established by supplied evidence |
| [10 — Cleanup](./module10-cleanup.md) | Resource cleanup | Reference retained; no cleanup execution evidence supplied |

## Evidence source

Screenshots and deployment command records are stored in the top-level `AWS-Ecommerce-Project-Evidence/` folder. Where a module is not directly confirmed by those records, its page explicitly states that limitation.
