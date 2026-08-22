resource "aws_vpc" "this" {
    cidr_block = var.vpc_cidr 

tags = {
        Name = "Floci-Modular-VPC"
    }   
}

resource "aws_subnet" "public" {
    vpc_id     = aws_vpc.this.id
    cidr_block = cidrsubnet(var.vpc_cidr, 8, 0)

    tags = {
        Name = "Floci-Modular-Subnet"
    }
}

resource "aws_security_group" "web_sg" {
    name = "floci-web-sg"
    description = "Allow inbound HTTP and SSH traffic"
    vpc_id =  aws_vpc.this.id

    ingress{
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress{
        from_port =  80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
