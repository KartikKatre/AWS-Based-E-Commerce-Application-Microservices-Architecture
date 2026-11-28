# Module 8 — Order Events and Messaging

## Deployment record

The AWS console evidence shows an SNS topic named `ecommerce-order-events`. The topic has an SQS subscription, and the captured subscription status is **Confirmed**.

The project includes notification-related configuration for the order workflow. SNS and SQS form the event/messaging integration represented in this module.

## Outcome

The order-events SNS topic was present in the AWS account, and its SQS subscription was confirmed at the time of the screenshot.

## Evidence boundary

The supplied screenshot confirms the SNS topic and SQS subscription state. The evidence does not include a complete end-to-end message trace or confirmed SES email delivery, so those outcomes are not claimed here.
