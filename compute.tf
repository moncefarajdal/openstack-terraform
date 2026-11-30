data "openstack_images_image_v2" "debian" {
  name        = "Debian12"
  most_recent = true
}

data "openstack_compute_flavor_v2" "small" {
  name = "m1.small"
}

data "openstack_compute_flavor_v2" "medium" {
  name = "m1.medium"
}

resource "openstack_compute_instance_v2" "web" {
  name            = "vm-web-tf"
  image_id        = data.openstack_images_image_v2.debian.id
  flavor_id       = data.openstack_compute_flavor_v2.small.id
  key_pair        = "moncef-key-2"
  security_groups = [openstack_networking_secgroup_v2.sg_tf.name]

  network {
    uuid = openstack_networking_network_v2.net_tf.id
  }

  user_data = file("${path.module}/web_userdata.sh")

  depends_on = [openstack_networking_router_interface_v2.router_interface_tf]
}

resource "openstack_compute_instance_v2" "db" {
  name            = "vm-db-tf"
  image_id        = data.openstack_images_image_v2.debian.id
  flavor_id       = data.openstack_compute_flavor_v2.medium.id
  key_pair        = "moncef-key-2"
  security_groups = [openstack_networking_secgroup_v2.sg_tf.name]

  network {
    uuid = openstack_networking_network_v2.net_tf.id
  }

  depends_on = [openstack_networking_router_interface_v2.router_interface_tf]
}

resource "openstack_networking_floatingip_v2" "web_fip" {
  pool = "public"
}
