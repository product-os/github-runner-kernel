variable "KERNEL_BRANCH" {
  default = "6.1"
}

# renovate: datasource=github-tags depName=gregkh/linux
variable "KERNEL_COMMIT" {
  default = "711867e49b17461b56324210dc09b65cd7417bb8"
}

variable "KERNEL_VERSION" {
  default = "6.1.197"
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
    KERNEL_COMMIT  = "711867e49b17461b56324210dc09b65cd7417bb8"
    KERNEL_VERSION = "6.1.197"
  }
}
