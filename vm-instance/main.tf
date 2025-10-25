
resource "google_compute_instance" "vm_instance" {
  name         = var.name
  machine_type = var.machine_type

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = google_compute_network.vpc_network.name
    access_config {
    }
  }
}


resource "google_compute_network" "vpc_network" {
  name = "vpc-network"
}