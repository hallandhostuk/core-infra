# Outputs are defined on terraform/envs/prod. This file exists so the terraform/
# root is a valid module if someone runs fmt/validate at that level.

output "docs" {
  value = "Use terraform/envs/prod. This directory holds shared versions/variables only."
}
