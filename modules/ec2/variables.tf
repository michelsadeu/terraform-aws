variable instance_type {
  type        = string
  default     = "t3.micro"
  description = "The EC2 instance type"
}

variable aws_common_tags {
  type        = map(string)
  default     = {
    Name = "michel-ec2"
  }
  description = "Common tags for AWS resources"
}

variable "availability_zone" {
  description = "The availability zone for the EC2 instance"
  type        = string
}

variable security_group {
  type        = string
  description = "The security group ID"
}

variable "private_key" {
  description = "Private key contents for SSH connection (passed from root module via file())"
  type        = string
  sensitive   = true
}

variable key_name {
  type        = string
  default     = "michel_keypair"
  description = "The name of the key pair to use for the EC2 instance"
}