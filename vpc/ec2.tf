resource "aws_instance" "terraform" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id  = aws_subnet.public.id
    associate_public_ip_address = true
    vpc_security_group_ids = [aws_security_group.allow_ssh.id]

    tags = {
        Name = "Terraform-project"
    }
}