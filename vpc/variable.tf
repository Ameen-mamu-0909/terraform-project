variable "vpc_cidr" {
    type =string
    default = "10.0.0.0/16"
}

variable "project_name" {
    type = string
    default = "Terraform"
}

variable "environment" {
    type = string
    default = "dev"
}

variable "igw_tags" {
    type = map(string)
    default = {
        Name = "internet-gateway"
    }
}

variable "subnet_cidr" {
    type = string
    default = "10.0.1.0/24"
}

variable "availability_zone" {
    type = string
    default = "us-east-1a"
}


variable "public_subnet_tags" {
    type = map (string)
    default = {}
}


variable "private_subnet_cidr" {
    type = string
    default = "10.0.2.0/24"
}

variable "az_zone" {
    type = string
    default = "us-east-1b"
}

variable "private_subnet_tags" {
    type = map (string)
    default = {}
}

variable "route_tags" {
    type = map(string)
    default = {
        Name = "public"
    } 
}

variable "route_tags_1" {
    type = map(string)
    default = {
        Name = "private"
    } 
}


variable "ami_id" {
    type = string
    default = "ami-00e801948462f718a"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "subnet_id" {
    type = string
    default = "subnet-015a5a5b4c7f6f698"
}

 