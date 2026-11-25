variable "name" {
  type        = string
  description = "Nombre de la función Lambda"
}

variable "source_file" {
  type        = string
  description = "dirección del archivo fuente de la función Lambda"
}

variable "table_arn" {
  type        = string
  description = "arn de la tabla DynamoDB"
}

variable "memory_size" {
  type        = number
  description = "Tamaño de memoria para la función Lambda"
  default     = 128
}

variable "timeout" {
  type        = number
  description = "Tiempo de espera para la función Lambda"
  default     = 5
}

variable "log_retention_days" {
  type        = number
  description = "retención de logs para la función Lambda"
  default     = 3
}

variable "environment" {
  type        = map(string)
  description = "Variables de entorno de la Lambda"
  default     = {}
}
