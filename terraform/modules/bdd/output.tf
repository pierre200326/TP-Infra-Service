output "vm_name" {
  value = proxmox_virtual_environment_vm.ubuntu_vm.name
}

output "vm_ip" {
  value = proxmox_virtual_environment_vm.ubuntu_vm.initialization[0].ip_config[0].ipv4[0].address
}

output "vm_ram" {
  value = proxmox_virtual_environment_vm.ubuntu_vm.memory[0].dedicated
}

output "vm_vcpu" {
  value = proxmox_virtual_environment_vm.ubuntu_vm.cpu[0].cores
}

output "vm_disk" {
  value = proxmox_virtual_environment_vm.ubuntu_vm.disk[0].size
}

