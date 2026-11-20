resource "google_dialogflow_cx_agent" "main" {
  # checkov:skip=CKV2_GCP_30
  display_name            = var.display_name
  location                = var.location
  default_language_code   = var.default_language_code
  time_zone               = var.time_zone
  security_settings       = google_dialogflow_cx_security_settings.main.name
  enable_spell_correction = true

  advanced_settings {
    logging_settings {
      enable_stackdriver_logging = true
    }
  }

  project = var.project
}

resource "google_dialogflow_cx_security_settings" "main" {
  project            = var.project
  display_name       = "${var.display_name}-security-settings"
  redaction_strategy = "REDACT_WITH_SERVICE"
  redaction_scope    = "REDACT_DISK_STORAGE"
  location           = var.location

  retention_window_days = var.retention_window_days
  purge_data_types      = ["DIALOGFLOW_HISTORY"]
}
