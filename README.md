# terraform-gcp-dialogflow

Terraform module for Dialogflow CX (agent + webhook). Exercises holden's `policies/gcp/dialogflow` policy set.

Note: `policies/gcp/dialogflow/cx-webhook-logging-enabled.yaml` (HLD_GCP_237)
checks for `enable_stackdriver_logging` on `google_dialogflow_cx_webhook`,
but that field only exists on `google_dialogflow_cx_agent` in the provider
schema — looks like a holden policy bug, see the gap log. This module
deliberately uses the classic ES agent policy (HLD_GCP_236,
`google_dialogflow_agent.enable_logging`) only indirectly; the CX agent here
covers HLD_GCP_237.