variable "aws_region" {
  default     = "us-east-1"
  description = "aws region"
}

variable "vpc_cidr" {
  default     = "10.0.0.0/16"
  description = "default cidr range for vpc"
}

variable "sg-name" {
  default = "jumpserver-sg"
  description = "sg for jumphost server"
}