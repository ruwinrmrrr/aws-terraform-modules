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


resource "aws_imagebuilder_component" "imagebuilder_component" {
  name                  = var.name
  description           = var.description
  change_description    = var.change_description
  platform              = var.platform
  supported_os_versions = var.supported_os_versions
  version               = var.component_version
  data                  = var.data
  kms_key_id            = var.kms_key_id
  skip_destroy          = var.skip_destroy
  tags                  = var.tags
}
