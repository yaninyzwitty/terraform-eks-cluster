resource "aws_eip" "nat" {
  for_each = aws_subnet.public
  domain   = "vpc"

  tags = {
    Name = "${local.env}-nat-eip-${each.key}"
  }
}



resource "aws_nat_gateway" "nat" {
  for_each      = aws_subnet.public
  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = each.value.id

  tags = {
    Name = "${local.env}-nat-gateway-${each.key}"
  }

  depends_on = [aws_internet_gateway.igw]
}
