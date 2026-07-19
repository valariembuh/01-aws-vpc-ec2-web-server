output "web_server_public_ip" {

  description = "Public IP address of the Apache web server"

  value = aws_instance.valarie_web_server.public_ip

}


output "web_server_public_dns" {

  description = "Public DNS name of the Apache web server"

  value = aws_instance.valarie_web_server.public_dns

}
