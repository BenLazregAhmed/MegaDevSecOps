terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.81.0"
    }
  }
}
# resource "aws_iam_role" "eks" {
#   name = "${var.env}-${var.eks_name}-eks-cluster"
#
#   assume_role_policy = <<POLICY
# {
#   "Version": "2012-10-17",
#   "Statement": [
#     {
#       "Effect": "Allow",
#       "Action": "sts:AssumeRole",
#       "Principal": {
#         "Service": "eks.amazonaws.com"
#       }
#     }
#   ]
# }
# POLICY
# }
#
# resource "aws_iam_role_policy_attachment" "eks" {
#   policy_arn = aws_iam_role.eks.arn
#   role       = aws_iam_role.eks.name
# }

data "aws_iam_role" "lab_role" {
  name = "LabRole"
}
resource "aws_eks_cluster" "eks" {
  name     = "${var.env}-${var.eks_name}"
  version  = var.eks_version
  role_arn = data.aws_iam_role.lab_role.arn

  vpc_config {
    endpoint_private_access = false
    endpoint_public_access  = true
    subnet_ids = [
      var.private_zone1Id,
      var.private_zone2Id
    ]
  }

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = true
  }

  lifecycle {
    ignore_changes = [
      role_arn,  # Lab roles often change in Academy environments
      kubernetes_network_config,
      vpc_config[0].security_group_ids,
      tags,
      tags_all
    ]
  }
}