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
    condition     = startswith(var.webhook_uri, "https://") && length(trimspace(var.webhook_uri)) > length("https://")
    error_message = "var.webhook_uri must be an https:// URI"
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

variable "webhook_service_agent_auth" {
  type        = string
  description = "Token the Dialogflow service agent sends in the Authorization header of webhook calls: ID_TOKEN, ACCESS_TOKEN or NONE"
  default     = "ID_TOKEN"

  validation {
    condition     = contains(["ID_TOKEN", "ACCESS_TOKEN", "NONE"], var.webhook_service_agent_auth)
    error_message = "var.webhook_service_agent_auth must be one of ID_TOKEN, ACCESS_TOKEN or NONE"
  }
}

variable "retention_window_days" {
  type        = number
  description = "Days to retain conversation data containing sensitive information before it is purged (must be below Dialogflow's 365-day default)"
  default     = 30

  validation {
    condition     = var.retention_window_days >= 1 && var.retention_window_days < 365 && floor(var.retention_window_days) == var.retention_window_days
    error_message = "var.retention_window_days must be a whole number between 1 and 364"
  }
}

variable "create_es_agent" {
  type        = bool
  description = "Create the Dialogflow ES agent alongside the CX agent. ES allows only one agent per project, so set false if the project already has one"
  default     = true
}
