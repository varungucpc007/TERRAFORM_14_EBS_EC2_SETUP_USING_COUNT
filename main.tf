# Get default VPC
data "aws_vpc" "default" {
  default = true
}

# Get subnets from default VPC (we will use the first one)
data "aws_subnets" "default_vpc_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Latest Ubuntu 22.04 LTS AMI (x86_64)
data "aws_ami" "ubuntu_22" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Security Group: SSH allowed (for demo)
resource "aws_security_group" "ssh" {
  name_prefix = "ssh-ebs-attach-"
  description = "Allow SSH"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "ssh-ebs-attach"
  })
}

# Create 2 EC2 instances using count
resource "aws_instance" "ec2" {
  count = var.instance_count

  ami                    = data.aws_ami.ubuntu_22.id
  instance_type          = var.instance_type
  subnet_id              = tolist(data.aws_subnets.default_vpc_subnets.ids)[0]
  vpc_security_group_ids = [aws_security_group.ssh.id]

  # Only set key_name if provided
  key_name = var.key_name

  tags = merge(var.tags, {
    Name = "ec2-${count.index + 1}"
  })
}

# Create 1 EBS volume (50GB) per instance (same AZ as the instance)
resource "aws_ebs_volume" "extra" {
  count = var.instance_count

  availability_zone = aws_instance.ec2[count.index].availability_zone
  size              = var.volume_size
  type              = var.volume_type

  tags = merge(var.tags, {
    Name = "extra-ebs-${count.index + 1}"
  })
}

# Attach each EBS volume to each instance
resource "aws_volume_attachment" "attach" {
  count = var.instance_count

  device_name = var.device_name
  volume_id   = aws_ebs_volume.extra[count.index].id
  instance_id = aws_instance.ec2[count.index].id

  # Helps avoid attach race conditions on some AMIs
  depends_on = [aws_instance.ec2, aws_ebs_volume.extra]
}
