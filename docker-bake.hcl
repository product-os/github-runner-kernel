variable "KERNEL_BRANCH" {
  default = "6.1"
}

# renovate: datasource=github-tags depName=gregkh/linux
variable "KERNEL_COMMIT" {
  default = "bba45698ca6fbf59c8640ade52f99d6085ef2b71"
}

variable "KERNEL_VERSION" {
  default = "6.1.196"
}

target "default" {
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
  target = "vmlinux-out"
  args = {
    KERNEL_BRANCH  = KERNEL_BRANCH
    KERNEL_COMMIT  = KERNEL_COMMIT
    KERNEL_VERSION = KERNEL_VERSION
  }
}

target "linux61" {
  inherits = ["default"]
  args = {
    KERNEL_BRANCH  = "6.1"
    # renovate: datasource=github-tags depName=gregkh/linux
    KERNEL_COMMIT  = "bba45698ca6fbf59c8640ade52f99d6085ef2b71"
    KERNEL_VERSION = "6.1.196"
  }
}
