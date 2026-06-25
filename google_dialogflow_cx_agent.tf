resource "google_dialogflow_cx_agent" "main" {
  display_name               = var.display_name
  location                   = var.location
  default_language_code      = var.default_language_code
  time_zone                  = var.time_zone
  enable_stackdriver_logging = true
  enable_spell_correction    = true
}