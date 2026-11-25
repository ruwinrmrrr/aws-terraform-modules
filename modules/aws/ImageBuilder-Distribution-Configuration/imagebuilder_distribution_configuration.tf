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


resource "aws_imagebuilder_distribution_configuration" "imagebuilder_distribution_configuration" {
  name        = var.name
  description = var.description
  tags        = var.tags

  dynamic "distribution" {
    for_each = var.distributions
    content {
      region = distribution.value.region

      ami_distribution_configuration {
        name               = distribution.value.ami_name
        description        = distribution.value.ami_description
        kms_key_id         = distribution.value.kms_key_id
        target_account_ids = distribution.value.target_account_ids
        ami_tags           = distribution.value.ami_tags

        dynamic "launch_permission" {
          for_each = length(distribution.value.launch_permission_user_ids) == 0 ? [] : [distribution.value.launch_permission_user_ids]
          content {
            user_ids = launch_permission.value
          }
        }
      }
    }
  }
}
