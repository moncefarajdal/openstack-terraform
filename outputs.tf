output "web_floating_ip" {
  description = "Floating IP of the web server"
  value       = openstack_networking_floatingip_v2.web_fip.address
}

output "web_private_ip" {
  description = "Private IP of the web server"
  value       = openstack_compute_instance_v2.web.network[0].fixed_ip_v4
}

output "db_private_ip" {
  description = "Private IP of the DB server"
  value       = openstack_compute_instance_v2.db.network[0].fixed_ip_v4
}
