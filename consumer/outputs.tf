output "filestore_instance_id" {
  description = "Fully qualified ID of the Filestore instance."
  value       = module.filestore.instance_id
}

output "filestore_ip_addresses" {
  description = "IPs assigned to the Filestore instance."
  value       = module.filestore.ip_addresses
}

output "filestore_share_name" {
  description = "NFS share name to mount."
  value       = module.filestore.file_share_name
}

output "service_connection_policy" {
  description = "Service connection policy backing the PSC connection."
  value       = module.filestore.service_connection_policy_name
}
