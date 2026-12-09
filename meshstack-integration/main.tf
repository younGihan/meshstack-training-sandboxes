resource "meshstack_building_block_definition" "sandbox" {
  for_each = var.sandboxes

  metadata = {
    owned_by_workspace = var.owning_workspace_identifier
    tags               = var.bbd_tags
  }

  spec = {
    display_name     = each.value.display_name
    description      = each.value.description
    symbol           = each.value.symbol
    target_type      = "WORKSPACE_LEVEL"
    run_transparency = true
    readme           = chomp(file("${path.module}/../${each.key}-sandbox/README.md"))
  }

  version_spec = {
    draft = var.bbd_draft

    runner_ref = {
      kind = "meshBuildingBlockRunner"
      uuid = var.runner_uuid
    }

    implementation = {
      terraform = {
        repository_url                 = var.repository_url
        repository_path                = trimprefix("${var.repository_base_path}/${each.key}-sandbox/buildingblock", "/")
        ref_name                       = var.git_ref
        terraform_version              = "1.12.5"
        use_mesh_http_backend_fallback = true
      }
    }

    inputs = {
      workspace_identifier = {
        assignment_type = "WORKSPACE_IDENTIFIER"
        display_name    = "Workspace Identifier"
        type            = "STRING"
      }
      creator = {
        assignment_type = "AUTHOR"
        display_name    = "Creator"
        description     = "The person who orders the sandbox. Becomes Project Admin and receives budget alerts."
        type            = "CODE"
      }
      name = {
        assignment_type                = "USER_INPUT"
        display_name                   = "Sandbox Name"
        description                    = "Short name, e.g. your initials or cohort. Used for the project name."
        type                           = "STRING"
        display_order                  = 1
        value_validation_regex         = "^[a-z0-9][a-z0-9-]{0,11}$"
        validation_regex_error_message = "Use 1-12 lowercase letters, digits or dashes, starting with a letter or digit."
      }
      monthly_budget_amount = {
        assignment_type        = "USER_INPUT"
        display_name           = "Monthly Budget"
        description            = "Monthly budget for the sandbox. You get an email at 80 % actual and 100 % forecasted spend."
        type                   = "INTEGER"
        display_order          = 2
        default_value          = jsonencode(var.default_monthly_budget)
        updateable_by_consumer = true
      }
      budget_contact_emails = {
        assignment_type        = "USER_INPUT"
        display_name           = "Budget Alert Emails (optional)"
        description            = "Comma-separated emails for budget alerts. Leave empty to notify yourself."
        type                   = "STRING"
        display_order          = 3
        is_optional            = true
        updateable_by_consumer = true
      }
      platform_ref = {
        assignment_type = "STATIC"
        display_name    = "Platform Reference"
        type            = "CODE"
        # Structured inputs are jsonencoded twice.
        argument = jsonencode(jsonencode({ uuid = each.value.platform_uuid, kind = "meshPlatform" }))
      }
      landing_zone_ref = {
        assignment_type = "STATIC"
        display_name    = "Landing Zone Reference"
        type            = "CODE"
        argument        = jsonencode(jsonencode({ name = each.value.landing_zone_name, kind = "meshLandingZone" }))
      }
      budget_alert_definition_version_uuid = {
        assignment_type = "STATIC"
        display_name    = "Budget Alert Definition Version"
        type            = "STRING"
        argument        = jsonencode(each.value.budget_alert_definition_version_uuid)
      }
      project_tags = {
        assignment_type = "STATIC"
        display_name    = "Project Tags"
        type            = "CODE"
        argument        = jsonencode(jsonencode(var.project_tags))
      }
    }

    outputs = {
      platform_tenant_id = {
        assignment_type = "NONE"
        display_name    = "Cloud Account / Subscription / Project ID"
        type            = "STRING"
      }
      console_url = {
        assignment_type = "RESOURCE_URL"
        display_name    = "Open Cloud Console"
        type            = "STRING"
      }
      summary = {
        assignment_type = "SUMMARY"
        display_name    = "Summary"
        type            = "STRING"
      }
    }

    # The runner's short-lived API key may manage exactly what the sandbox creates.
    permissions = [
      "BUILDINGBLOCK_DELETE",
      "BUILDINGBLOCK_LIST",
      "BUILDINGBLOCK_SAVE",
      "PROJECTPRINCIPALROLE_DELETE",
      "PROJECTPRINCIPALROLE_LIST",
      "PROJECTPRINCIPALROLE_SAVE",
      "PROJECT_DELETE",
      "PROJECT_LIST",
      "PROJECT_SAVE",
      "TENANT_DELETE",
      "TENANT_LIST",
      "TENANT_SAVE",
    ]
  }
}
