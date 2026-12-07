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
  default     = 1
  description = "Set to 0 to park the platform at near-zero cost; control plane, DB and data stay."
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
variable "api_allowed_cidrs" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "Who may reach the Kubernetes API endpoint (auth is still OCI IAM)."
}
