variable "cloudflare_api_token" {
  description = "Cloudflare API Token"
  type        = string
  sensitive   = true
}

variable "cloudflare_account_id" {
  description = "Cloudflare Account ID"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "e-stock"
}

variable "domain" {
  description = "Custom domain (optional)"
  type        = string
  default     = ""
}
