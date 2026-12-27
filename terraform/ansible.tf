# Generate Ansible inventory file from Terraform outputs

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"
  content = templatefile("${path.module}/inventory.tpl", {
    web_server_id         = aws_instance.web_server.id
    ansible_controller_id = aws_instance.ansible_controller.id
    monitoring_server_id  = aws_instance.monitoring_server.id
    aws_region            = var.aws_region
    ssh_private_key       = "${path.module}/../ansible/ansible-key.pem"
    ecr_repository_uri    = aws_ecr_repository.final_project.repository_url
  })

  depends_on = [
    aws_instance.web_server,
    aws_instance.ansible_controller,
    aws_instance.monitoring_server,
    local_file.private_key_pem,
  ]
}