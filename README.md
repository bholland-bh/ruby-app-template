# ruby-app-template

Template for a plain Ruby application (no Rails), managed with Bundler.

- [Bundler](https://bundler.io/): `Gemfile` and `Gemfile.lock` are committed.
- [RuboCop](https://rubocop.org/) with `rubocop-minitest` and `rubocop-rake`
- [Minitest](https://github.com/minitest/minitest) run by Rake, with [SimpleCov](https://github.com/simplecov-ruby/simplecov) enforcing 100% line and branch coverage
- [bundler-audit](https://github.com/rubysec/bundler-audit) for known gem vulnerabilities
- [pre-commit](https://pre-commit.com/) (or [prek](https://github.com/j178/prek)): `.pre-commit-config.yaml`

## Use this template

1. Click **Use this template** on GitHub, or run `gh repo create <owner>/<name> --template bholland-bh/ruby-app-template`.
1. Replace `RubyAppTemplate` and `ruby_app_template` with your application name: `grep -rIn 'RubyAppTemplate\|ruby_app_template' . --exclude-dir=.git`. Rename `lib/ruby_app_template*` to match.
1. Replace this README.

## Setup

Requires the Ruby version in `.ruby-version`.

```shell
bundle install
pre-commit install   # or: prek install
```

## Checks

```shell
bundle exec rubocop
bundle exec rake test
bundle exec bundler-audit check --update
pre-commit run --all-files
```

Use Bundler (`bundle add`, `bundle update <gem>`) to change dependencies and commit `Gemfile.lock`. The `bundler-lock` hook fails when the lockfile is out of sync with the `Gemfile`.
