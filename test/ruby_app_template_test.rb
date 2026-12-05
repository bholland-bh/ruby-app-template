# frozen_string_literal: true

require "test_helper"

class RubyAppTemplateTest < Minitest::Test
  def test_run_defaults_to_world
    assert_equal "Hello, world!", RubyAppTemplate.run({})
  end

  def test_run_uses_name_from_env
    assert_equal "Hello, Ada!", RubyAppTemplate.run({ "NAME" => "Ada" })
  end
end
