resource "docker_network" "k3s_network" {
  name = "k3s-network"
  driver = "bridge"
  
  ipam_config {
    subnet = "172.20.0.0/16"
    gateway = "172.20.0.1"
  }
}