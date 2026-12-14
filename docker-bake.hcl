variable "KERNEL_BRANCH" {
  default = "6.1"
}

# renovate: datasource=github-tags depName=gregkh/linux
variable "KERNEL_COMMIT" {
  default = "69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96"
}

variable "KERNEL_VERSION" {
  default = "6.1.195"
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
    KERNEL_COMMIT  = "69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96"
    KERNEL_VERSION = "6.1.195"
  }
}
