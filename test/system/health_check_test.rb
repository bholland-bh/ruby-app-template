require "application_system_test_case"

class HealthCheckSystemTest < ApplicationSystemTestCase
  test "visiting /up renders the health check page" do
    visit rails_health_check_path

    assert_selector "body"
  end
end
