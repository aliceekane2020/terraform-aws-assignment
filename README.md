\# AWS Infrastructure Deployment Using Terraform



\## Project Overview



This project demonstrates the design and configuration of AWS infrastructure using Terraform (Infrastructure as Code).



The objective was to build a reusable Terraform module that defines a secure, scalable AWS network environment with public and private subnets, application servers, and load balancing.



\*\*Region:\*\* `us-east-1`  

\*\*Environment:\*\* Development  

\*\*Tool:\*\* Terraform



\## Architecture



The proposed infrastructure includes:



\- \*\*VPC:\*\* A dedicated VPC using CIDR `10.0.0.0/16`.

\- \*\*Public Subnets:\*\* Two public subnets across separate Availability Zones.

\- \*\*Private Subnets:\*\* Two private subnets across separate Availability Zones.

\- \*\*Internet Gateway:\*\* Provides internet connectivity for public resources.

\- \*\*NAT Gateway:\*\* Allows private instances to access the internet for outbound updates.

\- \*\*Application Load Balancer:\*\* Distributes incoming HTTP traffic across the application servers.

\- \*\*EC2 Instances:\*\* Two application servers deployed in private subnets.

\- \*\*Security Groups:\*\* Restrict inbound traffic and allow application traffic from the load balancer.

\- \*\*IAM and Systems Manager:\*\* Provides secure instance management without requiring SSH access.



\## Project Structure



```text

terraform-aws-assignment/

│

├── environments/

│   └── dev/

│       ├── main.tf

│       ├── provider.tf

│       ├── variables.tf

│       ├── terraform.tfvars

│       ├── versions.tf

│       ├── .terraform.lock.hcl

│       └── tfplan.txt

│

├── modules/

│   └── simple-vpc/

│       ├── main.tf

│       └── variables.tf

│

└── .gitignore

```



\## Tools and Technologies



| Tool | Purpose |

|---|---|

| Terraform | Infrastructure as Code |

| AWS | Cloud infrastructure platform |

| AWS Provider | Terraform integration with AWS |

| PowerShell | Command-line execution on Windows |

| Git | Version control |

| GitHub | Source code repository and submission |



\## Implementation Steps



1\. Created a reusable Terraform module for the VPC and supporting AWS resources.

2\. Configured public and private subnets across two Availability Zones.

3\. Added Internet Gateway, NAT Gateway, route tables, and associations.

4\. Configured security groups for the load balancer and EC2 instances.

5\. Created an Application Load Balancer and target group.

6\. Configured two private EC2 application instances.

7\. Configured IAM role and instance profile for Systems Manager access.

8\. Initialized Terraform and installed the required AWS provider.

9\. Formatted and validated the Terraform configuration.

10\. Generated and reviewed the Terraform execution plan.



\## Terraform Commands Used



```powershell

terraform fmt -recursive

terraform init

terraform validate

terraform plan -out=tfplan

terraform show -no-color tfplan > tfplan.txt

```



\## Validation Results



The Terraform configuration passed validation successfully.



The execution plan reported:



\- \*\*26 resources to add\*\*

\- \*\*0 resources to change\*\*

\- \*\*0 resources to destroy\*\*



The readable execution plan was saved as `environments/dev/tfplan.txt`.



\## Security and Design Considerations



\- Application servers are deployed in private subnets.

\- The load balancer is publicly accessible.

\- EC2 instances do not require public IP addresses.

\- Security groups restrict application traffic to the load balancer.

\- Systems Manager provides an alternative to direct SSH administration.

\- One NAT Gateway serves both private subnets to reduce development infrastructure costs, with the trade-off of reduced Availability Zone resilience.



\## Deployment Status



This assignment covers infrastructure design, Terraform configuration, initialization, validation, and execution planning.



\*\*No infrastructure was deployed to AWS.\*\* The `terraform apply` command was intentionally not executed.



\## Repository



GitHub: https://github.com/aliceekane2020/terraform-aws-assignment

