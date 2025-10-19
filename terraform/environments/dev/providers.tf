terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.81.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "2.12.1" # Pinned to a specific working version
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.27.0" # Needed for EKS cluster access
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_eks_cluster" "eks" {
  name = module.eks.eks_name
}

data "aws_eks_cluster_auth" "eks" {
  name = module.eks.eks_name
}

provider "kubernetes" {
  host                   = data.aws_eks_cluster.eks.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.eks.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.eks.token
}

provider "helm" {
  kubernetes {
    host                   = data.aws_eks_cluster.eks.endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.eks.certificate_authority[0].data)
    token                  = data.aws_eks_cluster_auth.eks.token
  }
}