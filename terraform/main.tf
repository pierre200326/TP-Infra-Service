module "app" {
  source = "./modules/app"

  vm-name      = var.vm-name-app
  node-name    = var.node-name
  cpu          = var.cpu
  memory       = var.memory-app
  network      = var.network
  datastore-id = var.datastore-id
  local-file   = var.local-file
  disk-size    = var.disk-size
  interface    = var.interface
  gateway      = var.gateway
  username     = var.username
  password     = var.password
  ip           = var.ip-app
  vm-id        = var.vm-id-app
  ssh-key      = trimspace(data.local_file.ssh_key.content)
}

module "bdd" {
  source = "./modules/bdd"

  vm-name      = var.vm-name-bdd
  node-name    = var.node-name
  cpu          = var.cpu
  memory       = var.memory-bdd
  network      = var.network
  datastore-id = var.datastore-id
  local-file   = var.local-file
  disk-size    = var.disk-size
  interface    = var.interface
  gateway      = var.gateway
  username     = var.username
  password     = var.password
  ip           = var.ip-bdd
  vm-id        = var.vm-id-bdd
  ssh-key      = trimspace(data.local_file.ssh_key.content)

  depends_on = [module.app]
}
