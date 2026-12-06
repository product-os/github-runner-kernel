variable "KERNEL_BRANCH" {
  default = "6.1"
}

# renovate: datasource=github-tags depName=gregkh/linux
variable "KERNEL_COMMIT" {
  default = "4560fa720c48d7341a248bbd0d722db71ba6b421"
}

variable "KERNEL_VERSION" {
  default = "6.1.194"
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
    KERNEL_COMMIT  = "4560fa720c48d7341a248bbd0d722db71ba6b421"
    KERNEL_VERSION = "6.1.194"
  }
}
