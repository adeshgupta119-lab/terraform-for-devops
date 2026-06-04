variable "ssh_key_path" {
  description = "Path to the public SSH key file used by all VM modules. If blank, Terraform resolves HOME or USERPROFILE automatically."
  type        = string
  default     = ""
}
