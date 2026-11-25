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
  description = "Name of the image pipeline."
  type        = string
}

variable "description" {
  description = "Description of the image pipeline."
  type        = string
  default     = null
}

variable "image_recipe_arn" {
  description = "ARN of the image recipe the pipeline builds."
  type        = string
}

variable "infrastructure_configuration_arn" {
  description = "ARN of the infrastructure configuration of the pipeline."
  type        = string
}

variable "distribution_configuration_arn" {
  description = "ARN of the distribution configuration of the pipeline; null keeps the AMI in the build region only."
  type        = string
  default     = null
}

variable "enhanced_image_metadata_enabled" {
  description = "Collect installed package metadata of the image."
  type        = bool
  default     = true
}

variable "status" {
  description = "Status of the pipeline. Valid values are ENABLED and DISABLED."
  type        = string
  default     = "ENABLED"
  validation {
    condition     = contains(["ENABLED", "DISABLED"], var.status)
    error_message = "status must be one of: ENABLED, DISABLED."
  }
}

variable "image_tests_enabled" {
  description = "Run the test phase of the components after the build."
  type        = bool
  default     = true
}

variable "image_tests_timeout_minutes" {
  description = "Timeout of the image tests in minutes."
  type        = number
  default     = 720
}

variable "schedule_expression" {
  description = "Cron expression of the build schedule; null builds only when started by hand."
  type        = string
  default     = null
}

variable "pipeline_execution_start_condition" {
  description = "When a scheduled build runs. Valid values are EXPRESSION_MATCH_ONLY and EXPRESSION_MATCH_AND_DEPENDENCY_UPDATES_AVAILABLE."
  type        = string
  default     = "EXPRESSION_MATCH_AND_DEPENDENCY_UPDATES_AVAILABLE"
}

variable "schedule_timezone" {
  description = "IANA timezone of the schedule; null for UTC."
  type        = string
  default     = null
}

variable "tags" {
  description = "A map of tags to assign to the image pipeline."
  type        = map(string)
  default     = {}
}
