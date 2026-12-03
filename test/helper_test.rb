# frozen_string_literal: true

require "test_helper"

class HelperTest < ActionView::TestCase
  include AioaTestSupport
  include AllInOneAccessibility::Helper

  SRC = "https://www.skynettechnologies.com/accessibility/js/all-in-one-accessibility-js-widget-minify.js" \
        "?colorcode=#420083&token=&position=bottom_right"

  test "idle: one inline loader with the script URL" do
    html = all_in_one_accessibility_tag
    assert html.html_safe?
    assert_equal 1, html.scan("<script").size
    assert_includes html, '"id":"aioa-adawidget"'
    assert_includes html, '"strategy":"idle"'
    assert_includes html, '"turbo":true'
    # json_escape: "&" becomes & inside the script
    assert_includes html, SRC.gsub("&", "\\u0026")
  end

  test "delay passes the milliseconds" do
    AllInOneAccessibility.config.load_strategy = :delay
    AllInOneAccessibility.config.delay = 2500
    html = all_in_one_accessibility_tag
    assert_includes html, '"strategy":"delay"'
    assert_includes html, '"delay":2500'
  end

  test "head: a deferred script tag found by its id, plus the Turbo loader" do
    AllInOneAccessibility.config.load_strategy = :head
    html = all_in_one_accessibility_tag
    assert_includes html, %(<script id="aioa-adawidget" src="#{ERB::Util.html_escape(SRC)}" defer="defer"></script>)
    assert_equal 2, html.scan("<script").size
  end

  test "head without Turbo: only the script tag" do
    AllInOneAccessibility.config.load_strategy = :head
    AllInOneAccessibility.config.turbo = false
    html = all_in_one_accessibility_tag
    assert_equal 1, html.scan("<script").size
    assert_includes html, 'id="aioa-adawidget"'
  end

  test "the EU region changes the host" do
    AllInOneAccessibility.config.region = :eu
    assert_includes all_in_one_accessibility_tag, "https://eu.skynettechnologies.com/accessibility/js/"
  end

  test "disabled: nothing" do
    AllInOneAccessibility.config.enabled = false
    assert_equal "", all_in_one_accessibility_tag
  end

  test "an explicit nonce is added to every tag" do
    AllInOneAccessibility.config.load_strategy = :head
    html = all_in_one_accessibility_tag(nonce: "r4nd0m")
    assert_equal 2, html.scan('nonce="r4nd0m"').size
  end

  test "nonce: false leaves the nonce out" do
    refute_includes all_in_one_accessibility_tag(nonce: false), "nonce="
  end

  test "aioa_widget_tag is an alias" do
    assert_equal all_in_one_accessibility_tag, aioa_widget_tag
  end

  test "the loader can't end its own script element" do
    refute_match(%r{</script|<!--}i, AllInOneAccessibility::Helper::LOADER)
  end
end
