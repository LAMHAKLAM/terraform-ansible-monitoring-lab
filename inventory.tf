resource "local_file" "ansible_inventory" {
  filename = "/tmp/aws_inventory.ini"
  content  = <<-EOT
    [Matrix_01_nodes]
    ${aws_instance.web_node.public_ip} ansible_user=ubuntu ansible_ssh_common_args='-o StrictHostKeyChecking=no'
  EOT
}
