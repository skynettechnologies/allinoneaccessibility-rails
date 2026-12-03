# frozen_string_literal: true

require "test_helper"

class ConfigurationTest < ActiveSupport::TestCase
  include AioaTestSupport

  def config
    AllInOneAccessibility.config
  end

  test "defaults" do
    assert_nil config.website_url
    assert_equal :global, config.region
    assert_equal :idle, config.load_strategy
    assert_equal 5000, config.delay
    assert_equal "", config.license_key
    assert config.enabled?
    assert config.turbo
    assert_equal "ActionController::Base", config.parent_controller
    assert_empty config.ignored
  end

  test "configure yields the config" do
    AllInOneAccessibility.configure do |c|
      c.website_url = "https://www.example.com/"
      c.region = "eu"
      c.load_strategy = "head"
      c.delay = "1500"
    end
    assert_equal "www.example.com", config.website_url
    assert_equal :eu, config.region
    assert_equal :head, config.load_strategy
    assert_equal 1500, config.delay
  end

  test "an unusable website_url is ignored and listed" do
    config.website_url = "localhost:3000"
    assert_nil config.website_url
    assert_equal [{ name: "website_url", value: "localhost:3000", reason: config.ignored.first[:reason] }], config.ignored

    config.website_url = "www.example.com"
    assert_equal "www.example.com", config.website_url
    assert_empty config.ignored
  end

  test "a blank website_url is not set and not ignored" do
    config.website_url = nil
    config.website_url = "  "
    assert_nil config.website_url
    assert_empty config.ignored
  end

  test "region, load_strategy and delay raise on values that can't be used" do
    assert_raises(ArgumentError) { config.region = :mars }
    assert_raises(ArgumentError) { config.region = nil }
    assert_raises(ArgumentError) { config.load_strategy = :later }
    assert_raises(ArgumentError) { config.delay = -1 }
    assert_raises(ArgumentError) { config.delay = "soon" }
    assert_raises(ArgumentError) { config.delay = Float::INFINITY }
  end

  test "delay is rounded and capped" do
    config.delay = 1234.6
    assert_equal 1235, config.delay
    config.delay = 999_999
    assert_equal 60_000, config.delay
  end

  test "license_key is checked" do
    config.license_key = " key_1.2~3 "
    assert_equal "key_1.2~3", config.license_key
    config.license_key = "bad key&x=1"
    assert_equal "", config.license_key
    assert_equal "license_key", config.ignored.first[:name]
  end

  test "enabled may be a callable" do
    config.enabled = -> { false }
    refute config.enabled?
    config.enabled = nil
    refute config.enabled?
  end

  test "settings page defaults to development and test only" do
    assert config.settings_page_enabled?
    with_rails_env("development") { assert config.settings_page_enabled? }
    with_rails_env("production") { refute config.settings_page_enabled? }
    config.settings_page = true
    with_rails_env("production") { assert config.settings_page_enabled? }
    config.settings_page = false
    refute config.settings_page_enabled?
  end

  test "authorize_settings_page takes a block or a callable" do
    config.authorize_settings_page { true }
    assert_kind_of Proc, config.authorize_settings_page
    hook = ->(_controller) { true }
    config.authorize_settings_page = hook
    assert_same hook, config.authorize_settings_page
  end

  test "ignored options are logged, and printed on stderr when the log is a file" do
    config.website_url = "localhost"
    log = StringIO.new
    messages = nil
    assert_output(nil, /Ignoring config.website_url "localhost"/) do
      messages = AllInOneAccessibility.warn_ignored_options(Logger.new(log))
    end
    assert_equal 1, messages.size
    assert_includes log.string, 'Ignoring config.website_url "localhost"'
  end

  test "ignored options are not printed twice when the log goes to the console" do
    config.license_key = "bad key"
    assert_output(nil, "") do
      AllInOneAccessibility.warn_ignored_options(Logger.new($stdout))
    end
  end

  test "nothing to warn about with usable options" do
    assert_output(nil, "") { assert_empty AllInOneAccessibility.warn_ignored_options(Logger.new(StringIO.new)) }
  end

  test "script_src follows region and license key" do
    config.region = :eu
    config.license_key = "abc"
    assert_equal AllInOneAccessibility::Widget.script_src(region: :eu, license_key: "abc"), config.script_src
  end
end
