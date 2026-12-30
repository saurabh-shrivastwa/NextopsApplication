output "vm_id" {
    value = {
        for key, vm in azurerm_virtual_machine.vm :
        key=> vm.id
    } 
}