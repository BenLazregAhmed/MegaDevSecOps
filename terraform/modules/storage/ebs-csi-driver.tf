# 1. Install EBS CSI Driver with COMPLETE removal of IAM references
resource "aws_eks_addon" "ebs_csi_driver" {
  cluster_name  = var.eks_name
  addon_name    = "aws-ebs-csi-driver"
  addon_version = "v1.31.0-eksbuild.1" # Must match exactly

  # Critical Academy-specific settings:
  service_account_role_arn = null # Explicit null (not empty string)

  //depends_on = [aws_eks_node_group.general]
}
