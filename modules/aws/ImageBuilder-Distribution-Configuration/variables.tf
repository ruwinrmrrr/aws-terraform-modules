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
  description = "Name of the distribution configuration."
  type        = string
}

variable "description" {
  description = "Description of the distribution configuration."
  type        = string
  default     = null
}

variable "distributions" {
  description = "One entry per region the AMI is distributed to. ami_name may use Image Builder variables such as {{ imagebuilder:buildDate }}."
  type = list(object({
    region                     = string
    ami_name                   = string
    ami_description            = optional(string)
    kms_key_id                 = optional(string)
    target_account_ids         = optional(list(string))
    launch_permission_user_ids = optional(list(string), [])
    ami_tags                   = optional(map(string), {})
  }))
}

variable "tags" {
  description = "A map of tags to assign to the distribution configuration."
  type        = map(string)
  default     = {}
}
