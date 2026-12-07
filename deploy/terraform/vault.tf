# Vault with a software-protected key (no charge). Secrets generated here are platform-internal;
# third-party secrets (Razorpay, Mistral) are added by scripts/put-secrets.sh so they never touch
# Terraform state.
resource "oci_kms_vault" "main" {
  compartment_id = var.compartment_ocid
  display_name   = "${var.name}-vault"
  vault_type     = "DEFAULT"
}

resource "oci_kms_key" "main" {
  compartment_id      = var.compartment_ocid
  display_name        = "${var.name}-key"
  management_endpoint = oci_kms_vault.main.management_endpoint
  protection_mode     = "SOFTWARE"
  key_shape {
    algorithm = "AES"
    length    = 32
  }
}

locals {
  # Self-care was retired on 2026-12-06; only the DB secrets remain (rockstar-radar and aidlc share dt-selfcare-adb).
  secrets = {
    "db-admin-password" = random_password.db_admin.result
    "db-app-password"   = random_password.db_app.result
    "db-dsn"            = local.adb_tls_low
  }
}
data "oci_identity_tenancy" "this" {
  tenancy_id = var.tenancy_ocid
}

resource "oci_vault_secret" "platform" {
  for_each       = local.secrets
  compartment_id = var.compartment_ocid
  vault_id       = oci_kms_vault.main.id
  key_id         = oci_kms_key.main.id
  secret_name    = "${var.name}-${each.key}"
  secret_content {
    content_type = "BASE64"
    content      = base64encode(each.value)
  }
}
