variable "project_id" {
  description = "GCP project ID to deploy the Filestore instance into."
  type        = string
}

variable "region" {
  description = "Region for the service connection policy and provider default."
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "Zone for zonal Filestore tiers. Ignored for ENTERPRISE/REGIONAL tiers."
  type        = string
  default     = "us-central1-a"
}

variable "environment" {
  description = "Environment component used in the generated service connection policy name (e.g., dev, stg, prod)."
  type        = string
  default     = "dev"
}

variable "incr" {
  description = "Numeric suffix for the generated service connection policy and Filestore instance names (rendered as 3 digits, e.g., 1 -> 001). Defaults to 1 when null."
  type        = number
  default     = null
}

variable "filestore_name" {
  description = "Name to give the Filestore instance."
  type        = string
  default     = "app-filestore"
}

variable "tier" {
  description = "Filestore service tier."
  type        = string
  default     = "ENTERPRISE"
}

variable "network_name" {
  description = "Full self link of the VPC network (e.g., projects/<host-project>/global/networks/<vpc>)."
  type        = string
}

variable "psc_subnetworks" {
  description = "Subnetwork self links used for PSC endpoint allocation."
  type        = list(string)
}

variable "file_share_name" {
  description = "Name of the NFS share."
  type        = string
  default     = "share1"
}

variable "file_share_capacity_gb" {
  description = "Capacity of the NFS share in GB. Minimum 1024 for ENTERPRISE."
  type        = number
  default     = 1024
}

variable "allowed_client_cidrs" {
  description = "CIDR ranges allowed to mount the NFS share."
  type        = list(string)
  default     = ["10.0.0.0/8"]
}
