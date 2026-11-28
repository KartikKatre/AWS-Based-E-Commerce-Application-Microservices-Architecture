# Frontend — Deployment and Validation Record

## Application pages

The React storefront contains the following user-facing areas:

- **Products:** product catalogue with product images and prices
- **Shopping Cart:** cart items, quantities and totals
- **My Orders:** order-history view
- **Navigation:** links between the main storefront pages

## AWS deployment record

The frontend was built as a production React application and deployed to the S3 bucket `ecommerce-frontend-0001`. Amazon CloudFront delivered the deployed site through the distribution domain recorded in the project configuration.

The frontend configuration was updated to connect to the deployed API Gateway endpoint and to use the CloudFront-hosted product image assets. The deployment command history records the production build and S3 synchronization.

## Captured validation

The supplied screenshots show the CloudFront-hosted application displaying:

- Product catalogue
- Shopping cart with cart items
- Order history

The recorded API validation also returned product catalogue data from the API Gateway `/products` endpoint.

## Scope of this document

This page describes the frontend as captured during the AWS deployment. It is not a local setup guide and does not make claims about functionality that is not represented in the supplied application or evidence.
