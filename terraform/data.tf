data "local_file" "ssh_key" {
  filename = pathexpand("~/.ssh/")
}
