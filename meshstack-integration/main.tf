locals {
  # One definition per Corndel class and cloud, keyed "<class>-<cloud>", e.g. "data-engineer-aws".
  sandboxes = {
    for pair in setproduct(keys(var.corndel_classes), keys(var.clouds)) : "${pair[0]}-${pair[1]}" => merge(
      var.clouds[pair[1]],
      {
        cloud   = pair[1]
        class   = var.corndel_classes[pair[0]]
        display = "${var.corndel_classes[pair[0]].title} – ${var.clouds[pair[1]].cloud_name} Sandbox (${var.corndel_classes[pair[0]].level})"
      }
    )
  }
}

resource "meshstack_building_block_definition" "sandbox" {
  for_each = local.sandboxes

  metadata = {
    owned_by_workspace = var.owning_workspace_identifier
    tags               = var.bbd_tags
  }

  spec = {
    display_name     = each.value.display
    description      = "Your own ${each.value.tenant_noun} with a budget alert for the hands-on labs of Corndel's ${each.value.class.name} apprenticeship."
    symbol           = each.value.symbol
    target_type      = "WORKSPACE_LEVEL"
    run_transparency = true
    readme = chomp(templatefile("${path.module}/../${each.value.cloud}-sandbox/README.md.tftpl", {
      display_name       = each.value.display
      programme_name     = each.value.class.name
      programme_url      = each.value.class.url
      programme_duration = each.value.class.duration
      programme_topics   = each.value.class.topics
      practise_with      = each.value.class.practise_with[each.value.cloud]
    }))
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
        repository_path                = trimprefix("${var.repository_base_path}/${each.value.cloud}-sandbox/buildingblock", "/")
        ref_name                       = var.git_ref
        terraform_version              = "1.12.5"
        use_mesh_http_backend_fallback = true
      }
    }

    inputs = merge(var.payment_method_input_enabled ? {
      payment_method = {
        assignment_type        = "PAYMENT_METHOD"
        display_name           = "Payment Method"
        description            = "Payment method the sandbox project is billed to. Pick Training."
        type                   = "CODE"
        display_order          = 4
        updateable_by_consumer = true
      }
      } : {}, {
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
        argument        = jsonencode(jsonencode(merge(var.project_tags, { LandingZoneClearance = [each.value.landing_zone_clearance] })))
      }
    })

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

# The first three definitions were keyed by cloud only; they become the Data Engineer ones.
moved {
  from = meshstack_building_block_definition.sandbox["aws"]
  to   = meshstack_building_block_definition.sandbox["data-engineer-aws"]
}
moved {
  from = meshstack_building_block_definition.sandbox["azure"]
  to   = meshstack_building_block_definition.sandbox["data-engineer-azure"]
}
moved {
  from = meshstack_building_block_definition.sandbox["gcp"]
  to   = meshstack_building_block_definition.sandbox["data-engineer-gcp"]
}
