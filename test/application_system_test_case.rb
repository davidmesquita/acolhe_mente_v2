require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :chrome, screen_size: [1400, 1400] do |option|
    option.add_argument("--headless=new")
    option.add_argument("--no-sandbox")
    option.add_argument("--disable-dev-shm-usage")
    option.add_argument("--disable-gpu")
    option.add_argument("--window-size=1400,1400")
  end

  def after_teardown
    super
  rescue Selenium::WebDriver::Error::InvalidArgumentError
    # Ignora erro de CDP no reset da sessão do Chrome headless
  end
end
