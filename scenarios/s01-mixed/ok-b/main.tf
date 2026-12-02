# With state from an earlier apply, a stage change plans an update, a replace and a create.
terraform {
  required_version = ">= 1.5.0"
}

locals {
  # Base branch: "base". PR branch: "pr".
  stage = "PR10"
}

# Updated in place when stage changes.
resource "terraform_data" "first" {
  input = local.stage
}

# Replaced when stage changes.
resource "terraform_data" "second" {
  input            = local.stage
  triggers_replace = local.stage
}

# New on this branch: created.
resource "terraform_data" "third" {
  input = local.stage
}
