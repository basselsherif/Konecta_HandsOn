
# Cloud Internship – Task 1
  
This document explains the requirements, why they are important, and shows the practical steps and results.

---

## Why This Task Matters

In real-world environments, teams often have existing AWS resources that were created manually or by other automation tools.  
Terraform helps us **manage infrastructure as code (IaC)**, but for Terraform to manage existing resources, we need to **import them** into its state.

### Key Benefits of Using Terraform:
- **Single Source of Truth**: Infrastructure is version-controlled and documented in code.  
- **Consistency**: Reduces configuration drift between environments.  
- **Collaboration**: Teams can easily share and review infrastructure changes.  
- **Automation**: Simplifies deploying, updating, and destroying resources.  
- **Auditability**: Changes are tracked and approved before being applied.

---

## Task Requirements

1. Install and configure AWS CLI and Terraform.  
2. Discover and list all resources in my AWS account.  
3. Identify which resources were created manually.  
4. Import those resources into Terraform state.  
5. Write Terraform code to represent those resources.  
6. Verify with `terraform plan` that there are no changes required.

---

## Installation and Preparation Steps

installation and preparation steps:




## 1. AWS Login
- Used the credentials provided in my email to log in at:  
  👉 [AWS Console](https://console.aws.amazon.com)

---

## 2. Configure AWS CLI
1. Install the [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html).
2. Run the following command in your terminal (PowerShell on Windows, or Terminal on Mac/Linux):

   ```bash
   aws configure
   ```

   Enter the following values (from your email credentials):
   - **AWS Access Key ID**
   - **AWS Secret Access Key**
   - **Default region:** `eu-west-1`  
   - **Output format:** `json`

3. Test your configuration with:
   ```bash
   aws sts get-caller-identity
   ```
![AWS STS Get Caller Identity](./screenshots/aws_sts_get_caller_identity.png)

---

## 3. Install Terraform
1. Download and install Terraform from the [official installation page](https://developer.hashicorp.com/terraform/install).
2. Verify installation:
   ```bash
   terraform -version
   ```

---

## 4. Install Visual Studio Code
- Download and install [VS Code](https://code.visualstudio.com/).
- Install the following extensions:
  - **HashiCorp Terraform**
  - **AWS Toolkit**
  - **GitHub Pull Requests and Issues**

---

## 5. Initialize Terraform Project
1. Create a working folder (example: `C:\Terraform` or `~/terraform`).
2. Inside the folder, create a file called `main.tf` with the following content:

   ```hcl
   terraform {
     required_providers {
       aws = {
         source  = "hashicorp/aws"
         version = "~> 6.0"
       }
     }
   }


   ```
create also file called `provider` with the following content:

```hcl
   provider "aws" {
     region = "eu-west-1"
   }
```

3. Open the folder in VS Code.
4. Run the following commands in your terminal:

   ```bash
   terraform init
   ```



2. After importing, run:
   ```bash
   terraform plan
   ```

3. The expected output should show:
   ```
   No changes. Infrastructure is up-to-date.
   ```

---



### 🎯 Objective
By completing this task, you will:
- Access AWS securely with your credentials.
- Set up Terraform on your workstation.
- Import the AWS Account into Terraform state.
- Confirm Terraform plan shows no pending changes.

---


## Project Folder Structure

```
main root
├── main.tf
├── provider.tf
├── variables.tf
├── terraform.auto.tfvars
├── .gitignore
└── modules
    ├── vpc
    │   ├── outputs.tf
    │   ├── variables.tf
    │   └── vpc.tf       (include subnets- routetables-associations-igw-ngw-tgw-eip-sg)
    ├── s3
    │   ├── outputs.tf
    │   ├── variables.tf
    │   └── s3.tf
    ├── iam
    │   ├── outputs.tf
    │   ├── variables.tf
    │   └── iam.tf
    └── secretmanager
        ├── outputs.tf
        ├── variables.tf
        └── secretmanager.tf
```

---

## Workflow Recap

1. Run `terraform init` whenever a new module is added.  
2. Import resources with `terraform import`.  
3. Validate state with `terraform plan`.  
4. Expected output:  
   ```
   No changes. Infrastructure is up-to-date.
   ```

---
## Difference Between Manually Created and Automatically Created Resources

* **Manually Created Resources**

  * Created directly by users (via AWS Console, CLI, or SDKs).
  * Typically tagged with `Platform=Terraform` or other project-specific tags.
  * **Examples:**

    * **VPC**: `10.133.72.0/26-VPC-Naturgi-Fidelizacion`
    * **S3 Bucket**: `grabaciones-naturgy-fidelizacion`
    * **Subnets, Route Tables, NAT Gateways, Elastic IPs** tagged with `Platform=Terraform`
  * ✅ These should be imported into Terraform so they are managed in code.

* **Automatically Created Resources**

  * Created by AWS services or features on your behalf.
  * Often managed by **Control Tower, CloudFormation, Quick Setup, or Service-Linked Roles**.
  * **Examples:**

    * **IAM Service-Linked Roles**: `AWSServiceRoleForConfig`, `AWSServiceRoleForSSO`
    * **Control Tower Resources**: `aws-controltower-AdministratorExecutionRole`
    * **CloudFormation Stack Resources**: `StackSet-StackSetPasswordPolicy-*` or backup vault stack sets
    * **QuickSetup Resources**: `AWS-QuickSetup-PatchPolicy-*`
  * ❌ These usually should **not** be imported into Terraform because they are owned and updated by AWS services.

👉 **In Conclusion**:

* If a resource exists **because it was created for my project**, import it.
* If a resource exists **because AWS or CloudFormation created it automatically**, do **not** import it.

---


## Listing Resources in the AWS Account

* To list all resources in the account:

  ```bash
  aws resourcegroupstaggingapi get-resources --output text
  ```

* To list only resources that are **tagged with `Platform=Terraform`**:

  ```bash
  aws resourcegroupstaggingapi get-resources --tag-filters Key=Platform,Values=Terraform --output text
  ```

⚠️ **Important**:

* IAM and Billing/Budgets resources **do not appear** in the above commands.
* This is because they **do not support the Resource Groups Tagging API**.
* The `get-resources` command only works for resources that can have **tags**.

---

## Listing IAM Resources Separately

To list IAM resources, we must use dedicated IAM commands:

```bash
aws iam list-users
aws iam list-groups
aws iam list-roles
aws iam list-policies
```

---

## Importing IAM Resources into Terraform

When importing IAM resources, we use either the **ARN** or the **resource name**.


```bash
terraform import module.iam.aws_iam_user.this naturgy_kcrm_backup.prog

terraform import module.iam.aws_iam_group.developers Developers
terraform import module.iam.aws_iam_group.managed_mfa ManagedMFA
terraform import module.iam.aws_iam_group.required_mfa RequiredMFA
```

---

### S3
```bash
terraform import module.s3.aws_s3_bucket.this grabaciones-naturgy-fidelizacion
```

### VPC
```bash
terraform import module.vpc.aws_vpc.this vpc-0ee28a8bbc3f11365
```

### IGW
```bash
terraform import module.vpc.aws_internet_gateway.this igw-03107cb07c2e7de55 
```

### VPC – Subnets
```bash
terraform import module.vpc.aws_subnet.public1 subnet-09caddef3ffea6991
terraform import module.vpc.aws_subnet.public2 subnet-0c7fd0a1358887573
terraform import module.vpc.aws_subnet.private1 subnet-0344934e0b981a74e
terraform import module.vpc.aws_subnet.private2 subnet-0ec0e119171c36553
```

### VPC – Route Tables
```bash
terraform import module.vpc.aws_route_table.public1 rtb-09de62cc2802286bd
terraform import module.vpc.aws_route_table.public2 rtb-037521cd97ffec946
terraform import module.vpc.aws_route_table.private1 rtb-0a50d347d1c53a2e5
terraform import module.vpc.aws_route_table.private2 rtb-048751ceca6c621ee
```

### VPC – Route Table Associations
```bash
terraform import module.vpc.aws_route_table_association.public1_assoc subnet-09caddef3ffea6991/rtb-09de62cc2802286bd
terraform import module.vpc.aws_route_table_association.public2_assoc subnet-0c7fd0a1358887573/rtb-037521cd97ffec946
terraform import module.vpc.aws_route_table_association.private1_assoc subnet-0344934e0b981a74e/rtb-0a50d347d1c53a2e5
terraform import module.vpc.aws_route_table_association.private2_assoc subnet-0ec0e119171c36553/rtb-048751ceca6c621ee
```

### Elastic IPs
```bash
terraform import module.vpc.aws_eip.nat1 eipalloc-0a140028a5f3ffdb0
terraform import module.vpc.aws_eip.nat2 eipalloc-0f96539bab986a8d6
```

### NAT Gateways
```bash
terraform import module.vpc.aws_nat_gateway.nat1 nat-04ff4a5805c0b193a
terraform import module.vpc.aws_nat_gateway.nat2 nat-0fe8e866ed4873e4c
```
*Note*: Don’t forget to update the Private Route Tables with a default route (0.0.0.0/0) pointing to the correct NAT Gateway.

### Transit Gateway
```bash
terraform import module.vpc.aws_ec2_transit_gateway.this tgw-0f6739e2525074a0a
```
*Note*: Must set `auto_accept_shared_attachments = "enable"` to match infra as it is disabled by default if not added.

*Note*: Don’t forget to update the Private Route Tables with a route to the Transit Gateway.

### Security Groups
```bash
terraform import module.vpc.aws_security_group.default_sg sg-00eaff0e6469c1caa
```

### Network ACL
```bash
terraform import module.vpc.aws_default_network_acl.default_acl acl-0a94edfd6094c6357
```


### Secrets Manager
```bash
terraform import module.secretmanager.aws_secretsmanager_secret.this arn:aws:secretsmanager:eu-west-1:945352216785:secret:naturgy_kcrm_backup.prog-YI8W2P
```

## Notes on Terraform Resource Schema and `ignore_changes`

* Each resource in a Terraform provider has a **schema** with attributes that can be:

  1. **Required** → must be explicitly defined in my configuration.
  2. **Optional** → can be set by the user, but if not, Terraform may use a default value.
  3. **Computed** → values that are determined and returned by AWS (you don’t define them).

* In this case, the attributes `recovery_window_in_days` and `force_overwrite_replica_secret` are defined in the schema as **optional + computed**.

  * That means even if I don’t configure them, Terraform will still detect them and may try to set its own default.

* As a result, Terraform could show a change plan for attributes that **do not actually exist in my infrastructure** (because AWS is managing them internally).

* To avoid this, I used the `lifecycle` block with **`ignore_changes`**:

  ```hcl
  resource "aws_secretsmanager_secret" "example" {
    name = "my-secret"

    lifecycle {
      ignore_changes = [
        recovery_window_in_days,
        force_overwrite_replica_secret
      ]
    }
  }
  ```

* This tells Terraform to **ignore drift** on these attributes since they are not part of the intended configuration.

---


## Final result
![Final Result](./screenshots/final_result.png)

---
## Conclusion

This task helped me learn how to:  
- List AWS resources using AWS CLI.  
- Distinguish between manually-created and automatically-created resources.  
- Import existing resources into Terraform.  
- Organize Terraform code into reusable modules.  
- Confirm consistency with `terraform plan`.  
