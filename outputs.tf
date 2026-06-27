output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host — use this to SSH in"
  value       = aws_instance.bastion.public_ip
}

output "private_instance_ip" {
  description = "Private IP of the private instance"
  value       = aws_instance.private.private_ip
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.main.id
}

output "ssh_bastion_command" {
  description = "Ready-to-run SSH command to connect to bastion"
  value       = "ssh -i ~/.ssh/tf-cloud-project-key ec2-user@${aws_instance.bastion.public_ip}"
}

output "ssh_private_command" {
  description = "Command to SSH into private instance from bastion"
  value       = "ssh ec2-user@${aws_instance.private.private_ip}"
}