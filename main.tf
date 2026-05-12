terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
  required_version = ">= 1.6.0"
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

resource "cloudflare_d1_database" "database" {
  account_id = var.cloudflare_account_id
  name       = "${var.project_name}-db"
}

resource "cloudflare_pages_project" "frontend" {
  account_id        = var.cloudflare_account_id
  name              = "${var.project_name}-frontend"
  production_branch = "main"

  build_config {
    build_command   = ""
    destination_dir = "frontend"
    root_dir        = ""
  }
}

output "d1_database_id" {
  description = "ID de la base de datos D1"
  value       = cloudflare_d1_database.database.id
}

output "frontend_url" {
  description = "URL del proyecto de Pages"
  value       = cloudflare_pages_project.frontend.subdomain
}
