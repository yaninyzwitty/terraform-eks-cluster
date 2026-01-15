locals {
  region = "eu-north-1"
  azs    = ["eu-north-1a", "eu-north-1b"]

  vpc_cidr    = "10.0.0.0/16"
  env         = "dev"
  eks_name    = "demo"
  eks_version = "1.34"

  private_subnets = {
    private_1 = {
      cidr = cidrsubnet(local.vpc_cidr, 3, 0)
      az   = local.azs[0]
    }
    private_2 = {
      cidr = cidrsubnet(local.vpc_cidr, 3, 1)
      az   = local.azs[1]
    }
  }

  public_subnets = {
    public_1 = {
      cidr = cidrsubnet(local.vpc_cidr, 3, 4)
      az   = local.azs[0]
    }
    public_2 = {
      cidr = cidrsubnet(local.vpc_cidr, 3, 5)
      az   = local.azs[1]
    }
  }
}
