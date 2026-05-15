# Указываем какой провайдер используем
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Настройка провайдера AWS
provider "aws" {
  region = "eu-north-1"
}

# Создаём S3 bucket
resource "aws_s3_bucket" "my_first_bucket" {
  bucket = "my-terraform-bucket-1705"  # имя должно быть уникальным глобально

  tags = {
    Name        = "My First Bucket"
    Environment = "Learning"
  }
}