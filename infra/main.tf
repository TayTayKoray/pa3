terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

resource "docker_network" "pa3_net" {
  name = "pa3-net"
}

resource "docker_volume" "pa3_out" {
  name = "pa3-out"
}

resource "docker_container" "pa3_app" {
  name  = "pa3-app"
  image = "net2008-pa3:1.0"

  mounts {
    target    = "/data"
    source    = abspath("${path.module}/../data")
    type      = "bind"
    read_only = true
  }

  mounts {
    target = "/out"
    source = docker_volume.pa3_out.name
    type   = "volume"
  }

  command = ["/data/PA3_sample.log", "/out"]

  must_run = false

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}

resource "docker_container" "pa3_report" {
  name    = "pa3-report"
  image   = "debian:bookworm-slim"
  command = ["sleep", "infinity"]

  ports {
    internal = 80
    external = var.report_port
  }

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  mounts {
    target = "/out"
    source = docker_volume.pa3_out.name
    type   = "volume"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}
