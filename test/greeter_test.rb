# frozen_string_literal: true

require "test_helper"

class GreeterTest < Minitest::Test
  def test_greet_returns_greeting
    assert_equal "Hello, Ada!", RubyAppTemplate::Greeter.greet("Ada")
  end
end
