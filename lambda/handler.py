import json


def lambda_handler(event, context):
    query_params = event.get("queryStringParameters") or {}

    name = query_params.get("name", "World")

    response = {
        "message": f"Hello, {name}!",
        "project": "Terraform VPC",
        "status": "success"
    }

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(response)
    }