
# resource "aws_iam_role" "nodes" {
#   name = "${var.env}-${var.eks_name}-eks-nodes"
#
#   assume_role_policy = <<POLICY
# {
#   "Version": "2012-10-17",
#   "Statement": [
#     {
#       "Effect": "Allow",
#       "Action": "sts:AssumeRole",
#       "Principal": {
#         "Service": "ec2.amazonaws.com"
#       }
#     }
#   ]
# }
# POLICY
# }

# This policy now includes AssumeRoleForPodIdentity for the Pod Identity Agent
# resource "aws_iam_role_policy_attachment" "amazon_eks_worker_node_policy" {
#   policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
#   role       = aws_iam_role.nodes.name
# }
#
# resource "aws_iam_role_policy_attachment" "amazon_eks_cni_policy" {
#   policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
#   role       = aws_iam_role.nodes.name
# }

# resource "aws_iam_role_policy_attachment" "amazon_ec2_container_registry_read_only" {
#   policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
#   role       = aws_iam_role.nodes.name
# }
data "aws_iam_role" "lab_role" {
  name = "LabRole"
}
resource "aws_eks_node_group" "general" {
  cluster_name    = var.eks_name
  version         = var.eks_version
  node_group_name = "general"
  node_role_arn   = data.aws_iam_role.lab_role.arn

  subnet_ids = [
    var.private_zone1Id,
    var.private_zone2Id
  ]

  capacity_type  = "ON_DEMAND"
  instance_types = ["t2.medium"]

  scaling_config {
    desired_size = 1
    max_size     = 10
    min_size     = 0
  }

  update_config {
    max_unavailable = 1
  }

  labels = {
    role = "general"
  }

  # depends_on = [
  #   aws_iam_role_policy_attachment.amazon_eks_worker_node_policy,
  #   aws_iam_role_policy_attachment.amazon_eks_cni_policy,
  #   aws_iam_role_policy_attachment.amazon_ec2_container_registry_read_only,
  # ]

  # Allow external changes without Terraform plan difference
  lifecycle {
    ignore_changes = [
      node_role_arn,  # Critical for Academy labs
      scaling_config[0].desired_size,
      tags,
      tags_all,
      release_version  # AMI versions may auto-update
    ]
    create_before_destroy = true  # Safer replacement if needed
  }

}