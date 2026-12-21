module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=v1.0.1"

  name        = "amber-json-escape"
  description = "JSON string escaping for Amber"
  required_checks = [
    "actionlint",
    "amber",
    "no-long-comments",
    "repository-only",
    "rumdl",
    "semantic-pull-request",
    "taplo",
    "typos",
    "yamllint",
    "zizmor",
  ]
  github_actions = var.github_actions
}

import {
  id = "amber-json-escape"
  to = module.repo.github_repository.this
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "amber-json-escape"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
import {
  id = "amber-json-escape:30169047"
  to = module.repo.github_repository_ruleset.default
}
