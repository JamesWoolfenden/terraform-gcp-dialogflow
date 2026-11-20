# Dialogflow ES allows a single agent per project, so this is optional:
# disable it when the project already has an ES agent or when the module is
# instantiated more than once in the same project.
resource "google_dialogflow_agent" "main" {
  count = var.create_es_agent ? 1 : 0

  display_name          = "${var.display_name}-es"
  default_language_code = var.default_language_code
  time_zone             = var.time_zone
  enable_logging        = true
  project               = var.project
}

moved {
  from = google_dialogflow_agent.main
  to   = google_dialogflow_agent.main[0]
}
