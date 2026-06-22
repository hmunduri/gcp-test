module "filestore" {
  source = "../modules/filestore"

  project_id     = var.project_id
  region         = var.region
  filestore_name = var.filestore_name
  tier           = var.tier

  network_name    = var.network_name
  connect_mode    = "PRIVATE_SERVICE_CONNECT"
  psc_subnetworks = var.psc_subnetworks

  environment  = var.environment
  zone         = var.zone
  incr         = var.incr

  file_share = {
    name        = var.file_share_name
    capacity_gb = var.file_share_capacity_gb
    nfs_export_options = [
      {
        ip_ranges   = var.allowed_client_cidrs
        access_mode = "READ_WRITE"
        squash_mode = "NO_ROOT_SQUASH"
      }
    ]
  }
}
