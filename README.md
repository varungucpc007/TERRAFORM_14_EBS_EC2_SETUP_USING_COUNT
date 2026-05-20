# TERRAFORM_14_EBS_EC2_SETUP_USING_COUNT

## Project Overview

This Terraform project creates multiple EC2 instances and EBS volumes using the `count` meta-argument. It also attaches each EBS volume to its matching EC2 instance.

## What This Project Creates

- Multiple EC2 instances
- Multiple EBS volumes
- EBS volume attachments
- Count-based resource mapping
- Output values for instance and volume details

## Technologies Used

| Technology | Purpose |
| --- | --- |
| Terraform | Infrastructure as Code |
| AWS EC2 | Virtual servers |
| AWS EBS | Block storage |
| `count` | Multiple resource creation |

## Recommended Files

```text
TERRAFORM_14_EBS_EC2_SETUP_USING_COUNT/
├── provider.tf
├── ec2.tf
├── ebs.tf
├── variables.tf
├── outputs.tf
└── README.md
```

## Count Mapping Concept

EC2 and EBS resources can be connected using the same `count.index`.

Example:

```hcl
instance_id = aws_instance.server[count.index].id
volume_id   = aws_ebs_volume.data[count.index].id
```

## Prerequisites

- AWS account
- Terraform installed
- AWS CLI configured
- Valid AMI ID
- Matching Availability Zone configuration

## Terraform Commands

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Type `yes` when prompted.

## Verify Resources

Check in AWS Console:

- EC2 Instances
- EBS Volumes
- Volume Attachments

Or use:

```bash
aws ec2 describe-instances
aws ec2 describe-volumes
```

## Destroy Resources

```bash
terraform destroy
```

## Important Notes

- EC2 and EBS must be in the same Availability Zone.
- EBS volumes may continue charging if left unattached.
- Be careful when reducing count values.
- Always review `terraform plan` before applying.
