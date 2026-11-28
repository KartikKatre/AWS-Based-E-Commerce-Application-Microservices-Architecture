# React Frontend

## Role in the application

This React application is the customer-facing storefront for the e-commerce platform. It provides the product catalogue, shopping cart, order-history views and navigation between them.

## Application areas

- **Products** — displays product information and image assets
- **Cart** — displays cart contents and totals
- **Orders** — displays order-history information
- **Navbar** — provides navigation across the storefront

## AWS deployment record

The production frontend build was synchronized to the Amazon S3 bucket `ecommerce-frontend-0001` and served through the CloudFront distribution recorded in the deployment configuration.

The frontend's AWS configuration connects the application to Cognito-related authentication settings and the API Gateway backend endpoint. Product image URLs use the CloudFront distribution.

## Validation evidence

The supplied screenshots show the deployed storefront on its Products, Shopping Cart and My Orders pages. The deployment command record includes the React production build, S3 synchronization and API Gateway products request.

The frontend source, package manifest, lockfile and dependencies are unchanged by this documentation update.
