variable "vpc_availability_zones" {
  type        = list(string)
  description = "Availability Zones"
  default     = ["us-east-1a", "us-east-1b"]
}
variable "vpc_cidr" {
  type        = string
  description = "CIDR"
  default     = "10.0.0.0/16"
}
variable "name" {
  type        = string
  description = "name of vpc"
  default     = "dev"
}
