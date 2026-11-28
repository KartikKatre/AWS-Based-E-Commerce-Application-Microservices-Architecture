# Module 7 — Frontend and Backend Integration

## Deployment record

The frontend configuration was updated to use the deployed AWS API endpoint and CloudFront asset domain. The React application was rebuilt, and the resulting build output was synchronized to the S3 frontend bucket.

The CloudFront-hosted application was then opened and captured in several application states:

- Product catalogue
- Shopping cart
- Order history

The terminal record also includes a successful API Gateway `/products` response containing the product catalogue.

## Outcome

The deployed frontend was served through CloudFront and displayed the main storefront pages. The API products endpoint returned product data during command-line validation.

## Evidence

The application screenshots show the Products, Cart and Orders views on the CloudFront domain. The command record contains the frontend rebuild and S3 sync activity.
