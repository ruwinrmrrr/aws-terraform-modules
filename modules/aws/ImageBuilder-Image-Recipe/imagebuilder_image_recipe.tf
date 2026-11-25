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


resource "aws_imagebuilder_image_recipe" "imagebuilder_image_recipe" {
  name              = var.name
  description       = var.description
  parent_image      = var.parent_image
  version           = var.recipe_version
  working_directory = var.working_directory
  user_data_base64  = var.user_data_base64
  tags              = var.tags

  dynamic "component" {
    for_each = var.component_arns
    content {
      component_arn = component.value
    }
  }

  dynamic "block_device_mapping" {
    for_each = var.block_device_mappings
    content {
      device_name = block_device_mapping.value.device_name
      ebs {
        volume_size           = block_device_mapping.value.volume_size
        volume_type           = block_device_mapping.value.volume_type
        delete_on_termination = block_device_mapping.value.delete_on_termination
        encrypted             = block_device_mapping.value.encrypted
        kms_key_id            = block_device_mapping.value.kms_key_id
      }
    }
  }

  dynamic "systems_manager_agent" {
    for_each = var.uninstall_ssm_agent_after_build == null ? [] : [var.uninstall_ssm_agent_after_build]
    content {
      uninstall_after_build = systems_manager_agent.value
    }
  }
}
