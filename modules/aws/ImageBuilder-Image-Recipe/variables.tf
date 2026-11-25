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
  description = "Name of the image recipe."
  type        = string
}

variable "description" {
  description = "Description of the image recipe."
  type        = string
  default     = null
}

variable "parent_image" {
  description = "Base image of the recipe: an AMI ID or an Image Builder image ARN (a version wildcard such as x.x.x builds from the latest version)."
  type        = string
}

variable "recipe_version" {
  description = "Semantic version of the image recipe (major.minor.patch). Recipes are immutable, so any change needs a new version."
  type        = string
}

variable "component_arns" {
  description = "Ordered list of component ARNs the recipe runs."
  type        = list(string)
}

variable "block_device_mappings" {
  description = "EBS block device mappings of the image."
  type = list(object({
    device_name           = string
    volume_size           = optional(number)
    volume_type           = optional(string, "gp3")
    delete_on_termination = optional(bool, true)
    encrypted             = optional(bool)
    kms_key_id            = optional(string)
  }))
  default = []
}

variable "working_directory" {
  description = "Working directory used during build and test; null for the service default."
  type        = string
  default     = null
}

variable "user_data_base64" {
  description = "Base64 encoded user data run on the build instance; null for none."
  type        = string
  default     = null
}

variable "uninstall_ssm_agent_after_build" {
  description = "Uninstall the SSM agent after the build; null keeps the service default."
  type        = bool
  default     = null
}

variable "tags" {
  description = "A map of tags to assign to the image recipe."
  type        = map(string)
  default     = {}
}
