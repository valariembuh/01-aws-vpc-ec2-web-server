resource "aws_route_table" "public_route_table" {

  vpc_id = aws_vpc.valarie_vpc.id

  route {

    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.valarie_igw.id

  }

  tags = {
    Name = "valarie-public-RT"
  }

}
