resource "openstack_dns_zone_v2" "zone" {
  name  = "c16.upec.master-oivm.fr."
  email = "moncef.arajdal@upec.fr"
  ttl   = 3000
}

resource "openstack_dns_recordset_v2" "web_a" {
  zone_id = openstack_dns_zone_v2.zone.id
  name    = "web.c16.upec.master-oivm.fr."
  type    = "A"
  records = [openstack_networking_floatingip_v2.web_fip.address]
  ttl     = 300
}

output "web_dns_name" {
  value = openstack_dns_recordset_v2.web_a.name
}
