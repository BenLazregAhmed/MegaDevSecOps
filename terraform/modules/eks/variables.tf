variable "private_zone1Id" {
  type = string
  description = "private subnet id in zone1"
}
variable "private_zone2Id" {
  type = string
  description = "private subnet id in zone2"
}
variable "eks_version" {
  type = string
  default = "1.30"
}
variable "env" {
  default = "dev"
}
variable "eks_name" {
  default = "demo-cluster"
}