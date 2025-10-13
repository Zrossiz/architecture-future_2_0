project_name = "buduschee2-0"
aws_region   = "us-east-1"
admin_cidr   = "203.0.113.0/24"
ssh_public_key_path = "~/.ssh/id_rsa.pub"

bastion_instance_type = "t3.micro"
bastion_root_volume_size = 20

ai_instance_type = "t3.large"
fintech_instance_type = "t3.large"
ai_app_count = 2
fintech_app_count = 2
app_root_volume_size = 100

db_engine = "sqlserver-se"
db_engine_version = "15.00"
db_instance_class = "db.t3.medium"
db_allocated_storage = 100
db_multi_az = false
db_name = "buduschee_db"
db_username = "adminuser"
db_password = "ReplaceWithSecurePassword123!"
db_port = 1433
