# This block tells Terraform which providers we need to download.
# A "provider" is a plugin that lets Terraform talk to a specific service, like Docker.
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

# This block configures the Docker provider.
# Since we are using a local Docker Desktop, we don't need to add any special settings.
provider "docker" {}

# This is a "resource" block. It tells Terraform to manage a Docker image.
# We are asking it to pull the latest "nginx" image from Docker Hub.
resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false # Set to false to remove the image when we destroy the container
}

# This is another "resource" block. It tells Terraform to create a Docker container.
# It uses the nginx image we just defined above.
resource "docker_container" "nginx_container" {
  image = docker_image.nginx.image_id # Use the ID of the image from the resource above
  name  = "tutorial-nginx-container"  # A custom name for our container

  # This maps a port from your computer (host) to the container.
  # Traffic to your computer's port 8000 will be sent to the container's port 80.
  ports {
    internal = 80
    external = 8000
  }
}