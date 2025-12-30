output "security_group" {
  value       = aws_security_group.allow_http_https.name
  description = "The name of the security group allowing HTTP and HTTPS traffic"
  depends_on  = [aws_security_group.allow_http_https]
}