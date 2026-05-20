variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "ap-south-1"
}

variable "instance_count" {
  type        = number
  description = "How many EC2 instances to create"
  default     = 2
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "key_name" {
  type        = string
  description = "Existing EC2 Key Pair name (must already exist in AWS)"
  default     = null
}

variable "volume_size" {
  type        = number
  description = "Extra EBS volume size in GB (attached to each instance)"
  default     = 50
}

variable "volume_type" {
  type        = string
  description = "EBS volume type"
  default     = "gp3"
}

variable "device_name" {
  type        = string
  description = "Linux device name for the attached EBS volume"
  default     = "/dev/sdf"
}

variable "tags" {
  type        = map(string)
  description = "Common tags"
  default = {
    Project = "Terraform-EBS-Attach"
  }
}
