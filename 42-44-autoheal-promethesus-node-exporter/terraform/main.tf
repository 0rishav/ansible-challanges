resource "google_compute_instance" "ansible_nodes" {
  count        = 4
  name         = "ansible-node-${count.index}"
  machine_type = "e2-medium"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  tags = ["ansible-node"]

  metadata = {
    ssh-keys = "rishav:${file("~/.ssh/id_rsa.pub")}"
  }
}

resource "google_compute_firewall" "allow_instance_ports" {
  name    = "allow-instances-optimized"
  network = "default"

  allow {
    protocol = "tcp"
  }
  allow {
    protocol = "udp"
  }
  allow {
    protocol = "icmp"
  }

  # 2. External standard ports 
  allow {
    protocol = "tcp"
    ports    = ["22", "80", "443", "9100", "9200", "9300", "5601","8200","8201"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ansible-node"]
}

output "instance_ips" {
  value = {
    for instance in google_compute_instance.ansible_nodes :
    instance.name => instance.network_interface[0].access_config[0].nat_ip
  }
}
