provider "aws" {
    region = var.region_name
}

resource "aws_instance" "Ec2Instance" {
    ami = var.image
    instance_type = var.instance_type
    key_name = var.key_pair
    vpc_security_group_ids = var.sg
    user_data = <<-EOF
                #!/bin/bash
                yum install httpd -y
                systemctl start httpd
                systemctl enable httpd
                echo "<h1> this user-data is inside terraform file</h1> > /var/www/html/index.html
                EOF
    tags = {
      Name = "user-data"
    }
    }
