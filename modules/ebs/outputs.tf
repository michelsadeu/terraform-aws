output volume_id {
  value       = aws_ebs_volume.ebs.id
  sensitive   = true
  description = "The ID of the EBS volume"
  depends_on  = [aws_ebs_volume.ebs]
}
