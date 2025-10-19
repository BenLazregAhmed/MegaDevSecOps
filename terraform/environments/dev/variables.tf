variable "name" {
  type        = string
  description = "Name prefix for resources"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
}
variable "availability_zones" {
  type = list(string)
  description = "vpc availability zones"
}
variable "cluster_name" {
  type = string
  description = "eks cluster name"
}
variable "region" {
  type = string
  description = "aws region value"
}