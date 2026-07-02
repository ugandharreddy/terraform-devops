# Route tables typically don't need to pass outputs downstream, 
# but you can expose their IDs if you plan to add custom routes later.
output "public_route_table_id" {
  value = aws_route_table.public.id
}
output "private_route_table_id" {
  value = aws_route_table.private.id
}