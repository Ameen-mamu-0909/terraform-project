resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    enable_dns_hostnames = true
    tags = merge(
        local.common_tags,
        {
            Name = local.Name
        }
    )
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main.id

    tags = merge (
    var.igw_tags,   
    local.common_tags,
    {
        name = local.Name
    }
    )
}

resource "aws_subnet" "public" {
    vpc_id = aws_vpc.main.id 
    cidr_block = var.subnet_cidr
    availability_zone = var.availability_zone
    map_public_ip_on_launch = true
    tags = merge (
    var.public_subnet_tags,   
    local.common_tags,
    {
        Name = "${local.Name}-public-${var.availability_zone}"
    }
    )
}

resource "aws_subnet" "private" {
    vpc_id = aws_vpc.main.id 
    cidr_block = var.private_subnet_cidr
    availability_zone = var.az_zone
    tags = merge (
    var.private_subnet_tags,   
    local.common_tags,
    {
        Name = "${local.Name}-private-${var.availability_zone}"
    }
    )
}

resource "aws_route_table" "public" {
    vpc_id = aws_vpc.main.id
    tags = merge (
    var.route_tags,   
    local.common_tags,
    {
        Name = "${local.Name}-public"
    }
    )
}

resource "aws_route" "public" {
    route_table_id = aws_route_table.public.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id  = aws_internet_gateway.igw.id
}

resource "aws_route_table" "private" {
    vpc_id = aws_vpc.main.id
    tags = merge (
    var.route_tags_1,   
    local.common_tags,
    {
        Name = "${local.Name}-private"
    }
    )
}

resource "aws_route" "private" {
    route_table_id = aws_route_table.private.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public" {
    subnet_id = aws_subnet.public.id
    route_table_id = aws_route_table.public.id
} 

resource "aws_route_table_association" "private" {
    subnet_id = aws_subnet.private.id
    route_table_id = aws_route_table.private.id
} 