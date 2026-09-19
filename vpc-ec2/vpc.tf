resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    tags = merge(local.common_tags,{
        Name = "${var.project}-${var.environment}"
    })
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags = merge(local.common_tags,
  {
   Name = "${var.project}-${var.environment}" 
  })
}

resource "aws_subnet" "public" {
  count = length(var.public_subnets)
  vpc_id = aws_vpc.main.id
  cidr_block = var.public_subnets[count.index]
  availability_zone = local.az_names[count.index]
  map_public_ip_on_launch = true
  tags = merge(local.common_tags,
  {
    Name = "${var.project}-${var.environment}-public"
  })
}

resource "aws_subnet" "private" {
  count = length(var.private_subnets_cidrs)
  vpc_id = aws_vpc.main.id
  cidr_block = var.private_subnets_cidrs[count.index]
  availability_zone = local.az_names[count.index]
  map_public_ip_on_launch = true
  tags = merge(local.common_tags,
  {
    Name = "${var.project}-${var.environment}-private"
  })
}

resource "aws_subnet" "database" {
  count = length(var.database_subnets_cidrs)
  vpc_id = aws_vpc.main.id
  cidr_block = var.database_subnets_cidrs[count.index]
  availability_zone = local.az_names[count.index]
  map_public_ip_on_launch = true
  tags = merge(local.common_tags,
  {
    Name = "${var.project}-${var.environment}-database"
  })
  
}

#  3 steps for per subnet (public)
#  step: 1 route table creation
# step 2   add routes
# step 3   route_table associations

resource "aws_route_table" "public"{
    vpc_id = aws_vpc.main.id
    tags = merge(local.common_tags,{
         Name = "${var.project}-${var.environment}-public"
    })
}
resource "aws_route" "public" {
  route_table_id = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}
resource "aws_route_table_association" "public" {
  count = length(var.public_subnets)
  route_table_id = aws_route_table.public.id
  subnet_id = aws_subnet.public[count.index].id
}

# private R.T ,ROutes and Route Table Associations
resource "aws_route_table" "private"{
    vpc_id = aws_vpc.main.id
    tags = merge(local.common_tags,{
         Name = "${var.project}-${var.environment}-private"
    })
}
resource "aws_route" "private" {
  route_table_id = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}
resource "aws_route_table_association" "private" {
  count = length(var.private_subnets_cidrs)
  route_table_id = aws_route_table.private.id
  subnet_id = aws_subnet.private[count.index].id
}


# Database R.T ,ROutes and Route Table Associations
resource "aws_route_table" "database"{
    vpc_id = aws_vpc.main.id
    tags = merge(local.common_tags,{
         Name = "${var.project}-${var.environment}-database"
    })
}
resource "aws_route" "database" {
  route_table_id = aws_route_table.database.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}
resource "aws_route_table_association" "database" {
  count = length(var.database_subnets_cidrs)
  route_table_id = aws_route_table.database.id
  subnet_id = aws_subnet.database[count.index].id
}

# Security Group and security group rules
resource "aws_security_gro" "name" {
  
}