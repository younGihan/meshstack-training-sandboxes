The **AWS Sandbox** gives you your own AWS account for hands-on training. One click creates a project in your workspace, an AWS account in the *Sandbox Landing Zone*, and a budget alert, so you can experiment freely without surprise bills.

## 🎁 What you get

| Resource | Details |
|---|---|
| **meshProject** `<name>-aws-<suffix>` | Holds your sandbox. You are **Project Admin** and can invite fellow trainees. |
| **AWS account** (meshTenant) | A fresh account in the *Sandbox Landing Zone*. Sign in to the AWS Console from the tenant page in meshStack. |
| **AWS Budget Alert** | Created inside the account from the meshStack Hub module `aws/budget-alert`. You get an email at **80 %** of the monthly budget and when spend is **forecast to exceed 100 %**. |

You choose a short sandbox **name** and the **monthly budget in USD** (default 50). Budget alerts go to you unless you enter other email addresses.

## 🎓 Corndel programmes this sandbox supports

The account is a safe place for the cloud labs of these [Corndel](https://www.corndel.com/) apprenticeships:

| Programme | Why AWS fits |
|---|---|
| [Level 5 Data Engineer](https://www.corndel.com/course/level-5-data-engineer) (16 months + 4 months assessment) | Units on cloud computing platforms, ETL across on-premise and cloud environments, Spark and streaming. Practise with S3, Glue, Athena, Kinesis or EMR. |
| [Level 6 Applied AI Engineer](https://www.corndel.com/course/level-6-applied-ai-engineer) (18 months + 4 months assessment) | Cloud architecture, secure cloud pipelines and storage, Infrastructure-as-Code workshops, CI/CD and containerised MLOps, LLM/RAG hosting. Practise with SageMaker, Bedrock, Lambda, ECS and Terraform/CloudFormation. |

> Corndel's course pages describe cloud skills without prescribing a provider. Pick the AWS Sandbox when your employer or cohort works on AWS.

## 🚦 Good to know

- **Sandbox only.** No connection to company networks and no production or personal data. The landing zone's guardrails apply.
- **Cost.** You are responsible for what you start. Stop or delete resources you no longer need; the budget alert warns but does not stop spending.
- **Clean up.** Delete the building block when the course ends. It removes the budget alert, the AWS account and the project. Closing an AWS account may need approval by the platform team.

## 🤝 Shared responsibilities

| Responsibility | Platform team | Trainee |
|---|---|---|
| Provide the AWS account and landing zone guardrails | ✅ | ❌ |
| Set up the budget alert | ✅ | ❌ |
| Build and run course labs in the account | ❌ | ✅ |
| Keep spend within the budget, delete unused resources | ❌ | ✅ |
| Delete the sandbox after the course | ❌ | ✅ |
