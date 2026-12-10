project_name = "terraform-assignment"

# VPC network
vpc_cidr = "10.0.0.0/16"

# First Availability Zone
availability_zone = "us-east-1a"

# Second Availability Zone
availability_zone_2 = "us-east-1b"

# First public and private subnets
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"

# Second public and private subnets
public_subnet_2_cidr  = "10.0.3.0/24"
private_subnet_2_cidr = "10.0.4.0/24"

# EC2 configuration
instance_type = "t3.micro"