resource "aws_security_group" "alb" {
    name                = "tg-alb"
    description         = "ALB: HTTPS from internet"
    vpc_id              = aws_vpc.main.id
}

resource "aws_security_group" "node" {
    name                = "tg-node"
    description         = "EKS nodes: app traffic from ALB only"
    vpc_id              = aws_vpc.main.id
}

resource "aws_security_group" "db" {
    name                = "tg-db"
    description         = "RDS: PostgreSQL from nodes only"
    vpc_id              = aws_vpc.main.id
}

resource "aws_default_security_group" "default" {
    vpc_id = aws_vpc.main.id
}