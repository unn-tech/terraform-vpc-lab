module "vpc" {
  source = "./modules/vpc"

  vpc_cidr    = var.vpc_cidr
  environment = var.environment

  public_subnets = {
    public_a = {
      cidr_block        = "10.0.1.0/24"
      availability_zone = "ap-south-1a"
    }

    public_b = {
      cidr_block        = "10.0.2.0/24"
      availability_zone = "ap-south-1b"
    }
  }

  private_subnets = {
    private_a = {
      cidr_block        = "10.0.11.0/24"
      availability_zone = "ap-south-1a"
    }

    private_b = {
      cidr_block        = "10.0.12.0/24"
      availability_zone = "ap-south-1b"
    }
  }

  tags = local.common_tags
}
