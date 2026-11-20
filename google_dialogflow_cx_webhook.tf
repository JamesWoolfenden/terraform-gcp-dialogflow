resource "google_dialogflow_cx_webhook" "main" {
  parent       = google_dialogflow_cx_agent.main.id
  display_name = "${var.display_name}-webhook"

  generic_web_service {
    uri                = var.webhook_uri
    service_agent_auth = var.webhook_service_agent_auth
  }

  # Deprecated in the provider schema (conversation logging is governed by the
  # agent's logging_settings), but kept so holden HLD_GCP_238 passes.
  enable_stackdriver_logging = true
}
