#region
variable "aws_region" {
  description = "aws region"
  type        = string
}

#VPC
variable "vpc_name" {
  description = "name for vpc"
  type        = string
}

variable "azs" {
  description = "default Availability Zones"
  type        = list(string)
}

variable "vpc_cidr" {
  description = "default cidr range for vpc"
  type        = string
}

variable "public_subnets" {
  description = "public subnet vpc"
  type        = list(string)
}

variable "private_subnets" {
  description = "private subnet vpc"
  type        = list(string)
}

#EC2
variable "Ec2_name" {
  description = "Ec2 name"
  type        = string
}

variable "ami" {
  description = "ami id"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_pair" {
  description = "key pair"
  type        = string
}