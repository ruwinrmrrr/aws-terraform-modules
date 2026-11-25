# -------------------------------------------------------------------------------------
#
# Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com). All Rights Reserved.
#
# This software is the property of WSO2 LLC. and its suppliers, if any.
# Dissemination of any information or reproduction of any material contained
# herein in any form is strictly forbidden, unless permitted by WSO2 expressly.
# You may not alter or remove any copyright or other notice from copies of this content.
#
# --------------------------------------------------------------------------------------


variable "name" {
  description = "Name of the component."
  type        = string
}

variable "description" {
  description = "Description of the component."
  type        = string
  default     = null
}

variable "change_description" {
  description = "Description of the changes in this component version."
  type        = string
  default     = null
}

variable "platform" {
  description = "Platform of the component. Valid values are Linux and Windows."
  type        = string
  default     = "Linux"
  validation {
    condition     = contains(["Linux", "Windows"], var.platform)
    error_message = "platform must be one of: Linux, Windows."
  }
}

variable "supported_os_versions" {
  description = "Operating system versions the component supports; null for any."
  type        = list(string)
  default     = null
}

variable "component_version" {
  description = "Semantic version of the component (major.minor.patch). Components are immutable, so any change to data needs a new version."
  type        = string
}

variable "data" {
  description = "Inline YAML document of the component (AWSTOE schema)."
  type        = string
}

variable "kms_key_id" {
  description = "ARN of the KMS key that encrypts the component; null for the AWS owned key."
  type        = string
  default     = null
}

variable "skip_destroy" {
  description = "Keep old component versions in AWS when Terraform replaces or destroys them."
  type        = bool
  default     = false
}

variable "tags" {
  description = "A map of tags to assign to the component."
  type        = map(string)
  default     = {}
}
