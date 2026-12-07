variable "region" {
  type    = string
  default = "ap-mumbai-1"
}
variable "oci_profile" {
  type    = string
  default = "DEFAULT"
}
variable "tenancy_ocid" { type = string }
variable "compartment_ocid" {
  type        = string
  description = "Dedicated compartment for this system (created by bootstrap.sh) - isolates it from other workloads"
}
variable "name" {
  type    = string
  default = "dt-selfcare"
}
variable "kubernetes_version" {
  type    = string
  default = "v1.37.1"
}
variable "node_count" {
  type        = number
  default     = 0
  description = "Paid E5 (amd64) pool, parked at 0 since 2026-12-07: workloads run on the free A1 pool (arm_node_count). Raise it if A1 capacity is ever lost."
}
variable "node_shape" {
  type        = string
  default     = "VM.Standard.E5.Flex"
  description = "A1.Flex (ARM, Always-Free eligible) when capacity allows; E5.Flex (AMD) otherwise"
}
variable "node_ocpus" {
  type    = number
  default = 1
}
variable "node_memory_gb" {
  type    = number
  default = 8
}
variable "arm_node_count" {
  type        = number
  default     = 1
  description = "Always-Free Ampere A1 pool (arm64). Free up to 4 OCPU / 24 GB in total across the tenancy."
}
variable "arm_node_ocpus" {
  type    = number
  default = 2
}
variable "arm_node_memory_gb" {
  type    = number
  default = 12
}
variable "selfcare_enabled" {
  type        = bool
  default     = false
  description = "The self-care app's own resources (streams, raw bucket, image repos, app secrets). Retired on 2026-12-06; set true to redeploy the product. The cluster, network, DB and IAM are always managed."
}
variable "usage_partitions" {
  type        = number
  default     = 4
  description = "Fixed at stream creation (OCI). Sizing: ~1 partition per 1 MB/s compressed ingest."
}
variable "api_allowed_cidrs" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "Who may reach the Kubernetes API endpoint (auth is still OCI IAM)."
}
