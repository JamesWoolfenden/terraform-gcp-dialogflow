# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
module "dialogflow" {
  source                = "../../"
  display_name          = "example-agent"
  location              = "europe-west2"
  default_language_code = "en"
  time_zone             = "Europe/London"
  webhook_uri           = "https://example.com/webhook"
  project               = "example-project"
}
