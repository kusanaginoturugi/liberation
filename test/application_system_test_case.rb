require "test_helper"

module ClearChromeStorageWithoutWildcardOrigin
  private
    def execute_cdp(command, params = {})
      return super unless command == "Storage.clearDataForOrigin" && params[:origin] == "*"

      storage_types = params[:storageTypes].to_s.split(",")
      super("Network.clearBrowserCookies") if storage_types.delete("cookies")

      origin = Capybara.current_session.server&.base_url
      return unless origin && storage_types.any?

      super(command, params.merge(origin: origin, storageTypes: storage_types.join(",")))
    end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ClearChromeStorageWithoutWildcardOrigin)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
