# frozen_string_literal: true

require "test_helper"

class WidgetTest < ActiveSupport::TestCase
  Widget = AllInOneAccessibility::Widget

  test "normalize_domain reduces a URL to its hostname" do
    assert_equal "www.example.com", Widget.normalize_domain("https://www.Example.com/shop?x=1#top")
    assert_equal "www.example.com", Widget.normalize_domain("  www.example.com:8080  ")
    assert_equal "example.com", Widget.normalize_domain("http://user:secret@example.com/")
    assert_equal "example.com", Widget.normalize_domain("example.com.")
    assert_equal "", Widget.normalize_domain(nil)
  end

  test "valid_domain? accepts public hostnames only" do
    assert Widget.valid_domain?("www.example.com")
    assert Widget.valid_domain?("shop.example.co.uk")
    refute Widget.valid_domain?("localhost")
    refute Widget.valid_domain?("127.0.0.1")
    refute Widget.valid_domain?("example")
    refute Widget.valid_domain?("exa mple.com")
    refute Widget.valid_domain?("")
  end

  test "script_src matches the other platform plugins" do
    assert_equal "https://www.skynettechnologies.com/accessibility/js/all-in-one-accessibility-js-widget-minify.js" \
                 "?colorcode=#420083&token=&position=bottom_right",
                 Widget.script_src
  end

  test "script_src uses the EU host and the license key" do
    assert_equal "https://eu.skynettechnologies.com/accessibility/js/all-in-one-accessibility-js-widget-minify.js" \
                 "?colorcode=#420083&token=abc-123&position=bottom_right",
                 Widget.script_src(region: :eu, license_key: "abc-123")
  end

  test "script_src falls back to the global host for an unknown region" do
    assert Widget.script_src(region: :mars).start_with?("https://www.skynettechnologies.com/")
  end
end
