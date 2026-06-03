output "alb_sg_id" {
  value = aws_security_group.harshitha_alb_sg.id
}

output "app_sg_id" {
  value = aws_security_group.harshitha_app_sg.id
}

output "db_sg_id" {
  value = aws_security_group.harshitha_db_sg.id
}