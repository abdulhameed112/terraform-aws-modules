# Contributing

Fork the repo, branch from `main`, and open a pull request.

- Run `terraform fmt -recursive` before you push.
- Keep modules usable on their own: variables, outputs, and a `versions.tf`.
- Do not open SSH or app ports to `0.0.0.0/0` by default.
- Small, focused changes are easier to review than a full platform rewrite.
