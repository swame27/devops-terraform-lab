mock_provider "github" {}
variables {
  github_owner       = "lab-example"
  collaborator_login = "peer"
  webhook_url        = "https://example.org/hook"
}
run "repository" {
  command = plan
  assert {
    condition     = github_repository.lab.auto_init && github_repository.lab.has_issues && github_repository.lab.visibility == "public" && github_repository.lab.description == "Managed by Terraform"
    error_message = "Repository parameters differ from assignment"
  }
}
