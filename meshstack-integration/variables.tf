variable "meshstack_profile" {
  type        = string
  description = "meshstack CLI profile used to log in."
  default     = "federation.demo.meshcloud.io"
}

variable "owning_workspace_identifier" {
  type        = string
  description = "Workspace that owns the three sandbox building block definitions."
  default     = "trainings-worksp"
}

variable "repository_url" {
  type        = string
  description = "Git repository that holds the sandbox-building-blocks folder. The building block runner clones it on every run."
}

variable "repository_base_path" {
  type        = string
  description = "Path of the sandbox-building-blocks folder inside the repository, without trailing slash. Empty if it is the repository root."
  default     = ""
}

variable "git_ref" {
  type        = string
  description = "Branch, tag or (recommended) full commit SHA the runner checks out."
  default     = "main"
}

variable "bbd_draft" {
  type        = bool
  description = "Keep the definition versions as drafts (only orderable in the owning workspace). Set to false to release them."
  default     = true
}

variable "default_monthly_budget" {
  type        = number
  description = "Pre-filled monthly budget trainees can change when ordering."
  default     = 50
}

variable "project_tags" {
  type        = map(list(string))
  description = "Tags every sandbox project gets. LandingZoneClearance comes from var.clouds, projectOwner from the building block."
  default = {
    environment         = ["dev"]
    Schutzbedarf        = ["public"]
    ResponsibilityLevel = ["Beginner"]
  }
}

variable "clouds" {
  type = map(object({
    cloud_name                           = string
    tenant_noun                          = string
    platform_uuid                        = string
    landing_zone_name                    = string
    landing_zone_clearance               = string # project LandingZoneClearance tag; must match the LZ's LandingZoneFamily
    budget_alert_definition_version_uuid = string
    symbol                               = string
  }))
  description = "One entry per cloud. Values point at platforms, landing zones and Budget Alert definitions in federation.demo.meshcloud.io."
  default = {
    aws = {
      cloud_name                           = "AWS"
      tenant_noun                          = "AWS account"
      platform_uuid                        = "a73f79d1-d2f4-11ed-8b54-0e0c9ab060b8" # likvid-cloud / aws
      landing_zone_name                    = "likvid-aws-dev"                       # "sandbox-landing-zone" is tagged environment=Development, which no project can match
      landing_zone_clearance               = "cloud-native"
      budget_alert_definition_version_uuid = "578948a2-36ca-473d-8173-0de9fac32d4b" # AWS Budget Alert v2
      symbol                               = "https://raw.githubusercontent.com/meshcloud/meshstack-hub/main/modules/aws/logo.svg"
    }
    azure = {
      cloud_name                           = "Azure"
      tenant_noun                          = "Azure subscription"
      platform_uuid                        = "a73f784d-d2f4-11ed-8b54-0e0c9ab060b8" # likvid-cloud / azure
      landing_zone_name                    = "likvid-azure-sandbox"
      landing_zone_clearance               = "sandbox"
      budget_alert_definition_version_uuid = "a0aa1ded-8021-4bd6-9f9d-6c2194bd484c" # Azure Subscription Budget Alert v13
      symbol                               = "https://raw.githubusercontent.com/meshcloud/meshstack-hub/main/modules/azure/logo.svg"
    }
    gcp = {
      cloud_name                           = "GCP"
      tenant_noun                          = "Google Cloud project"
      platform_uuid                        = "a73f78f2-d2f4-11ed-8b54-0e0c9ab060b8" # likvid-cloud / gcp
      landing_zone_name                    = "likvid-gcp-dev"                       # no GCP sandbox landing zone exists
      landing_zone_clearance               = "cloud-native"
      budget_alert_definition_version_uuid = "c4311e74-82e6-4c18-8ebb-130bce8c6614" # GCP Budget Alert v2
      symbol                               = "https://raw.githubusercontent.com/meshcloud/meshstack-hub/main/modules/gcp/logo.png"
    }
  }
}

variable "corndel_classes" {
  type = map(object({
    name     = string # full Corndel course name, used in the readme
    title    = string # course name without level, used in the definition name
    level    = string # appended to the definition name
    url      = string
    duration = string
    topics   = string
    # What to practise, per cloud key of var.clouds
    practise_with = map(string)
  }))
  description = "Corndel classes a sandbox is offered for. One definition is created per class and cloud."
  default = {
    "data-engineer" = {
      name     = "Level 5 Data Engineer"
      title    = "Data Engineer"
      level    = "Level 5"
      url      = "https://www.corndel.com/course/level-5-data-engineer"
      duration = "16 months + 4 months assessment"
      topics   = "Cloud computing platforms, data pipelines and ETL across on-premise and cloud environments, data modelling, SQL and Python, Spark and streaming frameworks, data governance."
      practise_with = {
        aws   = "S3, Glue, Athena, Redshift, Kinesis and EMR."
        azure = "Data Factory, Synapse / Fabric, Databricks, Event Hubs and Storage accounts."
        gcp   = "BigQuery, Cloud Storage, Dataflow, Dataproc and Pub/Sub."
      }
    }
    "applied-ai-engineer" = {
      name     = "Level 6 Applied AI Engineer"
      title    = "Applied AI Engineer"
      level    = "Level 6"
      url      = "https://www.corndel.com/course/level-6-applied-ai-engineer"
      duration = "18 months + 4 months assessment"
      topics   = "Cloud architecture, secure cloud pipelines and storage, Infrastructure-as-Code, CI/CD, containerisation and MLOps, LLM hosting and RAG services. The programme is supported by Microsoft."
      practise_with = {
        aws   = "SageMaker, Bedrock, Lambda, ECS and Terraform/CloudFormation."
        azure = "Azure Machine Learning, Azure OpenAI / AI Foundry, AKS, Container Apps and Bicep/Terraform."
        gcp   = "Vertex AI, Gemini, Cloud Run, GKE and Terraform."
      }
    }
  }
}

variable "runner_uuid" {
  type        = string
  description = "Building block runner that executes the sandbox runs."
  default     = "04c83558-6c0d-462a-ac0c-6a2326565dc2" # meshcloud-hosted Runner (meshStack identity)
}

variable "bbd_tags" {
  type        = map(list(string))
  description = "Tags on the three building block definitions (keys must be tag definitions for meshBuildingBlockDefinition)."
  default = {
    BB_Environment = ["training"]
  }
}

variable "training_payment_method" {
  type = object({
    name            = string
    display_name    = string
    amount          = optional(number)
    expiration_date = optional(string)
    tags            = optional(map(list(string)), {})
  })
  description = "Payment method created in the owning workspace for the sandboxes."
  default = {
    name         = "training"
    display_name = "Training"
    tags = {
      paymentMethodType = ["internal"]
    }
  }
}

variable "payment_method_input_enabled" {
  type        = bool
  description = "Offer the Payment Method input. meshStack requires it on every building block of a version that has it, so switch it off briefly to update or delete building blocks ordered before it existed."
  default     = true
}
