# Module 4 — Product Assets and Application Data

## Deployment record

### Product images

Product images were uploaded to the S3 frontend bucket under the product-image path. The evidence shows 20 objects in the `images/products/` location. Product image URLs were updated to use the CloudFront distribution domain.

### DynamoDB

The AWS console evidence shows two active DynamoDB tables:

- `ecommerce-products`
- `ecommerce-cart`

The product table scan returned 20 items. A cart table item is also visible in the supplied console capture.

### Relational data configuration

The application and deployment configuration include Amazon RDS for PostgreSQL for the User and Order service data path. The supplied evidence set does not include a clear RDS database status capture, so this document does not claim a verified database state.

## Outcome

The product catalogue data and product image delivery path were populated and visible in the deployed application. The cart table was also present with a captured record.

## Evidence

The screenshots show the S3 product image objects, DynamoDB table list, 20 product records and a cart record. The command history includes the product image URL update and DynamoDB loading activity.
