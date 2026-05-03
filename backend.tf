# Backend is created by modules/s3-backend.
# After first terraform apply, you may migrate state here if required.

# terraform {
#   backend "s3" {
#     bucket         = "final-devops-dmytro-terraform-state"
#     key            = "final-project/terraform.tfstate"
#     region         = "ca-central-1"
#     dynamodb_table = "final-project-terraform-locks"
#     encrypt        = true
#   }
# }