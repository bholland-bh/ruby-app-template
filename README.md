# ruby-app-template

Template for a plain Ruby application (no Rails), managed with Bundler.

- [Bundler](https://bundler.io/): `Gemfile` and `Gemfile.lock` are committed.
- [RuboCop](https://rubocop.org/) with `rubocop-rspec` and `rubocop-rake`
- [RSpec](https://rspec.info/), with [SimpleCov](https://github.com/simplecov-ruby/simplecov) enforcing 100% line and branch coverage
- [bundler-audit](https://github.com/rubysec/bundler-audit) for known gem vulnerabilities
- [mise](https://mise.jdx.dev/) for tool versions and tasks
- [prek](https://github.com/j178/prek) (or [pre-commit](https://pre-commit.com/)) for checks on commit
- GitHub Actions for lint, tests, audit and repository checks
- [Renovate](https://docs.renovatebot.com/) for dependency updates

## Use this template

1. Click **Use this template** on GitHub, or run `gh repo create <owner>/<name> --template bholland-bh/ruby-app-template`.
2. Replace `RubyAppTemplate` and `ruby_app_template` with your application name: `grep -rIn 'RubyAppTemplate\|ruby_app_template' . --exclude-dir=.git`. Rename `lib/ruby_app_template*` to match.
3. Replace this README.
4. Install the Renovate GitHub App on the new repository.

## Setup

```shell
mise install
mise run install
prek install
```

Without mise, install the Ruby version in `.ruby-version`, then run `bundle install` and `pre-commit install`.

## Common tasks

| Task           | Command          |
| -------------- | ---------------- |
| Run the app    | `bin/app`        |
| Run tests      | `mise run test`  |
| Lint           | `mise run lint`  |
| Run all checks | `mise run check` |
| Audit gems     | `mise run audit` |

Use Bundler (`bundle add`, `bundle update <gem>`) to change dependencies. Do not edit `Gemfile.lock` by hand.
