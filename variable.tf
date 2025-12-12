
variable "function_name" {
    description = "The name of the function"
    type = string
    default = "Fidelis_lambda_function"
  
}

variable "runtime" {
    description = "Identifier of the function's runtime"
    type = string
    default = "python3.14"
  
}