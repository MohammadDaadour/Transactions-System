variable "region" {
  type    = string
  default = "eu-central-1"
}

variable "project" {
  type    = string
  default = "transactional-ledger"
}

variable "environment" {
  type    = string
  default = "prod"
}

# ---------- Network ----------
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

# ALB and RDS subnet groups need 2 AZs, so there are two subnets of each kind.
# The first of each matches your diagram.
variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.16.0/20", "10.0.32.0/20"]
}

# ---------- ECS / EC2 ----------
variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "asg_min_size" {
  type    = number
  default = 1
}

variable "asg_max_size" {
  type    = number
  default = 1 # As for the free tier, but you can increase this if you want to test scaling
}

variable "asg_desired_capacity" {
  type    = number
  default = 1
}

variable "container_port" {
  type    = number
  default = 3000
}

variable "container_memory" {
  type    = number
  default = 512
}

variable "image_tag" {
  type    = string
  default = "latest"
}

variable "service_desired_count" {
  type    = number
  default = 1
}

variable "health_check_path" {
  type    = string
  default = "/"
}

# ---------- RDS ----------
variable "db_engine_version" {
  type    = string
  default = "18"
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "db_allocated_storage" {
  type    = number
  default = 20
}

variable "db_name" {
  type    = string
  default = "tldb"
}

variable "db_username" {
  type    = string
  default = "postgres"
}

variable "db_password" {
  type      = string
  sensitive = true
}

# Set this to restore from your manual snapshot instead of creating an empty DB.
variable "db_snapshot_identifier" {
  type    = string
  default = null
}

# ---------- App environment variables (stored in SSM) ----------
variable "app_env" {
  description = "Non-secret env vars -> SSM String parameters"
  type        = map(string)
  default = {
    NODE_ENV = "production"
  }
}

variable "app_secrets" {
  description = "Secret env vars -> SSM SecureString parameters"
  type        = map(string)
  sensitive   = true
  default     = {}
}

variable "auth_trust_host" {
  type    = bool
  default = true
}