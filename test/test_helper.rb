# frozen_string_literal: true

require "simplecov"
SimpleCov.start do
  enable_coverage :branch
  minimum_coverage line: 100, branch: 100
  add_filter "/test/"
end

require "minitest/autorun"
require "ruby_app_template"
