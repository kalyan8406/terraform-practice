resource "aws_vpc" "c_vpc" {
    cidr_block = var.infra.vpc_cidr
    tags = {
      Name = var.infra.vpc_name
    }
  
}
resource "aws_subnet" "c_sub" {
    vpc_id = aws_vpc.c_vpc.id
    count = length(var.infra.sub_info.sub_az)
    cidr_block = var.infra.sub_info.sub_cidr [count.index]
    availability_zone = var.infra.sub_info.sub_az [count.index]
    tags = {
        name = var.infra.sub_info.sub_name [count.index]
    }
  
}
resource "aws_internet_gateway" "c_igw" {
    vpc_id = aws_vpc.c_vpc.id
    tags = {
      Name = "my-igw"
    }
  
}
resource "aws_route_table" "c_rt1" {
    vpc_id = aws_vpc.c_vpc.id
    route {
        gateway_id = aws_internet_gateway.c_igw.id
        cidr_block = "0.0.0.0/0" 
    }
    tags = {
        Name = "my-rt1"
    }
}
resource "aws_route_table_association" "c_assos" {
  count = length(var.infra.sub_info.sub_az)
  route_table_id = aws_route_table.c_rt1.id
  subnet_id = aws_subnet.c_sub[count.index].id

}