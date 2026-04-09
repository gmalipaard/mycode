# My first pony
# terraform block also has a formatting test with a tab and space for indentation, to see if it matters. 
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      # had to update the value below from text, OG was to old
      version = "~> 3.9.0"
    }
  }
}

provider "docker" {}

/* woopsie, this  block was still modified to nginx:latest
changed it back to nginx:1.19.6 as instructed */


resource "docker_image" "nginx" {
  name         = "nginx:1.19.6"    // that was modified.
  keep_locally = true       // keep image after "destroy"
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  network_mode = "bridge"
  name  = "tutorial"
  ports {
    internal = 80
    external = 2224
  }
}

# I now used all formats of commenting
