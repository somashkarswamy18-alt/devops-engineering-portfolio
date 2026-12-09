
# AWS VPC Infrastructure Using Terraform

## Project Overview

This project demonstrates how to provision AWS networking
infrastructure using Terraform (Infrastructure as Code).

## Architecture Components

- AWS VPC
- Public Subnet
- Private Subnet
- Internet Gateway (IGW)
- NAT Gateway
- Elastic IP
- Public Route Table
- Private Route Table
- Security Group
- EC2 Instance

## Tools Used

- Terraform
- AWS
- Linux

## Implementation

1. Configure AWS provider.
2. Create VPC.
3. Create public and private subnets.
4. Configure Internet Gateway.
5. Create public route table.
6. Create Elastic IP and NAT Gateway.
7. Configure private route table.
8. Create security group.
9. Launch EC2 instance in public subnet.

## Validation

- Verify VPC and subnet creation.
- Verify route table associations.
- Verify Internet Gateway and NAT Gateway.
- Verify EC2 public IP assignment.
- Test network connectivity.

## Cleanup

Run `terraform destroy` to remove the
infrastructure created by this project.

## Key Learnings

- Terraform resource dependencies.
- Public vs private subnet routing.
- Internet Gateway vs NAT Gateway.
- Infrastructure provisioning using Terraform.
