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


resource "aws_imagebuilder_infrastructure_configuration" "imagebuilder_infrastructure_configuration" {
  name                          = var.name
  description                   = var.description
  instance_profile_name         = var.instance_profile_name
  instance_types                = var.instance_types
  subnet_id                     = var.subnet_id
  security_group_ids            = var.security_group_ids
  key_pair                      = var.key_pair
  sns_topic_arn                 = var.sns_topic_arn
  terminate_instance_on_failure = var.terminate_instance_on_failure
  resource_tags                 = var.resource_tags
  tags                          = var.tags

  instance_metadata_options {
    http_tokens                 = var.http_tokens
    http_put_response_hop_limit = var.http_put_response_hop_limit
  }

  dynamic "logging" {
    for_each = var.logs_s3_bucket_name == null ? [] : [var.logs_s3_bucket_name]
    content {
      s3_logs {
        s3_bucket_name = logging.value
        s3_key_prefix  = var.logs_s3_key_prefix
      }
    }
  }
}
