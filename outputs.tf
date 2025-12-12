output "arn" {
    description = "ARN identifying your Lambda Function"
    value = aws_lambda_function.Fidelis.arn
  
}

output "last_modified" {
    description = "Date this resource was last modified."
    value = aws_lambda_function.Fidelis.last_modified
  
}

output "source_code_size" {
    description = "Size in bytes of the function .zip file."
    value = aws_lambda_function.Fidelis.source_code_size
  
}