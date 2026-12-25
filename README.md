# Automated Tech Fest Website Deployment on AWS

## Student Information
- Name: Areeba Mahnoor Fatima
- Registration No: FA24B1-SE-044
- Semester: 5th
- Course: Cloud Computing
- Lab: Open Ended Lab

## Project Overview
This project automates the deployment of a university Tech Fest
website on AWS using Terraform and Ansible. Terraform creates
the cloud infrastructure, while Ansible installs Nginx and
deploys the website on two Ubuntu EC2 instances.

## Tools and Technologies
- AWS
- Terraform
- Ansible
- Nginx
- GitHub and GitHub Codespaces
- GitHub Actions
- HTML and CSS

## Network Design and Justification
- Region: ap-south-1 (Mumbai)
- VPC CIDR: 10.0.0.0/16
- Public Subnet 1: 10.0.1.0/24
- Public Subnet 2: 10.0.2.0/24
- Two different availability zones
- Internet Gateway and public route table

Two public subnets in different availability zones were selected
to improve availability and distribute the servers across
separate locations. Public subnets simplify SSH access and
package installation for this educational lab.

## EC2 Configuration
Two Ubuntu 24.04 EC2 instances of type t3.micro were selected.
The instance type was verified as Free Tier eligible.
Terraform variables and validation rules allow controlled
configuration of the infrastructure.

## Web Server Selection
Nginx was selected because it is lightweight, efficient and
easy to configure. Ansible uses a Jinja2 template to deploy
the website and display the hostname of each server.

## Load Balancing
An AWS Application Load Balancer distributes HTTP requests
between both EC2 instances using a single website address.
Different server hostnames verify traffic distribution.

## Security and Cost Management
- SSH port 22 is restricted to the Codespace public IP.
- HTTP port 80 is publicly accessible.
- SSH private keys are stored outside the repository.
- Terraform state is stored in a private S3 bucket.
- S3 versioning, encryption and state locking are used.
- Sensitive files are excluded using .gitignore.
- Small EC2 instances and resource tags are used.
- Terraform destroy removes the deployed infrastructure.
- The S3 backend is managed separately.
- Free Tier eligibility does not guarantee zero charges.

## Extra Feature
GitHub Actions automatically checks Terraform formatting,
initializes providers and validates the configuration.
This helps identify configuration errors without deploying
AWS resources.

## Deployment Procedure

Prerequisites: AWS authentication, Terraform, Ansible,
an SSH key pair and a secured S3 backend bucket.

1. Configure terraform.tfvars with the region, instance type,
   server count, trusted SSH CIDR and SSH public key.
2. Run terraform init with the S3 bucket name.
3. Run terraform validate.
4. Run terraform plan.
5. Run terraform apply.
6. Obtain public IP addresses using terraform output.
7. Generate the Ansible inventory using these IP addresses.
8. Test connectivity using the Ansible ping module.
9. Run ansible-playbook -i inventory.ini playbook.yml.
10. Open the load balancer URL in a browser.
11. Refresh the website to verify different server hostnames.

## Testing Results
- Terraform successfully created 16 resources.
- Both EC2 instances passed the Ansible ping test.
- Nginx and the website were deployed successfully.
- Load balancing was verified using different hostnames.
- The second Ansible execution returned changed=0.
- Terraform plan reported no infrastructure changes.

## Cleanup
Run terraform destroy from the terraform directory.
Verify that no project EC2 instances or load balancers
remain running in the AWS Console.

Retain the secured S3 backend only while it is needed for
the instructor demonstration, then remove it separately.

## Conclusion
The project demonstrates Infrastructure as Code,
configuration management, load balancing, remote state,
idempotency and automated infrastructure validation.
