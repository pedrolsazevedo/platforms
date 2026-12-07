variable "DOCKER_USER" { default = "psazevedo" }
variable "VERSION" { default = "latest" }
variable "ALPINE_VERSION" { default = "latest" }
variable "OPENSSL_VERSION" { default = "" }

group "default" { targets = ["alpine", "ubuntu", "ubi", "suse", "node", "oraclelinux", "openssl"] }
group "all" { targets = ["alpine", "ubuntu", "ubi", "suse", "node", "oraclelinux", "openssl"] }
group "alpine-family" { targets = ["alpine", "node", "openssl"] }
group "homebrew-family" { targets = ["ubuntu", "ubi", "suse", "oraclelinux"] }

target "_common" {
  platforms = ["linux/amd64", "linux/arm64"]
  cache-from = ["type=gha"]
  cache-to   = ["type=gha,mode=max"]
}

target "alpine" {
  inherits   = ["_common"]
  dockerfile = "build/Dockerfile.alpine"
  tags       = ["${DOCKER_USER}/alpine:${VERSION}", "${DOCKER_USER}/alpine:latest"]
}

target "ubuntu" {
  inherits   = ["_common"]
  dockerfile = "build/Dockerfile.ubuntu"
  tags       = ["${DOCKER_USER}/ubuntu:${VERSION}", "${DOCKER_USER}/ubuntu:latest"]
}

target "ubi" {
  inherits   = ["_common"]
  dockerfile = "build/Dockerfile.ubi"
  tags       = ["${DOCKER_USER}/ubi:${VERSION}", "${DOCKER_USER}/ubi:latest"]
}

target "suse" {
  inherits   = ["_common"]
  dockerfile = "build/Dockerfile.suse"
  tags       = ["${DOCKER_USER}/suse:${VERSION}", "${DOCKER_USER}/suse:latest"]
}

target "node" {
  inherits   = ["_common"]
  dockerfile = "build/Dockerfile.alpine"
  tags       = ["${DOCKER_USER}/node:${VERSION}", "${DOCKER_USER}/node:latest"]
  args = {
    BASE_IMAGE = "node:alpine@sha256:6bd9ab43c0ec0190ca7b2d193906cb8b7edf6e7f4afa43ddeccd6452710bffb5"
  }
}

target "oraclelinux" {
  inherits   = ["_common"]
  dockerfile = "build/Dockerfile.ubi"
  tags       = ["${DOCKER_USER}/oraclelinux:${VERSION}", "${DOCKER_USER}/oraclelinux:latest"]
  args = {
    BASE_IMAGE = "oraclelinux:10@sha256:f09fc6095d4c8ac0b68a68c4a45bb31b0a25a79a7b7081c78a6ba5c7bfb78f9d"
  }
}

target "openssl" {
  inherits   = ["_common"]
  dockerfile = "build/Dockerfile.alpine"
  tags       = ["${DOCKER_USER}/openssl:${VERSION}", "${DOCKER_USER}/openssl:latest"]
  args = {
    ALPINE_VERSION  = ALPINE_VERSION
    OPENSSL_VERSION = OPENSSL_VERSION
  }
}
