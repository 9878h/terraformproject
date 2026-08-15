resource "null_resource" "linux_provisioner" {

  for_each = toset(var.linux_vm_names)

  connection {
    type        = "ssh"
    host        = azurerm_public_ip.linux_pip[each.key].ip_address
    user        = var.admin_username
    private_key = file("~/.ssh/id_rsa")
  }

  provisioner "remote-exec" {
    inline = [
      "sudo yum update -y",
      "hostname",
      "sudo yum install -y httpd",
      "sudo systemctl enable httpd",
      "sudo systemctl start httpd"
    ]
  }
}