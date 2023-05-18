packer {
  required_plugins {
    parallels = {
      source  = "github.com/hashicorp/parallels"
      version = "~>1.0"
    }
  }
}

local "build_cache_dir" {
  expression = "${var.env_home}/.cache/packer"
}

local "os_installation_stage3_file_extension" {
  expression = regex_replace(regex_replace(var.os_installation_stage3_url, "^.*/[^.]+\\.", ""), "[?#].*$", "")
}

local "os_installation_stage3_filename" {
  expression = "${var.os_installation_stage3_checksum}.${local.os_installation_stage3_file_extension}"
}

local "os_installation_stage3_file_local" {
  expression = "${local.build_cache_dir}/${local.os_installation_stage3_filename}"
}

local "os_installation_stage3_file_target" {
  expression = "/mnt/gentoo/${local.os_installation_stage3_filename}"
}

build {
  sources = ["source.parallels-iso.gentoo"]

  provisioner "shell-local" {
    environment_vars = [
      "BUILD_CACHE_DIR=${local.build_cache_dir}",
      "OS_INSTALLATION_STAGE3_CHECKSUM=${var.os_installation_stage3_checksum}",
      "OS_INSTALLATION_STAGE3_URL=${var.os_installation_stage3_url}",
    ]
    script = "provisioners/local/scripts/download-stage3-archive.sh"
  }

  provisioner "shell" {
    environment_vars = [
      "DISK_APP_PARTITION_OPT_SIZE_GIB=${var.disk_app_partition_opt_size_gib}",
      "DISK_CORE_PARTITION_BOOT_SIZE_MIB=${var.disk_core_partition_boot_size_mib}",
      "DISK_EPHEMERAL_PARTITION_SWAP_SIZE_GIB=${var.disk_ephemeral_partition_swap_size_gib}",
    ]
    script = "provisioners/targets/scripts/prepare-disks.sh"
  }

  provisioner "file" {
    source      = local.os_installation_stage3_file_local
    destination = local.os_installation_stage3_file_target
    generated   = true
  }

  provisioner "file" {
    source      = "provisioners/targets/assets"
    destination = "/mnt/gentoo"
  }

  provisioner "shell" {
    environment_vars = [
      "OS_INSTALLATION_STAGE3_FILE=${local.os_installation_stage3_file_target}",
    ]
    scripts = [
      "provisioners/targets/scripts/install-stage3-files.sh",
      "provisioners/targets/scripts/prepare-environment.sh",
      "provisioners/targets/scripts/install-base-system.sh",
    ]
  }
}
