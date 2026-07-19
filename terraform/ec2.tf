resource "aws_instance" "valarie_web_server" {

  ami = data.aws_ami.amazon_linux.id

  instance_type = "t2.micro"

  subnet_id = aws_subnet.public_subnet_1.id

  vpc_security_group_ids = [
    aws_security_group.valarie_web_sg.id
  ]

  associate_public_ip_address = true


  user_data = <<-EOF
              #!/bin/bash

              dnf update -y

              dnf install httpd -y

              systemctl start httpd

              systemctl enable httpd

              echo "<h1>Valarie AWS Terraform Web Server</h1>" > /var/www/html/index.html

              EOF


  tags = {
    Name = "Valarie-Terraform-WebServer"
  }

}
