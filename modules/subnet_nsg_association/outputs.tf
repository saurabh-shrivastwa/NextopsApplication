output "association_id" {
    value = {
        for key, assoc in azurerm_subnet_network_security_group_association.assoc :
        key=> assoc.id
    }
}