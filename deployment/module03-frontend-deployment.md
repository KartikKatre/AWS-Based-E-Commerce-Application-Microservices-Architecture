# Module 3 — React Frontend Deployment

## Deployment record

The React application was built for production and deployed to Amazon S3. The recorded deployment commands show the build output synchronized to the `ecommerce-frontend-0001` bucket.

Amazon CloudFront was configured as the distribution layer for the frontend. The captured distribution uses the domain:

`d2qjqhj17g9cvt.cloudfront.net`

The evidence also shows the S3 bucket policy configured for CloudFront access and the frontend objects stored in the bucket.

## Outcome

The storefront was accessible through the CloudFront distribution. Captured application views include the product catalogue, shopping cart and order history.

## Evidence

- CloudFront distribution console
- S3 frontend bucket and object listing
- S3 bucket policy view
- Live CloudFront-hosted storefront pages
