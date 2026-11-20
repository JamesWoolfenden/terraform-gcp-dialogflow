output "agent_id" {
  value       = google_dialogflow_cx_agent.main.id
  description = "ID of the Dialogflow CX agent"
}

output "webhook_id" {
  value       = google_dialogflow_cx_webhook.main.id
  description = "ID of the Dialogflow CX webhook, for use in flow and page fulfillments"
}

output "security_settings_id" {
  value       = google_dialogflow_cx_security_settings.main.id
  description = "ID of the Dialogflow CX security settings"
}
