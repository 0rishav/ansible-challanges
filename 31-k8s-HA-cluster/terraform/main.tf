resource "google_compute_instance" "k8s_nodes" {
  count        = 6
  name         = count.index == 0 ? "k8s-lb" : (count.index <= 3 ? "k8s-master-0${count.index}" : "k8s-worker-0${count.index - 3}")
  machine_type = "e2-medium" 
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      size  = 30 
    }
  }

  network_interface {
    network = "default"
    access_config {} 
  }

  tags = ["k8s-node"]

  metadata = {
    ssh-keys = "rishav:${file("~/.ssh/id_rsa.pub")}"
  }
}

resource "google_compute_firewall" "allow_k8s_ports" {
  name    = "allow-k8s-ports-optimized"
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
    ports    = ["22", "80", "443", "6443", "9100", "2379-2380", "10250"]
  }

  source_ranges = ["0.0.0.0/0"] 
  target_tags   = ["k8s-node"]
}

output "instance_ips" {
  value = {
    for instance in google_compute_instance.k8s_nodes :
    instance.name => instance.network_interface[0].access_config[0].nat_ip
  }
}