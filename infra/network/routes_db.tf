resource "aws_route_table" "db" {
  vpc_id = aws_vpc.main.id
  tags   = { Name = "tg-db-rt" }
}

resource "aws_route_table_association" "db" {
  count          = 2
  subnet_id      = aws_subnet.db[count.index].id
  route_table_id = aws_route_table.db.id
}