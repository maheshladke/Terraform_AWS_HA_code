################################################################################
# AWS Provider Configuration
################################################################################

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

################################################################################
# VPC and Network Configuration
################################################################################

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.11.0/24"]
}

################################################################################
# EC2 Instance Configuration
################################################################################

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_name_filter" {
  description = "AMI name filter for Ubuntu 22.04 LTS"
  type        = string
  default     = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
}

variable "ami_owner" {
  description = "AMI owner (Canonical for Ubuntu)"
  type        = string
  default     = "099720109477"
}

variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = 20
}

################################################################################
# Application Load Balancer Configuration
################################################################################

variable "alb_name" {
  description = "Name for the Application Load Balancer"
  type        = string
  default     = "ha-alb"
}

variable "alb_internal" {
  description = "Whether ALB is internal"
  type        = bool
  default     = false
}

variable "target_port" {
  description = "Port for health check and forwarding"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Health check path"
  type        = string
  default     = "/"
}

variable "health_check_interval" {
  description = "Health check interval in seconds"
  type        = number
  default     = 30
}

variable "health_check_timeout" {
  description = "Health check timeout in seconds"
  type        = number
  default     = 5
}

variable "healthy_threshold" {
  description = "Number of consecutive healthy checks required"
  type        = number
  default     = 2
}

variable "unhealthy_threshold" {
  description = "Number of consecutive unhealthy checks required"
  type        = number
  default     = 3
}

################################################################################
# Auto Scaling Group Configuration
################################################################################

variable "asg_name" {
  description = "Name for the Auto Scaling Group"
  type        = string
  default     = "ha-asg"
}

variable "asg_min_size" {
  description = "Minimum number of instances in ASG"
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Maximum number of instances in ASG"
  type        = number
  default     = 4
}

variable "asg_desired_capacity" {
  description = "Desired number of instances in ASG"
  type        = number
  default     = 2
}

variable "asg_health_check_type" {
  description = "Health check type for ASG (EC2 or ELB)"
  type        = string
  default     = "ELB"
}

variable "asg_health_check_grace_period" {
  description = "Time (seconds) before applying health checks"
  type        = number
  default     = 300
}

################################################################################
# Tagging
################################################################################

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "ha-app"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default = {
    Terraform   = "true"
    Project     = "HA-Application"
    Environment = "production"
  }
}
