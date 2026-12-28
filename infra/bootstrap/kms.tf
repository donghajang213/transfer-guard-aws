resource "aws_kms_key" "tfstate" {
  description             = "Encrypts Terraform state in S3"
  enable_key_rotation     = true
  deletion_window_in_days = 7
}

resource "aws_kms_alias" "tfstate" {
  name          = "alias/tg-tfstate"
  target_key_id = aws_kms_key.tfstate.key_id
}