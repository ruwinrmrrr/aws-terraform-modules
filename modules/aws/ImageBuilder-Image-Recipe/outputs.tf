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


output "arn" {
  description = "ARN of the image recipe version."
  value       = aws_imagebuilder_image_recipe.imagebuilder_image_recipe.arn
}

output "name" {
  description = "Name of the image recipe."
  value       = aws_imagebuilder_image_recipe.imagebuilder_image_recipe.name
}
