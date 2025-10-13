variable "project_name" { default = "buduschee2-0" }
variable "aws_region" { default = "us-east-1" }

variable "vpc_cidr" { default = "10.10.0.0/16" }

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.10.1.0/24", "10.10.2.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.10.101.0/24", "10.10.102.0/24"]
}

variable "admin_cidr" {
  description = "CIDR for SSH access"
  default     = "0.0.0.0/0"
}

variable "ssh_public_key_path" { default = "~/.ssh/id_rsa.pub" }

variable "bastion_instance_type" { default = "t3.micro" }
variable "bastion_root_volume_size" { default = 20 }

variable "ai_instance_type" { default = "t3.large" }
variable "fintech_instance_type" { default = "t3.large" }

variable "ai_app_count" { default = 2 }
variable "fintech_app_count" { default = 2 }
variable "app_root_volume_size" { default = 100 }

variable "db_engine" { default = "sqlserver-se" }
variable "db_engine_version" { default = "15.00" }
variable "db_instance_class" { default = "db.t3.medium" }
variable "db_allocated_storage" { default = 100 }
variable "db_multi_az" { default = false }
variable "db_name" { default = "buduschee_db" }
variable "db_username" { default = "adminuser" }
variable "db_password" { default = "ChangeMe123!" }
variable "db_port" { default = 1433 }
