data "local_file" "ssh_key" {
  filename = pathexpand("~/.ssh/id_ed25519.pub")
}
