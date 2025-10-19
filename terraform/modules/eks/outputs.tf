output "eks_name" {
  value = aws_eks_cluster.eks.name
}
output "certificate_authority" {
  value = aws_eks_cluster.eks.certificate_authority
}
output "cluster" {
  value = aws_eks_cluster.eks
}