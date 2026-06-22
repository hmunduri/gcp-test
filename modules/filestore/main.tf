locals {
  use_psc = var.connect_mode == "PRIVATE_SERVICE_CONNECT"

  incr = var.incr != null ? var.incr : 1

  policy_name = var.service_connection_policy_name != null ? var.service_connection_policy_name : "policy-${coalesce(var.policy_prj_name, var.project_id)}-${var.environment}-${var.zone}-${format("%03d", local.incr)}"

  filestore_name = var.filestore_name != null ? var.filestore_name : "nfs-${coalesce(var.policy_prj_name, var.project_id)}-${var.environment}-${var.zone}-${format("%03d", local.incr)}"
}

resource "google_network_connectivity_service_connection_policy" "filestore" {
  count = local.use_psc ? 1 : 0

  project  = var.project_id
  name     = local.policy_name
  location = var.region
  service_class = "gcp-filestore"
  network       = var.network_name
  description   = "Service connection policy for Filestore instance ${local.filestore_name}"

  psc_config {
    subnetworks = var.psc_subnetworks
    limit       = var.psc_connection_limit
  }

  lifecycle {
    precondition {
      condition     = length(var.psc_subnetworks) > 0
      error_message = "psc_subnetworks must contain at least one subnetwork when connect_mode is PRIVATE_SERVICE_CONNECT."
    }
  }
}

resource "google_filestore_instance" "this" {
  project     = var.project_id
  name        = local.filestore_name
  location    = var.zone
  tier        = var.tier
  description = var.description

  deletion_protection_enabled = var.deletion_protection_enabled

  file_shares {
    name        = var.file_share.name
    capacity_gb = var.file_share.capacity_gb

    dynamic "nfs_export_options" {
      for_each = var.file_share.nfs_export_options
      content {
        ip_ranges   = nfs_export_options.value.ip_ranges
        access_mode = nfs_export_options.value.access_mode
        squash_mode = nfs_export_options.value.squash_mode
      }
    }
  }

  networks {
    network      = var.network_name
    modes        = ["MODE_IPV4"]
    connect_mode = var.connect_mode
  }

  depends_on = [google_network_connectivity_service_connection_policy.filestore]
}
