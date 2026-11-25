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
  description = "Name of the infrastructure configuration."
  type        = string
}

variable "description" {
  description = "Description of the infrastructure configuration."
  type        = string
  default     = null
}

variable "instance_profile_name" {
  description = "Name of the IAM instance profile of the build and test instances."
  type        = string
}

variable "instance_types" {
  description = "Instance types of the build and test instances."
  type        = list(string)
}

variable "subnet_id" {
  description = "Subnet the build and test instances launch into."
  type        = string
}

variable "security_group_ids" {
  description = "Security groups of the build and test instances."
  type        = list(string)
}

variable "key_pair" {
  description = "EC2 key pair of the build and test instances; null for none."
  type        = string
  default     = null
}

variable "sns_topic_arn" {
  description = "SNS topic notified of build status changes; null for none."
  type        = string
  default     = null
}

variable "terminate_instance_on_failure" {
  description = "Terminate the build instance when a build fails."
  type        = bool
  default     = true
}

variable "http_tokens" {
  description = "IMDS token setting of the build and test instances. Valid values are required and optional."
  type        = string
  default     = "required"
  validation {
    condition     = contains(["required", "optional"], var.http_tokens)
    error_message = "http_tokens must be one of: required, optional."
  }
}

variable "http_put_response_hop_limit" {
  description = "IMDS PUT response hop limit of the build and test instances."
  type        = number
  default     = 1
}

variable "logs_s3_bucket_name" {
  description = "S3 bucket for build logs; null for none."
  type        = string
  default     = null
}

variable "logs_s3_key_prefix" {
  description = "S3 key prefix for build logs."
  type        = string
  default     = null
}

variable "resource_tags" {
  description = "Tags applied to the build and test instances."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "A map of tags to assign to the infrastructure configuration."
  type        = map(string)
  default     = {}
}
