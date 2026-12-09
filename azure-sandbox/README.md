The **Azure Sandbox** gives you your own Azure subscription for hands-on training. One click creates a project in your workspace, a subscription in the *likvid-azure-sandbox* landing zone, and a budget alert, so you can experiment freely without surprise bills.

## 🎁 What you get

| Resource | Details |
|---|---|
| **meshProject** `<name>-azure-<suffix>` | Holds your sandbox. You are **Project Admin** and can invite fellow trainees. |
| **Azure subscription** (meshTenant) | A fresh subscription in the sandbox landing zone. You get Owner-level access through your project role; open it from the link in the building block or in the [Azure Portal](https://portal.azure.com). |
| **Azure Subscription Budget Alert** | Created on the subscription from the meshStack Hub module `azure/budget-alert`. You get an email at **80 %** of the monthly budget and when spend is **forecast to exceed 100 %**. |

You choose a short sandbox **name** and the **monthly budget** in the subscription's billing currency (default 50). Budget alerts go to you unless you enter other email addresses.

## 🎓 Corndel programmes this sandbox supports

The subscription is a safe place for the cloud labs of these [Corndel](https://www.corndel.com/) apprenticeships:

| Programme | Why Azure fits |
|---|---|
| [Level 6 Applied AI Engineer](https://www.corndel.com/course/level-6-applied-ai-engineer) (18 months + 4 months assessment) | The programme is supported by Microsoft. It covers cloud architecture, secure cloud pipelines and storage, Infrastructure-as-Code, CI/CD and containerised MLOps, and LLM/RAG services. Practise with Azure Machine Learning, Azure OpenAI / AI Foundry, AKS, Container Apps and Bicep/Terraform. |
| [Level 5 Data Engineer](https://www.corndel.com/course/level-5-data-engineer) (16 months + 4 months assessment) | Units on cloud computing platforms, ETL across on-premise and cloud environments, Spark and streaming. Practise with Data Factory, Synapse / Fabric, Databricks, Event Hubs and Storage. |

> Corndel's course pages describe cloud skills without prescribing a provider. Pick the Azure Sandbox when your employer or cohort works on Microsoft Azure.

## 🚦 Good to know

- **Sandbox only.** No connection to company networks and no production or personal data. The landing zone's Azure Policies apply.
- **Cost.** You are responsible for what you start. Stop or delete resources you no longer need; the budget alert warns but does not stop spending.
- **Clean up.** Delete the building block when the course ends. It removes the budget alert, the subscription and the project.

## 🤝 Shared responsibilities

| Responsibility | Platform team | Trainee |
|---|---|---|
| Provide the subscription and landing zone guardrails | ✅ | ❌ |
| Set up the budget alert | ✅ | ❌ |
| Build and run course labs in the subscription | ❌ | ✅ |
| Keep spend within the budget, delete unused resources | ❌ | ✅ |
| Delete the sandbox after the course | ❌ | ✅ |
