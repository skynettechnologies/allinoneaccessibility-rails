# frozen_string_literal: true

require "test_helper"

class SettingsControllerTest < ActionDispatch::IntegrationTest
  include AioaTestSupport

  test "the mount path redirects to the trailing slash (relative asset URLs)" do
    get "/aioa"
    assert_response :found
    assert_equal "http://www.example.com/aioa/", response.location
  end

  test "the settings page" do
    get "/aioa/"
    assert_response :success
    assert_equal "text/html", response.media_type
    assert_includes response.body, '<div id="root"></div>'
    assert_includes response.headers["Cache-Control"], "no-store"
    csp = response.headers["Content-Security-Policy"]
    assert_includes csp, "connect-src 'self' https://ada.skynettechnologies.us"
    assert_includes csp, "script-src 'self'"
  end

  test "config.json" do
    AllInOneAccessibility.config.website_url = "https://www.example.com/shop"
    get "/aioa/config.json"
    assert_response :success
    assert_equal "application/json", response.media_type
    json = JSON.parse(response.body)
    assert_equal "Ruby on Rails", json["platform"]
    assert_equal "www.example.com", json["website"]
    assert_equal "website_url", json["websiteSource"]
    assert_equal "global", json["region"]
    assert_equal AllInOneAccessibility.config.script_src, json["scriptSrc"]
  end

  test "config.json on a development server with no domain configured" do
    host! "localhost"
    get "/aioa/config.json"
    json = JSON.parse(response.body)
    assert_equal "", json["website"]
    assert_equal "missing", json["websiteProblem"]
  end

  test "the page's assets" do
    script = Dir[File.join(AllInOneAccessibility::SettingsController::SETTINGS_DIR, "assets", "*.js")].first
    refute_nil script, "build the settings page first: rake settings"
    get "/aioa/assets/#{File.basename(script)}"
    assert_response :success
    assert_match(/javascript/, response.media_type)
    assert_includes response.headers["Cache-Control"], "public"
  end

  test "nothing outside the settings page's folder" do
    get "/aioa/assets/..%2F..%2FGemfile"
    assert_response :not_found
    get "/aioa/missing.js"
    assert_response :not_found
  end

  test "settings_page false turns the page off" do
    AllInOneAccessibility.config.settings_page = false
    get "/aioa/"
    assert_response :not_found
    get "/aioa/config.json"
    assert_response :not_found
  end

  test "outside development and test the page needs authorize_settings_page" do
    AllInOneAccessibility.config.settings_page = true
    with_rails_env("production") do
      get "/aioa/"
      assert_response :forbidden
      assert_includes response.body, "config.authorize_settings_page"
    end
  end

  test "outside development and test the page is off by default" do
    with_rails_env("production") do
      get "/aioa/"
      assert_response :not_found
    end
  end

  test "authorize_settings_page runs in the controller" do
    AllInOneAccessibility.config.settings_page = true
    AllInOneAccessibility.config.authorize_settings_page { request.headers["X-Admin"] == "yes" }
    with_rails_env("production") do
      get "/aioa/"
      assert_response :forbidden
      get "/aioa/", headers: { "X-Admin" => "yes" }
      assert_response :success
    end
  end

  test "authorize_settings_page may take the controller" do
    AllInOneAccessibility.config.authorize_settings_page = ->(controller) { controller.params[:ok] == "1" }
    get "/aioa/?ok=0"
    assert_response :forbidden
    get "/aioa/?ok=1"
    assert_response :success
  end

  test "authorize_settings_page may answer itself (HTTP basic auth)" do
    AllInOneAccessibility.config.authorize_settings_page do
      authenticate_or_request_with_http_basic { |name, password| name == "admin" && password == "secret" }
    end
    get "/aioa/"
    assert_response :unauthorized
    credentials = ActionController::HttpAuthentication::Basic.encode_credentials("admin", "secret")
    get "/aioa/", headers: { "Authorization" => credentials }
    assert_response :success
  end
end
