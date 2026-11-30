# frozen_string_literal: true

require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1280, 900 ] do |options|
    options.add_argument("--headless=new")
    options.add_argument("--no-sandbox")
    options.add_argument("--disable-dev-shm-usage")
  end
end

# Capybara 3.40 ends a Chrome reset with Storage.clearDataForOrigin origin "*".
# Chrome 158 rejects that origin. The rest of the reset has already run.
class ApplicationSystemTestCase
  module ChromeSessionReset
    def reset!
      super
    rescue Selenium::WebDriver::Error::InvalidArgumentError => error
      raise unless error.message.include?("* is not a valid URL")

      execute_cdp("Network.clearBrowserCookies")
    end
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ApplicationSystemTestCase::ChromeSessionReset)
