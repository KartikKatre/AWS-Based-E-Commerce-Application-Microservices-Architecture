# Module 6 — API Gateway Integration

## Deployment record

Amazon API Gateway was used as the frontend-facing API entry point. The application architecture connects API Gateway to the private backend through a VPC Link and the internal Application Load Balancer.

The deployment command history contains a request to the API Gateway `/products` endpoint. The recorded response returned product data, including product identifiers, names, descriptions, prices, stock values and CloudFront image URLs.

A request to the `/cart` path is also present in the command history; the clearest captured successful response in the supplied record is the products endpoint.

## Outcome

The API Gateway products route was reachable during the recorded validation and returned the product catalogue data.

## Evidence boundary

The terminal output is direct evidence of the products API response. The current evidence package does not provide a complete API Gateway console export of every route, authorizer and CORS setting, so those details are not claimed as independently verified here.
