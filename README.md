# terraform-gcp-dialogflow

Terraform module for Dialogflow CX (agent + webhook). Exercises holden's `policies/gcp/dialogflow` policy set.

Note: `policies/gcp/dialogflow/cx-webhook-logging-enabled.yaml` (HLD_GCP_237)
checks for `enable_stackdriver_logging` on `google_dialogflow_cx_webhook`,
but that field only exists on `google_dialogflow_cx_agent` in the provider
schema — looks like a holden policy bug, see the gap log. This module
deliberately uses the classic ES agent policy (HLD_GCP_236,
`google_dialogflow_agent.enable_logging`) only indirectly; the CX agent here
covers HLD_GCP_237.


<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang
# apply role
resource "google_project_iam_custom_role" "terraform_pike" {
  project     = "pike-477416"
  role_id     = "terraform_pike"
  title       = "terraform_pike"
  description = "A user with least privileges"
  permissions = [
    "dialogflow.agents.create",
    "dialogflow.agents.delete",
    "dialogflow.agents.get",
    "dialogflow.agents.update",
    "dialogflow.securitySettings.create",
    "dialogflow.securitySettings.delete",
    "dialogflow.securitySettings.get",
    "dialogflow.securitySettings.update",
    "dialogflow.webhooks.create",
    "dialogflow.webhooks.delete",
    "dialogflow.webhooks.get",
    "dialogflow.webhooks.update"
  ]
}

# plan role
resource "google_project_iam_custom_role" "terraform_pike_plan" {
  project     = "pike-477416"
  role_id     = "terraform_pike_plan"
  title       = "terraform_pike_plan"
  description = "A user with least privileges"
  permissions = [
    "dialogflow.agents.get",
    "dialogflow.securitySettings.get",
    "dialogflow.webhooks.get"
  ]
}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->
