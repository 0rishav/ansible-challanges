resource "google_compute_instance" "ansible_nodes" {
  count        = 2
  name         = "ansible-node-${count.index}"
  machine_type = "e2-micro"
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

  tags = [ "ansible-node" ]

  metadata = {
    ssh-keys = "rishav:${file("~/.ssh/id_rsa.pub")}"
  }
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "allow-ssh-ansible"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ansible-node"]
}

resource "google_compute_firewall" "allow_http" {
  name    = "allow-http-ansible"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ansible-node"] 
}

resource "google_compute_firewall" "allow_https" {
  name    = "allow-https-ansible"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ansible-node"] 
}

resource "google_compute_firewall" "allow_redis" {
  name    = "allow-redis"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["6379"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ansible-node"] 
}

resource "google_compute_firewall" "allow_mysql" {
  name    = "allow-mysql"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["3306"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ansible-node"] 
}

output "instance_ips" {
  value = google_compute_instance.ansible_nodes[*].network_interface[0].access_config[0].nat_ip
}
