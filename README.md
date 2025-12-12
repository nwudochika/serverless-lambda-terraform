# Terraform AWS Lambda Deployment (Python)

This project demonstrates how to deploy a Python-based AWS Lambda function using Terraform. The Lambda function accepts an input event containing a `name1` field and returns a success message.

---

## Project Overview

The goal of this project is to provision a working AWS Lambda function entirely through Terraform. Once deployed, the function can be tested with a JSON event input to verify the output message.

---

## Lambda Function

The following function is deployed **exactly as provided**:

```python
import json

def lambda_handler(event, context):
    # Process code
    message = f'{event["name1"]} ran the function successfully!'

    return {
        'statusCode': 200,
        'body': json.dumps(message)
    }

```

## Technologies Used
- Terraform
- AWS Lambda
- Python 3.14
- AWS IAM

## How to Deploy
### Initialize Terraform
terraform init

### Validate configuration
terraform validate

### Preview changes
terraform plan

### Apply configuration
terraform apply

![Lambda view in console IMAGE](./images/lambda%20function%20page%20with%20result.png)