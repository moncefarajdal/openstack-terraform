resource "openstack_networking_network_v2" "net_tf" {
  name           = "net-tp-tf"
  admin_state_up = true
}

resource "openstack_networking_subnet_v2" "subnet_tf" {
  name            = "subnet-tp-tf"
  network_id      = openstack_networking_network_v2.net_tf.id
  cidr            = "192.168.30.0/24"
  ip_version      = 4
  dns_nameservers = ["8.8.8.8"]
}

data "openstack_networking_network_v2" "external" {
  name = "public"
}

resource "openstack_networking_router_v2" "router_tf" {
  name                = "router-tp-tf"
  external_network_id = data.openstack_networking_network_v2.external.id
}

resource "openstack_networking_router_interface_v2" "router_interface_tf" {
  router_id = openstack_networking_router_v2.router_tf.id
  subnet_id = openstack_networking_subnet_v2.subnet_tf.id
}

resource "openstack_networking_secgroup_v2" "sg_tf" {
  name        = "sg-web-ssh-tf"
  description = "Allow SSH, HTTP, HTTPS, ICMP"
}

resource "openstack_networking_secgroup_rule_v2" "ssh" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_tf.id
}

resource "openstack_networking_secgroup_rule_v2" "http" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 80
  port_range_max    = 80
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_tf.id
}

resource "openstack_networking_secgroup_rule_v2" "https" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_tf.id
}

resource "openstack_networking_secgroup_rule_v2" "icmp" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "icmp"
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.sg_tf.id
}
