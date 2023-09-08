variable "cpu_architecture" {
  description = "The CPU type (x86 or arm) for the virtual machine."
  type        = string
  validation {
    condition     = can(regex("^(arm|x86)$", var.cpu_architecture))
    error_message = "The CPU type (x86 or arm) must be provided."
  }
}

variable "cpus" {
  description = "The number of CPUs for the virtual machine."
  type        = number
  validation {
    condition     = var.cpus > 0
    error_message = "The number of CPUs must be provided."
  }
}

variable "disk_app_partition_opt_size_gib" {
  description = "The size in GiB for the app disk's /opt partition."
  type        = number
  validation {
    condition     = var.disk_app_partition_opt_size_gib > 0
    error_message = "The app disk's /opt partition size must be provided."
  }
}

variable "disk_app_size_gib" {
  description = "The size in GiB for the app disk."
  type        = number
  validation {
    condition     = var.disk_app_size_gib > 0
    error_message = "The app disk size must be provided."
  }
}

variable "disk_core_size_gib" {
  description = "The size in GiB for the core disk."
  type        = number
  validation {
    condition     = var.disk_core_size_gib > 0
    error_message = "The core disk size must be provided."
  }
}

variable "disk_core_partition_boot_size_mib" {
  description = "The size in MiB for the core disk's /boot partition."
  type        = number
  validation {
    condition     = var.disk_core_partition_boot_size_mib > 0
    error_message = "The core disk's /boot partition size must be provided."
  }
}

variable "disk_ephemeral_partition_swap_size_gib" {
  description = "The size in GiB for the ephemeral disk's swap partition."
  type        = number
  validation {
    condition     = var.disk_ephemeral_partition_swap_size_gib > 0
    error_message = "The ephemeral disk's swap partition size must be provided."
  }
}

variable "disk_ephemeral_size_gib" {
  description = "The size in GiB for the ephemeral disk."
  type        = number
  validation {
    condition     = var.disk_ephemeral_size_gib > 0
    error_message = "The ephemeral disk size must be provided."
  }
}

variable "disk_user_size_gib" {
  description = "The size in GiB for the user disk."
  type        = number
  validation {
    condition     = var.disk_user_size_gib > 0
    error_message = "The user disk size must be provided."
  }
}

variable "disk_variable_size_gib" {
  description = "The size in GiB for the variable disk."
  type        = number
  validation {
    condition     = var.disk_variable_size_gib > 0
    error_message = "The variable disk size must be provided."
  }
}

variable "env_home" {
  default = env("HOME")
  type    = string
}

variable "machine_name" {
  description = "The name of the virtual machine."
  type        = string
  validation {
    condition     = can(regex("^[a-z-]+$", var.machine_name))
    error_message = "The virtual machine name is required and may only contain lowercase letters and dashes."
  }
}

variable "os_installation_iso_checksum" {
  description = "The SHA-256 signature for the OS installation ISO image file."
  type        = string
  validation {
    condition     = length(var.os_installation_iso_checksum) > 0
    error_message = "The checksum for the OS installation ISO image file must be provided."
  }
}

variable "os_installation_iso_url" {
  description = "The URL for downloading the OS installation ISO image file."
  type        = string
  validation {
    condition     = length(var.os_installation_iso_url) > 0
    error_message = "The URL for downloading the OS installation ISO image file must be provided."
  }
}

variable "os_installation_stage3_checksum" {
  description = "The SHA-256 signature for the OS installation stage3 archive file."
  type        = string
  validation {
    condition     = length(var.os_installation_stage3_checksum) > 0
    error_message = "The checksum for the OS installation stage3 archivec file must be provided."
  }
}

variable "os_installation_stage3_url" {
  description = "The URL for downloading the OS installation stage3 archive file."
  type        = string
  validation {
    condition     = length(var.os_installation_stage3_url) > 0
    error_message = "The URL for downloading the OS installation stage archive file must be provided."
  }
}

variable "ram_size_gib" {
  description = "The amount of RAM in GiB for the virtual machine."
  type        = number
  validation {
    condition     = var.ram_size_gib > 0
    error_message = "The amount of RAM must be provided."
  }
}

variable "user" {
  description = "The username for the primary user"
  type        = string
  validation {
    condition     = can(regex("^[a-z]+$", var.user))
    error_message = "The username is required and may only contain lowercase letters."
  }
}

variable "user_id" {
  description = "The numeric user ID for the primary user"
  type        = string
  validation {
    condition     = var.user_id > 999
    error_message = "The user ID for the primary user is required and must be greater than 999."
  }
}

variable "video_ram_size_gib" {
  description = "The amount of video RAM in GiB for the virtual machine."
  type        = number
  validation {
    condition     = var.video_ram_size_gib > 0
    error_message = "The amount of video RAM must be provided."
  }
}
