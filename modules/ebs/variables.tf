variable ebs_size {
  type        = number
  default     = 10
  description = "The EBS volume size"
}

variable ebs_common_tags {
  type        = map(string)
  default     = {
    Name = "michel_ebs_volume"
  }
  description = "Common tags for ebs resources"
}

variable "availability_zone" {
  description = "The availability zone for the EBS volume"
  type        = string
}