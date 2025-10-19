module "vpc" {
  source = "../../modules/vpc"
  name = "dev"
  vpc_cidr = "10.0.0.0/16"
  vpc_availability_zones = ["us-east-1a", "us-east-1b"]
}

module "eks" {
  source = "../../modules/eks"
  private_zone1Id = module.vpc.private_subnet_ids[0]
  private_zone2Id = module.vpc.private_subnet_ids[1]
  eks_name = "cluster"
  env = "dev"
  eks_version = "1.30"
  depends_on = [module.vpc]
}

module "nodes" {
  source = "../../modules/nodegroup"
  private_zone1Id = module.vpc.private_subnet_ids[0]
  private_zone2Id = module.vpc.private_subnet_ids[1]
  eks_name = module.eks.eks_name
  env = "dev"
  eks_version = "1.30"
  depends_on = [module.eks]
}
module "helms" {
  source = "../../modules/helms"
  eks_name = module.eks.eks_name
  vpc_id = module.vpc.vpc_id
  public_1Id = module.vpc.public_subnets_ids[0]
  public_2Id = module.vpc.public_subnets_ids[1]
}
module "storage" {
  source = "../../modules/storage"
  eks_name = module.eks.eks_name
}