# The smallest correct call: a Docker repository with immutable tags, bounded retention, deletion
# protection, and nobody granted pull or push.
# A consumer sources the module by tag:
#   source  = "CatylAI/artifact-registry-repo/google"
#   version = "0.2.0"
module "images" {
  source = "../.."

  context = {
    tenant      = "acme"
    environment = "uat"
    component   = "orders"
    repo        = "orders-service"
  }
  name       = "images"
  project_id = "acme-uat"
  location   = "us-east1"
}
