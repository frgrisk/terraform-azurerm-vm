variable "tag_environment" {
  description = "The name of the environment to use in resource tagging"
  type        = string
}

variable "tag_name" {
  description = "The name tag of the instance"
  type        = string
  default     = ""
}

variable "additional_tags" {
  description = "Additional tags to apply to the instance"
  type        = map(string)
  default     = {}
}

variable "subnet_id" {
  description = "The subnet to use for the instance"
  type        = string
}

variable "size" {
  description = "The size of the instance to use"
  type        = string
}

variable "source_image_id" {
  description = "The Image ID to use for the VM"
  type        = string
  default     = null
}

variable "hostname" {
  description = "The hostname of the instance"
  type        = string
}

variable "user_data" {
  description = "The user data to provide when launching the instance"
  type        = string
  default     = ""
}

variable "raid_array_size" {
  description = "Size in GB of RAID array"
  type        = number
  default     = 0
}

variable "raid_storage_account_type" {
  description = "The storage type of the RAID array disks"
  type        = string
  default     = "Premium_LRS"
}

variable "raid_caching" {
  description = "The caching of the RAID array disks"
  type        = string
  default     = "ReadWrite"
}

variable "root_volume_size" {
  description = "Size in GB of the OS disk"
  type        = number
  default     = 30
}

variable "additional_volumes" {
  description = "Additional volumes to create and attach to the instance, keyed by a short name used in the disk name. lun must be unique and below 10 when a RAID array is used (it takes LUNs 10-19). PremiumV2_LRS needs caching None"
  type = map(object({
    lun                  = number
    size                 = number
    mount_point          = string
    storage_account_type = optional(string, "Premium_LRS")
    caching              = optional(string, "ReadWrite")
    disk_iops_read_write = optional(number)
    disk_mbps_read_write = optional(number)
  }))
  default = {}

  validation {
    condition = alltrue([
      for v in values(var.additional_volumes) :
      contains(["PremiumV2_LRS", "UltraSSD_LRS"], v.storage_account_type) ||
      (v.disk_iops_read_write == null && v.disk_mbps_read_write == null)
    ])
    error_message = "disk_iops_read_write and disk_mbps_read_write can only be set when storage_account_type is PremiumV2_LRS or UltraSSD_LRS."
  }
}

variable "zone" {
  description = "The availability zone to pin the instance and its disks to; null leaves it non-zonal. Changing it replaces the instance"
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "The name of the resource group to use"
  type        = string
}

variable "location" {
  description = "The location to use for the instance"
  type        = string
}

variable "ssh_public_key" {
  description = "The SSH public key to use for the instance"
  type        = string
}

variable "priority" {
  description = "The priority of the instance"
  type        = string
  default     = "Regular"
}

variable "source_image_reference" {
  description = "The source image reference to use for the instance"
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = null
}

variable "public_ip_address_id" {
  description = "The ID of the public IP address to use for the instance"
  type        = string
  default     = null
}

variable "admin_username" {
  description = "The admin username to use for the instance"
  type        = string
  default     = "adminuser"
}

variable "identity" {
  description = "Specifies the identity block for the instance."
  type = object({
    type         = string
    identity_ids = optional(list(string))
  })
  default = null
}

variable "boot_diagnostics_enabled" {
  description = "Enable boot diagnostics with a managed storage account, which Serial Console needs"
  type        = bool
  default     = false
}
