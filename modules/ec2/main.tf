data "aws_ami" "latest" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-ebs"]
  }
}

resource "aws_key_pair" "this" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

resource "aws_instance" "proxy" {
  count                       = 2
  ami                         = data.aws_ami.latest.id
  instance_type                = var.instance_type
  subnet_id                    = var.public_subnets[count.index]
  vpc_security_group_ids       = [var.proxy_sg_id]
  associate_public_ip_address  = true
  key_name                     = aws_key_pair.this.key_name
  tags = merge(var.tags, {
    Name = "${var.project_name}-proxy-${count.index + 1}"
  })

  provisioner "remote-exec" {
    inline = [
      "sudo yum update -y",
      "sudo amazon-linux-extras install nginx1 -y",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/id_rsa")
    host        = self.public_ip
  }
}

resource "aws_instance" "backend" {
  count                 = 2
  ami                   = data.aws_ami.latest.id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnets[count.index]
  vpc_security_group_ids = [var.backend_sg_id]
  key_name               = aws_key_pair.this.key_name
  tags = merge(var.tags, {
    Name = "${var.project_name}-backend-${count.index + 1}"
  })

  provisioner "file" {
    source      = "${path.module}/../provisioners/backend_app/"
    destination = "/home/ec2-user/app/"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo yum update -y",
      "sudo yum install -y python3",
      "cd /home/ec2-user/app",
      "pip3 install -r requirements.txt",
      "nohup python3 app.py &"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/id_rsa")
    host        = self.private_ip
  }
}

resource "aws_lb_target_group_attachment" "proxy_attach" {
  count            = length(aws_instance.proxy)
  target_group_arn = var.public_alb_tg_arn
  target_id        = aws_instance.proxy[count.index].id
  port             = 80
}

resource "aws_lb_target_group_attachment" "backend_attach" {
  count            = length(aws_instance.backend)
  target_group_arn = var.alb_target_arn
  target_id        = aws_instance.backend[count.index].id
  port             = 80
}

resource "null_resource" "write_ips" {
  provisioner "local-exec" {
    command = <<EOT
echo "public-ip1 ${aws_instance.proxy[0].public_ip}" > all-ips.txt
echo "public-ip2 ${aws_instance.proxy[1].public_ip}" >> all-ips.txt
echo "private-ip1 ${aws_instance.backend[0].private_ip}" >> all-ips.txt
echo "private-ip2 ${aws_instance.backend[1].private_ip}" >> all-ips.txt
EOT
  }
}

