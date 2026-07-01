variable "display_name" {
  type        = string
  description = "Display name of the Dialogflow CX agent"

  validation {
    condition     = length(trimspace(var.display_name)) > 0
    error_message = "var.display_name must be a non-empty string"
  }
}

variable "location" {
  type        = string
  description = "Location of the CX agent"
  default     = "europe-west2"

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "var.location must be a non-empty string"
  }
}

variable "default_language_code" {
  type        = string
  description = "Default language code for the agent"
  default     = "en"

  validation {
    condition     = length(trimspace(var.default_language_code)) > 0
    error_message = "var.default_language_code must be a non-empty string"
  }
}

variable "time_zone" {
  type        = string
  description = "Time zone of the agent, in IANA format"
  default     = "Europe/London"

  validation {
    condition     = length(trimspace(var.time_zone)) > 0
    error_message = "var.time_zone must be a non-empty string"
  }
}

variable "webhook_uri" {
  type        = string
  description = "URI of the backend webhook fulfillment service"

  validation {
    condition     = length(trimspace(var.webhook_uri)) > 0
    error_message = "var.webhook_uri must be a non-empty string"
  }
}


variable "project" {
  type        = string
  description = "GCP Project"

  validation {
    condition     = length(trimspace(var.project)) > 0
    error_message = "var.project must be a non-empty string"
  }
}
