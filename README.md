# AWS High Availability Application Infrastructure

Complete Terraform configuration for a highly available AWS application deployment with:

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                     Internet (0.0.0.0/0)                    │
└──────────────────────┬──────────────────────────────────────┘
                       │
        ┌──────────────▼──────────────┐
        │ Application Load Balancer   │
        │ (Multi-AZ)                  │
        └──────────────┬──────────────┘
                       │
        ┌──────────────┴──────────────┐
        │                             │
┌───────▼────────┐        ┌───────────▼────────┐
│  Public Subnet │        │  Public Subnet     │
│  (AZ-1)        │        │  (AZ-2)            │
│  NAT Gateway   │        │  NAT Gateway       │
└────────┬───────┘        └───────┬────────────┘
         │                        │
┌────────▼───────┐        ┌───────▼────────────┐
│ Private Subnet │        │ Private Subnet     │
│ (AZ-1)         │        │ (AZ-2)             │
│ ┌────────────┐ │        │ ┌────────────┐    │
│ │ EC2 Auto   │ │        │ │ EC2 Auto   │    │
│ │ Scaling    │ │        │ │ Scaling    │    │
│ │ Instances  │ │        │ │ Instances  │    │
│ └────────────┘ │        │ └────────────┘    │
└────────────────┘        └────────────────────┘
```

## Features

- **Multi-AZ Deployment** — Instances spread across multiple availability zones
- **Application Load Balancer** — Distributes traffic with health checks
- **Auto Scaling Group** — Automatically scales instances based on CPU metrics
- **CloudWatch Alarms** — Triggers scaling based on CPU utilization
- **Security Groups** — Proper ingress/egress rules for ALB and EC2
- **VPC with Public & Private Subnets** — Secure network architecture
- **Launch Template** — Consistent instance configuration with user data
- **Session Stickiness** — Load balancer maintains sticky sessions

## Prerequisites

- Terraform >= 1.5.0
- AWS CLI configured with appropriate credentials
- AWS account with permissions for EC2, ALB, ASG, CloudWatch

## Quick Start

### 1. Initialize Terraform

```bash
cd AWS_Terraform_HA_project
terraform init
```

### 2. Customize Variables

```bash
# Copy example variables file
cp terraform.tfvars.example terraform.tfvars

# Edit with your preferred values
# Key variables to customize:
# - aws_region: AWS region for deployment
# - instance_type: EC2 instance type (default: t3.micro for free tier)
# - asg_min_size/max_size: Scaling limits
# - asg_desired_capacity: Initial number of instances
```

### 3. Validate & Plan

```bash
terraform fmt       # Format code
terraform validate  # Validate configuration
terraform plan      # Review planned changes
```

### 4. Deploy

```bash
terraform apply     # Deploy infrastructure
```

## Outputs

After deployment, Terraform will output:

```
application_url       - Direct URL to access the application
alb_dns_name         - DNS name of the load balancer
autoscaling_group_id - ASG identifier
target_group_arn     - Target group for instances
```

## Key Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `aws_region` | us-east-1 | AWS region |
| `instance_type` | t3.micro | EC2 instance type |
| `asg_min_size` | 2 | Minimum instances in ASG |
| `asg_max_size` | 4 | Maximum instances in ASG |
| `asg_desired_capacity` | 2 | Desired initial instances |
| `health_check_path` | / | Health check endpoint |
| `target_port` | 80 | Application port |

## Scaling Configuration

The Auto Scaling Group includes CloudWatch alarms that automatically:

- **Scale UP** — When CPU > 70% for 2 minutes
- **Scale DOWN** — When CPU < 30% for 2 minutes

Minimum 1 instance is added/removed per scaling action with 5-minute cooldown.

## Security Considerations

1. **ALB Security Group** — Allows HTTP (80) and HTTPS (443) from anywhere
2. **EC2 Security Group** — Allows traffic only from ALB
3. **SSH Access** — Allows SSH (22) from anywhere (consider restricting)
4. **Private Subnets** — EC2 instances in private subnets for security

## Monitoring

CloudWatch alarms are automatically created:

- `ha-asg-cpu-high` — Triggers scale-up action
- `ha-asg-cpu-low` — Triggers scale-down action

## Cleanup

To destroy all resources:

```bash
terraform destroy
```

## File Structure

```
AWS_Terraform_HA_project/
├── versions.tf                    # Terraform & provider versions
├── provider.tf                    # AWS provider configuration
├── variables.tf                   # Variable definitions
├── main.tf                        # Main resource definitions
├── outputs.tf                     # Output values
├── user_data.sh                   # EC2 user data script
├── terraform.tfvars.example       # Example variable values
├── .gitignore                     # Git ignore rules
└── README.md                      # This file
```

## Best Practices Implemented

- ✅ Separated version constraints in `versions.tf`
- ✅ Modular file organization
- ✅ Comprehensive variable descriptions
- ✅ Resource tagging strategy
- ✅ Health checks and monitoring
- ✅ Multi-AZ deployment
- ✅ Security group isolation
- ✅ Auto-scaling policies
- ✅ Instance refresh strategy
- ✅ Proper dependencies

## Troubleshooting

### Instances not becoming healthy
- Check security group rules allow ALB to reach instances
- Verify health check path is correct
- Check user data script executed successfully in instance logs

### ASG not scaling
- Verify CloudWatch alarms are in OK state
- Check instance CPU utilization meets thresholds
- Ensure desired_capacity < max_size

### Cannot connect to application
- Verify ALB is in Active state
- Check target group has healthy targets
- Ensure security groups allow traffic

## Support

For issues or questions, refer to:
- AWS Terraform Provider: https://registry.terraform.io/providers/hashicorp/aws
- Terraform Documentation: https://www.terraform.io/docs
- AWS Documentation: https://docs.aws.amazon.com

---

**Created:** February 2026  
**Terraform Version:** >= 1.5.0  
**AWS Provider:** ~> 5.0
