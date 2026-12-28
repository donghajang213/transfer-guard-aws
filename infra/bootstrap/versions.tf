terraform {
    required_version = ">= 1.17"

    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 6.0"
        }

        random = {
            source = "hashicorp/random"
            version = "~> 3.6"
        }
    }
}

provider "aws" {
    region = "ap-southeast-2"

    default_tags {
        tags = {
            Project = "transfer-guard"
            ManagedBy = "terraform"
        }
    }
}