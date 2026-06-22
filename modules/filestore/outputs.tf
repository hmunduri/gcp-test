output "instance_id" {
  description = "The fully qualified resource ID of the Filestore instance."
  value       = google_filestore_instance.this.id
}

output "instance_name" {
  description = "Name of the Filestore instance."
  value       = google_filestore_instance.this.name
}

output "instance_location" {
  description = "Location of the Filestore instance."
  value       = google_filestore_instance.this.location
}

output "ip_addresses" {
  description = "IP addresses assigned to the Filestore instance."
  value       = google_filestore_instance.this.networks[*].ip_addresses
}

output "file_share_name" {
  description = "Name of the NFS file share exported by the instance."
  value       = google_filestore_instance.this.file_shares[0].name
}

output "service_connection_policy_id" {
  description = "ID of the service connection policy, or null when not using PRIVATE_SERVICE_CONNECT."
  value       = local.use_psc ? google_network_connectivity_service_connection_policy.filestore[0].id : null
}

output "service_connection_policy_name" {
  description = "Name of the service connection policy, or null when not using PRIVATE_SERVICE_CONNECT."
  value       = local.use_psc ? google_network_connectivity_service_connection_policy.filestore[0].name : null
}
