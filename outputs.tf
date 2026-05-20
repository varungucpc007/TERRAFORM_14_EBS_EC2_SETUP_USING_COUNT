output "instance_ids" {
  value = [for i in aws_instance.ec2 : i.id]
}

output "instance_public_ips" {
  value = [for i in aws_instance.ec2 : i.public_ip]
}

output "extra_volume_ids" {
  value = [for v in aws_ebs_volume.extra : v.id]
}

output "attached_device_name" {
  value = var.device_name
}
