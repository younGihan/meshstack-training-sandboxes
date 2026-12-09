# Payment method trainees pick when they order a sandbox. Creating it needs admin rights in meshStack.
resource "meshstack_payment_method" "training" {
  metadata = {
    name               = var.training_payment_method.name
    owned_by_workspace = var.owning_workspace_identifier
  }
  spec = {
    display_name    = var.training_payment_method.display_name
    amount          = var.training_payment_method.amount
    expiration_date = var.training_payment_method.expiration_date
    tags            = var.training_payment_method.tags
  }
}
