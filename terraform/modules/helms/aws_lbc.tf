
data "aws_iam_role" "lbc_role" {
  name = "LabRole"
}
# data "aws_iam_policy_document" "aws_lbc" {
#   statement {
#     effect = "Allow"
#
#     principals {
#       type        = "Service"
#       identifiers = ["pods.eks.amazonaws.com"]
#     }
#
#     actions = [
#       "sts:AssumeRole",
#       "sts:TagSession"
#     ]
#   }
# }
#
# resource "aws_iam_role" "aws_lbc" {
#   name               = "${var.eks_name}-aws-lbc"
#   assume_role_policy = data.aws_iam_policy_document.aws_lbc.json
# }
#
# resource "aws_iam_policy" "aws_lbc" {
#   policy = file("${path.module}/AWSLBController.json")
#   name   = "AWSLoadBalancerController"
# }
#
# resource "aws_iam_role_policy_attachment" "aws_lbc" {
#   policy_arn = aws_iam_policy.aws_lbc.arn
#   role       = aws_iam_role.aws_lbc.name
# }
#
# resource "aws_eks_pod_identity_association" "aws_lbc" {
#   cluster_name    = var.eks_name
#   namespace       = "kube-system"
#   service_account = "aws-load-balancer-controller"
#   role_arn        = data.aws_iam_role.lbc_role.arn
# }
# Remove all IAM role/policy creation blocks since you can't create them
# Keep only the Helm release and use the LabRole directly


# resource "helm_release" "aws_lbc" {
#   name       = "aws-load-balancer-controller"
#   repository = "https://aws.github.io/eks-charts"
#   chart      = "aws-load-balancer-controller"
#   namespace  = "kube-system"
#
#   set {
#     name  = "clusterName"
#     value = var.eks_name
#   }
#
#   # Use the default ServiceAccount (inherits node IAM role)
#   set {
#     name  = "serviceAccount.create"
#     value = "false"
#   }
#   set {
#     name  = "serviceAccount.name"
#     value = "default"
#   }
#
#   # Disable IRSA (not needed in AWS Academy)
#   set {
#     name  = "serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
#     value = ""
#   }
#
#   # Allow inheriting node IAM role
#   set {
#     name  = "hostNetwork"
#     value = "true"
#   }
#
#   # Explicit subnet selection (if needed)
#   set {
#     name  = "subnets"
#     value = "{${join(",", [var.public_1Id, var.public_2Id])}}"
#   }
# }

