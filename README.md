# ruby-app-template

Template for a Ruby on Rails application, managed with Bundler.

Quality tooling:

- [Bundler](https://bundler.io/): `Gemfile` and `Gemfile.lock` are committed.
- [RuboCop](https://rubocop.org/) with [rubocop-rails-omakase](https://github.com/rails/rubocop-rails-omakase): `bin/rubocop`
- [Brakeman](https://brakemanscanner.org/): `bin/brakeman`
- [bundler-audit](https://github.com/rubysec/bundler-audit): `bin/bundler-audit`
- [pre-commit](https://pre-commit.com/) (or [prek](https://github.com/j178/prek)): `.pre-commit-config.yaml`

## Use this template

1. Click **Use this template** on GitHub, or run `gh repo create <owner>/<name> --template bholland-bh/ruby-app-template`.
1. Replace `RubyAppTemplate` and `ruby_app_template` with your application name: `grep -rIn 'RubyAppTemplate\|ruby_app_template' . --exclude-dir=.git --exclude-dir=log --exclude-dir=tmp`. The matches are in `config/application.rb`, `config/cable.yml` and `app/views/pwa/manifest.json.erb`.
1. Create your own credentials: `bin/rails credentials:edit`. The template ships without `config/credentials.yml.enc` and `config/master.key`.
1. Replace this README.

## Setup

Requires the Ruby version in `.ruby-version`.

```shell
bin/setup
pre-commit install   # or: prek install
```

## Checks

```shell
bin/rubocop
bin/brakeman --no-pager
bin/bundler-audit
bin/rails test
pre-commit run --all-files
```

Pre-commit runs the same RuboCop and Brakeman binstubs as CI, so a local pass matches the CI result.

## Dependency changes

Use Bundler (`bundle add`, `bundle update <gem>`) and commit `Gemfile.lock`. The `bundler-lock` hook fails when the lockfile is out of sync with the `Gemfile`.

There is no system-test job: the template has no browser tests. Add `test/application_system_test_case.rb` and a `system-test` job (`bin/rails db:test:prepare test:system`) when you need them.
