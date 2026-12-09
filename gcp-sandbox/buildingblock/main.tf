locals {
  # meshProject names must be unique per workspace, so a short random suffix keeps
  # several trainees who pick the same name apart.
  project_name = "${var.name}-gcp-${random_id.suffix.hex}"

  contact_emails = compact([
    for email in split(",", var.budget_contact_emails != "" ? var.budget_contact_emails : coalesce(var.creator.email, "")) : trimspace(email)
  ])

  project_tags = merge(var.project_tags, {
    projectOwner = [var.creator.displayName]
  })
}

resource "random_id" "suffix" {
  byte_length = 2 # 4 hex characters
}

# 1. A meshProject that holds the sandbox
resource "meshstack_project" "sandbox" {
  metadata = {
    name               = local.project_name
    owned_by_workspace = var.workspace_identifier
  }
  spec = {
    display_name = "GCP Sandbox ${var.name}"
    tags         = local.project_tags

    payment_method_ref = var.payment_method
  }
}

# 2. The person who ordered the sandbox becomes Project Admin, so they can sign in to the cloud
resource "meshstack_project_user_binding" "creator_admin" {
  count = var.creator.type == "User" && var.creator.username != null ? 1 : 0

  metadata = {
    name = uuid()
  }
  role_ref = {
    name = "Project Admin"
  }
  target_ref = meshstack_project.sandbox.ref
  subject = {
    name = var.creator.username
  }

  lifecycle {
    ignore_changes = [metadata.name]
  }
}

# 3. The meshTenant: a Google Cloud project created in the sandbox landing zone
resource "meshstack_tenant" "sandbox" {
  metadata = {
    owned_by_workspace = var.workspace_identifier
    owned_by_project   = meshstack_project.sandbox.metadata.name
  }
  spec = {
    platform_ref     = var.platform_ref
    landing_zone_ref = var.landing_zone_ref
  }

  # Deleting a sandbox tenant may wait for approval by the platform team; don't block the run on it.
  wait_for_deletion = false

  # Order the destroy after the binding: deleting both in parallel can deadlock in meshStack
  # (same workaround as the hub's starter kits).
  depends_on = [meshstack_project_user_binding.creator_admin]

  lifecycle {
    postcondition {
      condition     = self.spec.platform_tenant_id != null
      error_message = "The Google Cloud project was not created in time. See the tenant in meshPanel."
    }
  }
}

# 4. A simple resource inside the tenant: the Budget Alert building block from meshStack Hub
resource "meshstack_building_block" "budget_alert" {
  spec = {
    building_block_definition_version_ref = {
      uuid = var.budget_alert_definition_version_uuid
    }
    display_name = "Sandbox Budget Alert"
    target_ref   = meshstack_tenant.sandbox.ref
    inputs       = local.budget_alert_inputs
  }

  lifecycle {
    postcondition {
      condition     = self.status.succeeded
      error_message = "Budget alert building block ${self.metadata.uuid} did not succeed (health status ${self.status.health_status}, action ${self.status.action}). See its run in meshPanel."
    }
  }
}

locals {
  # Inputs of the hub module modules/gcp/budget-alert as offered in this meshStack
  # (it takes a single contact email).
  budget_alert_inputs = {
    budget_name           = { value = jsonencode("${local.project_name}-budget") }
    contact_email         = { value = jsonencode(local.contact_emails[0]) }
    monthly_budget_amount = { value = jsonencode(var.monthly_budget_amount) }
    alert_thresholds_yaml = { value = jsonencode(<<-YAML
      - percent: 80
        basis: ACTUAL
      - percent: 100
        basis: FORECASTED
      YAML
    ) }
  }

  console_url = "https://console.cloud.google.com/home/dashboard?project=${meshstack_tenant.sandbox.spec.platform_tenant_id}"
}
