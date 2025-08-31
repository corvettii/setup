local "password" {
  expression = bcrypt(uuidv4())
  sensitive  = true
}

source "parallels-iso" "gentoo" {
  boot_command = [
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "<down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up><down><up>",
    "c",
    "linux /boot/gentoo dosshd passwd='${local.password}' looptype=squashfs loop=/image.squashfs cdroot<enter>",
    "initrd /boot/gentoo.igz<enter>",
    "boot<enter>"
  ]
  boot_wait            = "1s"
  cpus                 = var.cpus
  disk_size            = var.disk_core_size_gib * 1024
  guest_os_type        = "linux"
  iso_checksum         = var.os_installation_iso_checksum
  iso_url              = var.os_installation_iso_url
  memory               = var.ram_size_gib * 1024
  parallels_tools_mode = "disable"
  shutdown_command     = "echo 'packer' | shutdown -hP now"
  ssh_username         = "root"
  ssh_password         = local.password
  vm_name              = var.machine_name

  prlctl = [
    ["set", "{{.Name}}", "--cpu-type", var.cpu_architecture],

    ["set", "{{.Name}}", "--bios-type", "efi64"],
    //["set", "{{.Name}}", "--efi-secure-boot", "on"],

    ["set", "{{.Name}}", "--videosize", var.video_ram_size_gib * 1024],
    ["set", "{{.Name}}", "--fullscreen-optimize-for-games", "on"],

    //["set", "{{.Name}}", "--adaptive-hypervisor", "on"],
    ["set", "{{.Name}}", "--battery-status", "off"],
    ["set", "{{.Name}}", "--auto-share-gamepad", "off"],
    ["set", "{{.Name}}", "--on-window-close", "ask"],

    ["set", "{{.Name}}", "--device-del", "hdd0", "--destroy-image"],

    ["set", "{{.Name}}", "--device-add", "hdd", "--size", var.disk_core_size_gib * 1024, "--split", "--online-compact", "on"],
    ["set", "{{.Name}}", "--device-add", "hdd", "--size", var.disk_app_size_gib * 1024, "--split", "--online-compact", "on"],
    ["set", "{{.Name}}", "--device-add", "hdd", "--size", var.disk_ephemeral_size_gib * 1024, "--split", "--online-compact", "on"],
    ["set", "{{.Name}}", "--device-add", "hdd", "--size", var.disk_variable_size_gib * 1024, "--split", "--online-compact", "on"],
    ["set", "{{.Name}}", "--device-add", "hdd", "--size", var.disk_user_size_gib * 1024, "--split", "--online-compact", "on"],

    ["set", "{{.Name}}", "--auto-compress", "on"],
    //["set", "{{.Name}}", "--undo-disks", "ask"],

    //["set", "{{.Name}}", "--device-del", "net0"],
    //["set", "{{.Name}}", "--device-add", "net", "--type", "bridged"],
    //["set", "{{.Name}}", "--device-add", "net", "--type", "shared"],
    //["set", "{{.Name}}", "--device-set", "net0", "--type", "bridged"],
  ]
}

/** parallels options
disable sound input
adjust network device type
secure boot
shared folders
debug-dump <ID | NAME> [--name <dump_file_name>] [--path <output_directory_path>]
snapshot
*/
