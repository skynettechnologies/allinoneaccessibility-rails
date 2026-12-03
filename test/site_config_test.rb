# frozen_string_literal: true

require "test_helper"

class SiteConfigTest < ActiveSupport::TestCase
  include AioaTestSupport

  FakeRequest = Struct.new(:host)

  # A stand-in for Rails.application with the given url options
  def fake_app(routes_host: nil, mailer_host: nil)
    routes = Struct.new(:default_url_options).new(routes_host ? { host: routes_host } : {})
    mailer = ActiveSupport::OrderedOptions.new
    mailer.default_url_options = { host: mailer_host } if mailer_host
    config = Object.new
    config.define_singleton_method(:action_mailer) { mailer }
    Struct.new(:routes, :config).new(routes, config)
  end

  def site(request_host: nil, **hosts)
    AllInOneAccessibility::SiteConfig.new(
      AllInOneAccessibility.config,
      request: request_host && FakeRequest.new(request_host),
      application: fake_app(**hosts)
    )
  end

  test "config.website_url comes first" do
    AllInOneAccessibility.config.website_url = "www.example.com"
    result = site(routes_host: "other.example.org").website
    assert_equal({ website: "www.example.com", source: "website_url", problem: "", site_url: "" }, result)
  end

  test "then routes default_url_options" do
    result = site(routes_host: "https://shop.example.org", mailer_host: "mail.example.net").website
    assert_equal "shop.example.org", result[:website]
    assert_equal "default_url_options", result[:source]
  end

  test "then action_mailer default_url_options" do
    result = site(mailer_host: "mail.example.net").website
    assert_equal "mail.example.net", result[:website]
    assert_equal "action_mailer", result[:source]
  end

  test "then the request's host when it is a public domain" do
    result = site(request_host: "www.live-site.com").website
    assert_equal "www.live-site.com", result[:website]
    assert_equal "request", result[:source]
  end

  test "a configured host that is not public is reported" do
    result = site(mailer_host: "localhost", request_host: "localhost").website
    assert_equal({ website: "", source: "action_mailer", problem: "not-public", site_url: "localhost" }, result)
  end

  test "nothing configured on a development server is missing" do
    result = site(request_host: "127.0.0.1").website
    assert_equal({ website: "", source: "", problem: "missing", site_url: "" }, result)
  end

  test "to_h carries the options the settings page shows" do
    AllInOneAccessibility.config.website_url = "www.example.com"
    AllInOneAccessibility.config.region = :eu
    AllInOneAccessibility.config.website_url = "bad host" # ignored, keeps nothing
    hash = site(routes_host: "www.example.com").to_h
    assert_equal "Ruby on Rails", hash[:platform]
    assert_equal AllInOneAccessibility::VERSION, hash[:pluginVersion]
    assert_equal "www.example.com", hash[:website]
    assert_equal "default_url_options", hash[:websiteSource]
    assert_equal "eu", hash[:region]
    assert_equal "idle", hash[:loadStrategy]
    assert_equal AllInOneAccessibility.config.script_src, hash[:scriptSrc]
    assert_equal true, hash[:widgetEnabled]
    assert_equal "test", hash[:environment]
    assert_equal ["website_url"], hash[:ignoredOptions].map { |o| o[:name] }
  end
end
