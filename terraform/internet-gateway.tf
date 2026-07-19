resource "aws_internet_gateway" "valarie_igw" {

  vpc_id = aws_vpc.valarie_vpc.id

  tags = {
    Name = "valarie-IGW"
  }

}
