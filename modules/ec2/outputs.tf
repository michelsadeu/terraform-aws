output instance_id {
  value       = aws_instance.myec2.id
  sensitive   = true
  description = "The ID of the EC2 instance"
  depends_on  = [aws_instance.myec2]
}