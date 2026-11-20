# terraform-gcp-dialogflow

Terraform module for Dialogflow CX (agent + webhook). Exercises holden's `policies/gcp/dialogflow` policy set.

Note: Dialogflow ES allows one agent per project. The ES agent is created by
default; set `create_es_agent = false` when the project already has one or the
module is used more than once in the same project.

The webhook sends a Dialogflow service agent ID token by default
(`webhook_service_agent_auth = "ID_TOKEN"`), so the backend can require an
authenticated invoker. Conversation data is redacted at rest and retained for
`retention_window_days` (default 30).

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
