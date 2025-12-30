terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  required_version = ">= 1.14.3"
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
  shared_credentials_files = ["../creds/credentials"]
  profile                  = "michel_cred"
}

module "ec2" {
  source = "../modules/ec2"
  availability_zone = var.availability_zone
  security_group    = module.security.security_group
  private_key       = file("../creds/michel_keypair.pem")
}
module "ebs" {
  source = "../modules/ebs"
  availability_zone = var.availability_zone
}

resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdh"
  volume_id   = module.ebs.volume_id
  instance_id = module.ec2.instance_id
}

module "elip" {
  source = "../modules/elip"
  instance_id = module.ec2.instance_id
}

module "security" {
  source = "../modules/security"
}