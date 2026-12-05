# frozen_string_literal: true

require_relative "ruby_app_template/greeter"

# Namespace for the application.
module RubyAppTemplate
  # Returns a greeting for the NAME environment variable, or "world".
  def self.run(env = ENV)
    Greeter.greet(env.fetch("NAME", "world"))
  end
end
