terraform {
  backend "s3" {
    bucket       = "tg-tfstate-4e2aae0c"
    key          = "network/terraform.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
  }
}