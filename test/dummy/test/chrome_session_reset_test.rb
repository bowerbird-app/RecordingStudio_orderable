# frozen_string_literal: true

require "test_helper"
require "application_system_test_case"

class ChromeSessionResetTest < ActiveSupport::TestCase
  class Driver
    prepend ApplicationSystemTestCase::ChromeSessionReset

    attr_reader :cleared

    def initialize(error)
      @error = error
      @cleared = nil
    end

    def reset!
      raise @error if @error
    end

    private

    def execute_cdp(command)
      @cleared = command
    end
  end

  test "a wildcard origin rejection clears cookies" do
    driver = Driver.new(Selenium::WebDriver::Error::InvalidArgumentError.new("* is not a valid URL"))

    driver.reset!

    assert_equal "Network.clearBrowserCookies", driver.cleared
  end

  test "another invalid argument still raises" do
    driver = Driver.new(Selenium::WebDriver::Error::InvalidArgumentError.new("window is closed"))

    assert_raises(Selenium::WebDriver::Error::InvalidArgumentError) { driver.reset! }
    assert_nil driver.cleared
  end
end
