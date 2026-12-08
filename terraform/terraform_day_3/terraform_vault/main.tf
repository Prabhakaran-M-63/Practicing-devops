terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

provider "vault" {
  address          = "http://13.232.17.95:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id   = "1a18361c-99a9-d563-3284-0fee41d84c88"
      secret_id = "59953538-0cae-f027-3e88-03dffa77a653"
    }
  }
}

data "vault_kv_secret_v2" "ec2" {
  mount = "secret"
  name  = "ec2"
}

variable "environment" {
  default = "prod"
}

resource "aws_instance" "practicing-instance-vault" {
  ami           = data.vault_kv_secret_v2.ec2.data["ami"]
  instance_type = "t3.micro"
  monitoring    = var.environment == "prod" ? true : false
  key_name      = "terraform_vaults"

  tags = {
    Name = "terraform_vault_dev"
  }
}

output "ec2_name" {
  value = upper(aws_instance.practicing-instance-vault.key_name)
}
