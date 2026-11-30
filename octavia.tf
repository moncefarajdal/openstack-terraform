resource "openstack_lb_loadbalancer_v2" "lb" {
  name          = "lb-web-tf"
  vip_subnet_id = openstack_networking_subnet_v2.subnet_tf.id
}

resource "openstack_networking_floatingip_v2" "lb_fip" {
  pool = "public"
}

resource "openstack_lb_listener_v2" "listener_http" {
  name            = "listener-http-tf"
  protocol        = "HTTP"
  protocol_port   = 80
  loadbalancer_id = openstack_lb_loadbalancer_v2.lb.id
}

resource "openstack_lb_pool_v2" "pool_http" {
  name        = "pool-web-tf"
  protocol    = "HTTP"
  lb_method   = "ROUND_ROBIN"
  listener_id = openstack_lb_listener_v2.listener_http.id
}

resource "openstack_lb_member_v2" "web_member" {
  pool_id       = openstack_lb_pool_v2.pool_http.id
  address       = openstack_compute_instance_v2.web.network[0].fixed_ip_v4
  subnet_id     = openstack_networking_subnet_v2.subnet_tf.id
  protocol_port = 80
}

resource "openstack_lb_monitor_v2" "http_monitor" {
  pool_id     = openstack_lb_pool_v2.pool_http.id
  type        = "HTTP"
  delay       = 10
  timeout     = 5
  max_retries = 3
  url_path    = "/"
}

output "lb_floating_ip" {
  value = openstack_networking_floatingip_v2.lb_fip.address
}
