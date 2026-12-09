output "building_block_definitions" {
  description = "UUID and version to order, per sandbox."
  value = {
    for k, bbd in meshstack_building_block_definition.sandbox : k => {
      uuid        = bbd.metadata.uuid
      version_ref = var.bbd_draft ? bbd.version_latest : bbd.version_latest_release
    }
  }
}

output "training_payment_method" {
  description = "Reference of the Training payment method."
  value       = meshstack_payment_method.training.ref
}
