# Coding Agent Instructions

Guidance on how to navigate and modify this codebase.

## Code Change Requirements

- Use Bundler for all dependency changes (`bundle add`, `bundle update <gem>`). Do not edit `Gemfile.lock` directly.
- Whenever code is changed:
  - ensure all prek checks pass or are skipped (`prek run --all-files`)
  - Newly added code must keep 100% line and branch coverage (SimpleCov fails the run below that).
- Run all tools through mise (`mise run <task>` or `mise exec -- <command>`) and Ruby gems through Bundler (`bundle exec <command>`).
- Update README.md whenever behaviour or feature changes are introduced.
- Diagnose bugs before patching: reproduce minimally to find the exact cause before changing code.

## Version pins

Tool versions live in `mise.toml` and `mise.lock`. Change a version in `mise.toml`, then run `mise run lock`. Do not use other version managers or version files such as `.ruby-version`.

If the mise version changes, change `min_version` in `mise.toml` and `version` in the `mise-action` steps of `.github/workflows/repo-checks.yaml`.

## Project Structure

- **lib/** - All application code lives here.
- **spec/** - RSpec specs. Files mirror `lib/` and end in `_spec.rb`.
- **bin/** - Executables.
- **Gemfile / Gemfile.lock** - Dependencies
- **mise.toml / mise.lock** - Tool versions and tasks
- **.pre-commit-config.yaml** - Linters and checks run by prek
- **renovate.json** - Dependency update rules

## Code Style

- Follow `.rubocop.yml` (double quotes, `# frozen_string_literal: true` in every file).
- Keep comments to a minimum. Explain unavoidable code smells and temporary version pins only.

## Automated Tests

- Use RSpec with `described_class` and one behaviour per example.
- Do not use monkey patching (`disable_monkey_patching!` is on).
- Skip comments in specs. Describe intent through `describe` and `it` text.
