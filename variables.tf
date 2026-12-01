variable "region" {
  type        = string
  description = "Región a utilizar"
  default     = "us-east-1"
}

variable "project" {
  type        = string
  description = "Proyecto para practicar"
  default     = "tyba-prep"
}

variable "environment" {
  type        = string
  description = "Entorno de despliegue"
  default     = "dev"
}

variable "aws_account_id" {
  type        = string
  description = "ID de la cuenta de AWS"
}