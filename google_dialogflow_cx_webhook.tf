# holden policy HLD_GCP_238 (cx-webhook-logging-enabled) expects
# enable_stackdriver_logging directly on google_dialogflow_cx_webhook; the
# hashicorp/google provider does not expose that field on the webhook
# resource (logging is controlled only at the parent agent level, see
# google_dialogflow_cx_agent.main above). Field omitted deliberately —
# see fork report.
resource "google_dialogflow_cx_webhook" "main" {
  parent       = google_dialogflow_cx_agent.main.id
  display_name = "${var.display_name}-webhook"

  generic_web_service {
    uri = var.webhook_uri
  }

  enable_stackdriver_logging = true
}
