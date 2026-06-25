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
  description = "Location of the Dialogflow CX agent"
  default     = "europe-west2"
}

variable "default_language_code" {
  type        = string
  description = "Default language code for the agent"
  default     = "en"
}

variable "time_zone" {
  type        = string
  description = "Time zone of the agent, in IANA format"
  default     = "Europe/London"
}

variable "webhook_uri" {
  type        = string
  description = "URI of the backend webhook fulfillment service"

  validation {
    condition     = length(trimspace(var.webhook_uri)) > 0
    error_message = "var.webhook_uri must be a non-empty string"
  }
}