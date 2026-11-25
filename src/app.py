import json
import os
import uuid

import boto3

# Se crea FUERA del handler: se reutiliza entre invocaciones "warm" (reduce latencia)
table = boto3.resource("dynamodb").Table(os.environ["TABLE_NAME"])


def respond(status, body):
    return {
        "statusCode": status,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(body),
    }


def lambda_handler(event, context):
    method = event["requestContext"]["http"]["method"]
    # Log estructurado (JSON): fácil de consultar en CloudWatch Logs Insights
    print(json.dumps({"level": "INFO", "method": method,
                      "path": event.get("rawPath"),
                      "request_id": context.aws_request_id}))

    if method == "POST":
        try:
            data = json.loads(event.get("body") or "{}")
        except json.JSONDecodeError:
            return respond(400, {"error": "JSON invalido"})
        item = {"id": str(uuid.uuid4()), "name": str(data.get("name", ""))[:100]}
        table.put_item(Item=item)
        return respond(201, item)

    if method == "GET":
        item_id = (event.get("pathParameters") or {}).get("id")
        result = table.get_item(Key={"id": item_id})
        if "Item" not in result:
            return respond(404, {"error": "no encontrado"})
        return respond(200, result["Item"])

    return respond(405, {"error": "metodo no permitido"})