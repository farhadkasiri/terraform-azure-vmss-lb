# Azure VMSS with Load Balancer, Nginx, and Apache

This Terraform configuration deploys:
- **Azure Virtual Machine Scale Sets (VMSS)** for both Nginx and Apache
- **Azure Load Balancer** to distribute traffic across the VM instances
- **Nginx** web server on one VMSS
- **Apache** web server on another VMSS

## Prerequisites

1. **Azure CLI** installed and configured
   ```bash
   az login
   az account set --subscription <your-subscription-id>
   ```

2. **Terraform** installed (version >= 1.0)
   - Download from [terraform.io](https://www.terraform.io/downloads)

3. **SSH Key Pair** generated
   ```bash
   ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa
   ```

## Quick Start

1. **Clone or navigate to this directory**

2. **Copy the example variables file**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

3. **Update `terraform.tfvars` with your values**
   - Update `ssh_public_key_path` to point to your SSH public key
   - Adjust other variables as needed

4. **Initialize Terraform**
   ```bash
   terraform init
   ```

5. **Review the deployment plan**
   ```bash
   terraform plan
   ```

6. **Deploy the infrastructure**
   ```bash
   terraform apply
   ```

7. **Get the Load Balancer URL**
   ```bash
   terraform output load_balancer_url
   ```

## Architecture

```
Internet
   |
   v
[Azure Load Balancer] (Public IP)
   |
   +---> [VMSS - Nginx] (2+ instances)
   |
   +---> [VMSS - Apache] (2+ instances)
```

The Load Balancer distributes HTTP traffic (port 80) across all VM instances in both scale sets.

## Configuration

### Variables

- `resource_group_name`: Name of the Azure resource group
- `location`: Azure region (e.g., "East US", "West Europe")
- `prefix`: Prefix for all resource names
- `vm_sku`: VM size (default: "Standard_B1s")
- `nginx_instance_count`: Number of Nginx VM instances
- `apache_instance_count`: Number of Apache VM instances
- `admin_username`: Admin username for SSH access
- `ssh_public_key_path`: Path to your SSH public key file
- `environment`: Environment tag (dev, staging, prod)

### Outputs

- `load_balancer_public_ip`: Public IP address of the Load Balancer
- `load_balancer_url`: Full URL to access the application
- `resource_group_name`: Name of the created resource group
- `nginx_vmss_id`: ID of the Nginx VMSS
- `apache_vmss_id`: ID of the Apache VMSS

## Accessing the Application

After deployment, access the application via:
```
http://<load_balancer_public_ip>
```

The Load Balancer will route requests to either Nginx or Apache instances. You can refresh the page multiple times to see different hostnames (indicating load balancing is working).

## SSH Access

To SSH into a VM instance:
1. Get the private IP of an instance from Azure Portal
2. SSH using:
   ```bash
   ssh <admin_username>@<private_ip>
   ```

## Scaling

You can scale the VMSS instances by updating the `nginx_instance_count` or `apache_instance_count` variables and running:
```bash
terraform apply
```

Or scale manually via Azure Portal or CLI:
```bash
az vmss scale --resource-group <rg-name> --name <vmss-name> --new-capacity <count>
```

## Cleanup

To destroy all resources:
```bash
terraform destroy
```

## Notes

- The Load Balancer uses Standard SKU, which requires Standard Public IP
- Both Nginx and Apache are configured to serve on port 80
- Custom HTML pages are deployed to help identify which server is responding
- Network Security Group allows HTTP (80) and SSH (22) traffic

## Troubleshooting

1. **SSH Key Issues**: Ensure the path to your SSH public key is correct
2. **Quota Limits**: Check Azure subscription quotas for VM cores
3. **Port Conflicts**: Ensure port 80 is not blocked by firewall rules
4. **Health Probe Failures**: Check that Nginx/Apache are running on the VMs
