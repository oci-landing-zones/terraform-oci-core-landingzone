# Copyright (c) 2023, 2025, Oracle and/or its affiliates.
# Licensed under the Universal Permissive License v 1.0 as shown at https://oss.oracle.com/licenses/upl/

variable "tenancy_ocid" {}
variable "user_ocid" {
  default = ""
}
variable "fingerprint" {
  default = ""
}
variable "private_key_path" {
  default = ""
}
variable "private_key_password" {
  default = ""
}
# ------------------------------------------------------
# ----- General
#-------------------------------------------------------
variable "is_free_tenancy" {
  description = "Whether the tenancy is free tier. It sets the Landing Zone to not deploy Cloud Guard and Security Zones, as these services are not available in free tier tenancies. Notice that a landing zone deployment without Cloud Guard (or a similar Cloud Security Posture Monitoring tool) is by definition not compliant with CIS (Center for Internet Security) Benchmark Foundations for OCI. For enabling Cloud Guard and Security Zones in Core Landing Zone, please upgrade your tenancy to a Pay As You Go (PAYG) or enterprise account."
  type        = bool
  default     = false
}
variable "region" {
  description = "The region where resources are deployed."
  type        = string
}
variable "service_label" {
  description = "A unique label that gets prepended to all resources deployed by the Landing Zone. Max length: 15 characters."
  validation {
    condition     = length(regexall("^[A-Za-z][A-Za-z0-9]{1,14}$", var.service_label)) > 0
    error_message = "VALIDATION FAILURE: Validation failed for service_label: value is required and must contain alphanumeric characters only, starting with a letter up to a maximum of 15 characters."
  }
}
variable "cis_level" {
  description = "Determines CIS OCI Benchmark Level to apply on Landing Zone managed resources. Level 1 is be practical and prudent. Level 2 is intended for environments where security is more critical than manageability and usability. Level 2 drives the creation of an OCI Vault, buckets encryption with a customer managed key, write logs for buckets and the usage of specific policies in Security Zones."
  type        = string
  default     = "1"
}
variable "extend_landing_zone_to_new_region" {
  description = "Whether Landing Zone is being extended to another region. When set to true, compartments, groups, policies and resources at the home region are not provisioned. Use this when you want to provision a Landing Zone in a new region, but reuse existing Landing Zone resources in the home region."
  default     = false
  type        = bool
}
variable "customize_iam" {
  description = "Whether Landing Zone IAM settings are to be customized. Customizable options are compartments, identity domains, groups, dynamic groups and policies. Applicable to RMS deployments only, used for UI displaying."
  type        = bool
  default     = false
}
variable "display_ai_infra_settings" {
  description = "Whether to display available options for enabling infrastructure resources for OCI managed AI services. Applicable to RMS deployments only, used for UI displaying."
  type        = bool
  default     = false
}
variable "define_net" {
  description = "Whether networking is defined as part of this Landing Zone. By default, no networking resources are created."
  type        = bool
  default     = false
}
variable "enable_zpr" {
  default     = false
  description = "Whether to enable ZPR service."
  type        = bool
}
variable "zpr_namespace_name" {
  description = "ZPR namespace name."
  type        = string
  default     = null
}
variable "display_output" {
  description = "Whether to display a concise set of select resource outputs with their OCIDs and names."
  type        = bool
  default     = true
}
variable "display_security_logging_governance_settings" {
  description = "When true, allows for enabling/configuring settings for some OCI Security, Logging and Governance services. Applicable to RMS deployments only, used for UI displaying."
  type        = bool
  default     = false
}
variable "lz_provenant_prefix" {
  description = "The provenant landing zone prefix or code that identifies the client of this Landing Zone. This information goes into a freeform tag applied to all deployed resources."
  type        = string
  default     = "core"
  validation {
    condition     = length(regexall("^[A-Za-z][A-Za-z0-9]{1,4}$", var.lz_provenant_prefix)) > 0
    error_message = "VALIDATION FAILURE: Validation failed for lz_provenant_prefix: value must contain alphanumeric characters only, starting with a letter up to a maximum of 5 characters."
  }
}
variable "lz_provenant_version" {
  description = "The provenant landing zone version. This information goes into a freeform tag applied to all deployed resources."
  type        = string
  default     = null
}

variable "lz_provenant_label" {
  description = "Human-readable label used in resource descriptions."
  type        = string
  default     = "Core Landing Zone"
}

# Whether Core Landing Zone compartments should be physically deleted.
variable "enable_cmp_delete" {
  description = "Whether Core Landing Zone compartments should be physically deleted when destroyed. Defaults to false for safety."
  type        = bool
  default     = false
}
