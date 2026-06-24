locals {
  ami_id = "ami-02b8269d5e85954ef"
}

resource "tls_private_key" "new_pem" {
    algorithm = "RSA"
    rsa_bits  = 4096
}

resource "aws_key_pair" "ec2_keypair" {
    key_name = "terra_pem"
    public_key = tls_private_key.new_pem.public_key_openssh
}

resource "local_file" "pem_file" {
    content = tls_private_key.new_pem.private_key_pem
    filename = var.pem_file_name
    file_permission = "0400"
}

resource "aws_instance" "my_ec2" {
    ami = local.ami_id
    instance_type = var.instance_type
    key_name = aws_key_pair.ec2_keypair.key_name
    tags = {
       Name = "terra_ec2"
    } 
}

resource "aws_instance" "my_ec2_1" {
    ami = local.ami_id
    instance_type = var.instance_type
    key_name = aws_key_pair.ec2_keypair.key_name
    tags = {
       Name = "terra_ec2"
    } 
}

resource "local_file" "ansible_inventory" {
    content = aws_instance.my_ec2.public_ip
    filename = "ip_list.txt"
    file_permission = "0700"
}


