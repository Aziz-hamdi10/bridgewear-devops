output "vpc_id" {
  value = aws_vpc.this.id
}
output "public_subnet_id" {
  value      = aws_subnet.public.id
  depends_on = [aws_route_table_association.public]
}
output "private_subnet_id" {
  value = aws_subnet.private.id
}
