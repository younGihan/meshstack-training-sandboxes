# meshStack Training Sandboxes (AWS · Azure · GCP)

Workspace-level building blocks for meshStack that give trainees of [Corndel](https://www.corndel.com/) apprenticeships their own cloud sandbox in one click.
One definition exists per Corndel class and cloud (six in total), all tagged `BB_Environment: training`:

| Corndel class | AWS | Azure | GCP |
|---|---|---|---|
| [Level 5 Data Engineer](https://www.corndel.com/course/level-5-data-engineer) | Data Engineer – AWS Sandbox (Level 5) | … – Azure Sandbox (…) | … – GCP Sandbox (…) |
| [Level 6 Applied AI Engineer](https://www.corndel.com/course/level-6-applied-ai-engineer) | Applied AI Engineer – AWS Sandbox (Level 6) | … – Azure Sandbox (…) | … – GCP Sandbox (…) |

Definitions of the same cloud share one OpenTofu module; they differ only in name, description and readme.

| Cloud | Creates | Landing zone | Simple resource inside the tenant |
|---|---|---|---|
| **AWS** | meshProject + AWS account (meshTenant) | `likvid-aws-dev` (clearance `cloud-native`) | AWS Budget Alert (hub module `aws/budget-alert`) |
| **Azure** | meshProject + Azure subscription (meshTenant) | `likvid-azure-sandbox` (clearance `sandbox`) | Azure Subscription Budget Alert (hub module `azure/budget-alert`) |
| **GCP** | meshProject + Google Cloud project (meshTenant) | `likvid-gcp-dev` (clearance `cloud-native`) | GCP Budget Alert (hub module `gcp/budget-alert`) |

Every sandbox project is billed to a payment method the trainee picks when ordering (input type `PAYMENT_METHOD`). `meshstack-integration` creates a **Training** payment method (`training`, tag `paymentMethodType: internal`) in `trainings-worksp` for this; creating it needs meshStack admin rights.

The person who orders a sandbox becomes **Project Admin** of the new project and receives the budget alerts.
The marketplace text trainees see — what they get and the Corndel class it is for — is rendered from `<cloud>-sandbox/README.md.tftpl`
with the class details from `corndel_classes` in `meshstack-integration/variables.tf`. Add a class there to get three more definitions.

## How it works

Each building block follows the composition pattern of the meshStack Hub starter kits (e.g. `modules/aks/starterkit`):
its OpenTofu code uses the `meshcloud/meshstack` provider with the short-lived API key the building block runner injects, and

1. creates a `meshstack_project` with the mandatory project tags,
2. binds the orderer as `Project Admin`,
3. creates a `meshstack_tenant` on the cloud platform in the configured landing zone,
4. orders the existing **Budget Alert** building block definition (from meshStack Hub) on that tenant.

Landing zone policies match project tags against landing zone tags: the project's `environment` must be one of the
landing zone's, and its `LandingZoneClearance` must equal the landing zone's `LandingZoneFamily`. That is why AWS and GCP use
`cloud-native` development landing zones: AWS `sandbox-landing-zone` is tagged `environment: Development` (not a valid project
value), and there is no GCP sandbox landing zone.

No cloud credentials are needed here: tenant replication is done by meshStack, and the budget alert runs with the backplane of its own definition.
Deleting the sandbox building block deletes the budget alert, the tenant and the project.

```
<cloud>-sandbox/
├── README.md.tftpl        marketplace readme template (what trainees get, Corndel class)
└── buildingblock/         OpenTofu module the runner executes
meshstack-integration/     creates the six building block definitions in meshStack
```

## Deploy the definitions

```sh
meshstack login --endpoint https://federation.demo.meshcloud.io
cd meshstack-integration
tofu init
tofu plan  -var repository_url=https://github.com/younGihan/meshstack-training-sandboxes.git -var git_ref=<commit-sha>
tofu apply -var repository_url=https://github.com/younGihan/meshstack-training-sandboxes.git -var git_ref=<commit-sha>
```

Definitions start as drafts (`bbd_draft = true`), orderable only in the owning workspace `trainings-worksp`.
After a successful test order, apply with `-var bbd_draft=false` to release them to the marketplace.

Platform UUIDs, landing zones and Budget Alert definition versions are set in `meshstack-integration/variables.tf` (`clouds`), the Corndel classes in `corndel_classes`.
