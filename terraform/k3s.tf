resource "docker_image" "k3s" {
  name         = "rancher/k3s:v1.35.0-k3s1" # A stable, modern version
  keep_locally = true
}

resource "docker_container" "k3s_server" {
  name  = "k3s-server"
  image = docker_image.k3s.image_id
  
  networks_advanced {
    name = docker_network.k3s_network.name
  }

  # EXTREMELY IMPORTANT for running K8s in Docker
  privileged = true 

  # Open the API port so we can talk to it from
  ports {
    internal = 6443
    external = 6443
  }

  # Configuration (Environment Variables)
  env = [
    "K3S_TOKEN=mysecrettoken",       # Password for other nodes to join
    "K3S_KUBECONFIG_OUTPUT=/output/kubeconfig.yaml", # Where to save the connection file
    "K3S_KUBECONFIG_MODE=666"        # Make the file readable
  ]
  
  # Command to start the server
  command = ["server"]
}