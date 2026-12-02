require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  include ActiveJob::TestHelper
  # Selenium-manager's cached Chrome (no system-wide install needed)
  SELENIUM_CHROME = Dir[File.expand_path("~/.cache/selenium/chrome/linux64/*/chrome")].max

  # WebAuthn needs a DOMAIN origin (IPs are invalid rp_ids)
  Capybara.server_host = "localhost"

  driven_by :selenium, using: :headless_chrome, screen_size: [ 1280, 800 ] do |options|
    options.binary = SELENIUM_CHROME if SELENIUM_CHROME
  end
end

# Chrome 158+ rejects origin "*" in Storage.clearDataForOrigin, which
# Capybara <= 3.40 sends at the end of every session reset!
# (teamcapybara/capybara#2865). Clear cookies globally and storage per
# visited origin instead. Remove once Capybara ships the upstream fix.
module CapybaraChrome158Reset
  private

  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    types = params[:storageTypes] || %w[all]
    super("Network.clearBrowserCookies")
    uri = URI.parse(current_url) rescue nil
    if uri&.host
      port = uri.port && uri.port != uri.default_port ? ":#{uri.port}" : ""
      origin = "#{uri.scheme}://#{uri.host}#{port}"
      super("Storage.clearDataForOrigin", origin:, storageTypes: types)
    end
    nil
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(CapybaraChrome158Reset)
