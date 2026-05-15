terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

# Ключ для SSH подключения
resource "aws_key_pair" "my_key" {
  key_name   = "terraform-key"
  public_key = file("~/.ssh/id_rsa.pub")
}

# Группа безопасности — открываем порт 22 (SSH)
resource "aws_security_group" "my_sg" {
  name        = "terraform-sg"
  description = "Allow SSH"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 сервер
resource "aws_instance" "my_server" {
  ami                    = "ami-09a9858973b288bdd"  # Ubuntu 22.04 eu-north-1
  instance_type          = "t3.micro"               # бесплатный tier

  key_name               = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]

  tags = {
    Name = "my-first-server"
  }
}

# Выводим IP адрес сервера после создания
output "server_ip" {
  value = aws_instance.my_server.public_ip
}