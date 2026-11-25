output "table_name" {
  value = aws_dynamodb_table.items.name
}

output "table_arn" {
  value = aws_dynamodb_table.items.arn
}

output "api_url" {
  description = "URL publica de la API"
  value       = aws_apigatewayv2_stage.default.invoke_url
}
