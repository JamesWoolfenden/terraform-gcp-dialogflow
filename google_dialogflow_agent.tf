resource "google_dialogflow_agent" "main" {
  display_name          = "${var.display_name}-es"
  default_language_code = var.default_language_code
  time_zone             = var.time_zone
  enable_logging        = true
  project               = var.project
}
