The **GCP Sandbox** gives you your own Google Cloud project for hands-on training. One click creates a project in your workspace, a Google Cloud project in a development landing zone, and a budget alert, so you can experiment freely without surprise bills.

## 🎁 What you get

| Resource | Details |
|---|---|
| **meshProject** `<name>-gcp-<suffix>` | Holds your sandbox. You are **Project Admin** and can invite fellow trainees. |
| **Google Cloud project** (meshTenant) | A fresh GCP project with billing attached. Open it from the link in the building block or in the [Google Cloud Console](https://console.cloud.google.com). |
| **GCP Budget Alert** | Created for the project from the meshStack Hub module `gcp/budget-alert`. You get an email at **80 %** of the monthly budget (actual spend) and at **100 %** forecasted spend. |

You choose a short sandbox **name** and the **monthly budget in EUR** (default 50). Budget alerts go to you, or to the first address you enter.

## 🎓 Corndel programmes this sandbox supports

The project is a safe place for the cloud labs of these [Corndel](https://www.corndel.com/) apprenticeships:

| Programme | Why GCP fits |
|---|---|
| [Level 5 Data Engineer](https://www.corndel.com/course/level-5-data-engineer) (16 months + 4 months assessment) | Units on cloud computing platforms, ETL across on-premise and cloud environments, data modelling, Spark and streaming. Practise with BigQuery, Cloud Storage, Dataflow, Dataproc and Pub/Sub. |
| [Level 6 Applied AI Engineer](https://www.corndel.com/course/level-6-applied-ai-engineer) (18 months + 4 months assessment) | Cloud architecture, secure cloud pipelines and storage, Infrastructure-as-Code, CI/CD and containerised MLOps, LLM/RAG hosting. Practise with Vertex AI, Gemini, Cloud Run, GKE and Terraform. |

> Corndel's course pages describe cloud skills without prescribing a provider. Pick the GCP Sandbox when your employer or cohort works on Google Cloud.

## 🚦 Good to know

- **Sandbox only.** No connection to company networks and no production or personal data. The landing zone's organization policies apply.
- **Cost.** You are responsible for what you start. Stop or delete resources you no longer need; the budget alert warns but does not stop spending.
- **Clean up.** Delete the building block when the course ends. It removes the budget alert, the Google Cloud project and the project in meshStack.

## 🤝 Shared responsibilities

| Responsibility | Platform team | Trainee |
|---|---|---|
| Provide the Google Cloud project and landing zone guardrails | ✅ | ❌ |
| Set up the budget alert | ✅ | ❌ |
| Build and run course labs in the project | ❌ | ✅ |
| Keep spend within the budget, delete unused resources | ❌ | ✅ |
| Delete the sandbox after the course | ❌ | ✅ |
