output "vpc_id" {
  value = module.vpc.vpc_id
}

output "jenkins_public_ip" {
  value = aws_instance.devops_server.public_ip
}

output "jenkins_instance_id" {
  value = aws_instance.devops_server.id
}



