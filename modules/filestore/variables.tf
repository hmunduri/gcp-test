variable "project_id" {
  description = "The GCP project ID where the Filestore instance and connection policy will be created."
  type        = string
}

variable "region" {
  description = "Region for the service connection policy (e.g., us-central1)."
  type        = string
}

variable "filestore_name" {
  description = "Explicit name for the Filestore instance. When null, a name is generated as nfs-<policy_prj_name>-<environment>-<zone>-<NNN>."
  type        = string
  default     = null
}

variable "tier" {
  description = "Service tier of the Filestore instance. One of: BASIC_HDD, BASIC_SSD, ZONAL, REGIONAL, ENTERPRISE."
  type        = string
  default     = "ENTERPRISE"

  validation {
    condition     = contains(["BASIC_HDD", "BASIC_SSD", "ZONAL", "REGIONAL", "ENTERPRISE"], var.tier)
    error_message = "tier must be one of BASIC_HDD, BASIC_SSD, ZONAL, REGIONAL, ENTERPRISE."
  }
}

variable "description" {
  description = "Optional description for the Filestore instance."
  type        = string
  default     = ""
}

variable "deletion_protection_enabled" {
  description = "Whether deletion protection is enabled on the Filestore instance."
  type        = bool
  default     = true
}

variable "file_share" {
  description = "Configuration of the NFS file share exposed by the Filestore instance."
  type = object({
    name        = string
    capacity_gb = number
    nfs_export_options = optional(list(object({
      ip_ranges   = list(string)
      access_mode = optional(string, "READ_WRITE")
      squash_mode = optional(string, "NO_ROOT_SQUASH")
    })), [])
  })
}

variable "network_name" {
  description = "Self link or full name of the VPC network to attach the Filestore instance to (e.g., projects/p/global/networks/n)."
  type        = string
}

variable "connect_mode" {
  description = "How the Filestore instance is connected to the network. One of: DIRECT_PEERING, PRIVATE_SERVICE_ACCESS, PRIVATE_SERVICE_CONNECT."
  type        = string
  default     = "PRIVATE_SERVICE_CONNECT"

  validation {
    condition     = contains(["DIRECT_PEERING", "PRIVATE_SERVICE_ACCESS", "PRIVATE_SERVICE_CONNECT"], var.connect_mode)
    error_message = "connect_mode must be one of DIRECT_PEERING, PRIVATE_SERVICE_ACCESS, PRIVATE_SERVICE_CONNECT."
  }
}

variable "service_connection_policy_name" {
  description = "Explicit name for the service connection policy. When null, a name is generated as policy-<policy_prj_name>-<environment>-<zone>-<NNN>."
  type        = string
  default     = null
}

variable "policy_prj_name" {
  description = "Project name component used in the generated service connection policy name. Defaults to project_id when null."
  type        = string
  default     = null
}

variable "environment" {
  description = "Environment component used in the generated service connection policy name (e.g., dev, stg, prod)."
  type        = string
  default     = "dev"
}

variable "zone" {
  description = "Zone for the Filestore instance and used as a component in the generated names (e.g., us-central1-a)."
  type        = string
}

variable "incr" {
  description = "Numeric suffix for the generated service connection policy and Filestore instance names. Rendered zero-padded to 3 digits (e.g., 1 -> 001). Defaults to 1 when null."
  type        = number
  default     = null
}

variable "psc_subnetworks" {
  description = "List of subnetwork self-links to use for PSC endpoint allocation. Required when connect_mode is PRIVATE_SERVICE_CONNECT."
  type        = list(string)
  default     = []
}

variable "psc_connection_limit" {
  description = "Maximum number of PSC connections allowed by the service connection policy."
  type        = number
  default     = 5
}
