resource "openstack_objectstorage_container_v1" "public_container" {
  name           = "conteneur-tf-c16"
  container_read = ".r:*"
}

resource "openstack_objectstorage_object_v1" "index" {
  container_name = openstack_objectstorage_container_v1.public_container.name
  name           = "index.html"
  content        = "<h1>Swift object - deployed via Terraform</h1>"
}
