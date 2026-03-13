resource "proxmox_virtual_environment_vm" "ubuntu_vm" {
  name      = var.vm-name
  node_name = var.node-name
  vm_id     = var.vm-id

  cpu {
    cores = var.cpu
  }

  memory {
    dedicated = var.memory
  }

  network_device {
    bridge = var.network
  }

  disk {
    datastore_id = var.datastore-id
    file_id      = var.local-file
    interface    = var.interface
    size         = var.disk-size
  }

  initialization {

    ip_config {
      ipv4 {
        address = var.ip
        gateway = var.gateway
      }
    }


    user_account {
      keys     = [var.ssh-key]
      password = var.password
      username = var.username
    }
  }

}
