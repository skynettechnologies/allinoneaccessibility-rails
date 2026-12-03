# frozen_string_literal: true

require "test_helper"

# The RubyGems name is "allinoneaccessibility" (since 0.0.2); the code is AllInOneAccessibility
class PackagingTest < ActiveSupport::TestCase
  ROOT = File.expand_path("..", __dir__)

  def spec
    @spec ||= Gem::Specification.load(File.join(ROOT, "allinoneaccessibility.gemspec"))
  end

  test "the gem name and entry point" do
    assert_equal "allinoneaccessibility", spec.name
    assert_equal AllInOneAccessibility::VERSION, spec.version.to_s
    assert_includes spec.files, "lib/allinoneaccessibility.rb"
    assert require("allinoneaccessibility") == false, "lib/allinoneaccessibility.rb was already loaded by test_helper"
  end

  test "the gem ships the engine, the built settings page and the 0.0.x asset" do
    %w[
      app/controllers/all_in_one_accessibility/settings_controller.rb
      app/assets/javascripts/allinoneaccessibility.js
      config/routes.rb
      lib/all_in_one_accessibility/loader.js
      lib/generators/all_in_one_accessibility/install/templates/initializer.rb.tt
      settings/index.html
      LICENSE
      README.md
      CHANGELOG.md
    ].each { |file| assert_includes spec.files, file }
    assert(spec.files.any? { |file| file.match?(%r{\Asettings/assets/index-\w+\.js\z}) }, "settings page bundle")
    refute(spec.files.any? { |file| file.start_with?("test/", "settings-app/", "vendor/") }, "no sources or tests")
  end

  test "the 0.0.x asset is empty JavaScript (only comments)" do
    code = File.read(File.join(ROOT, "app/assets/javascripts/allinoneaccessibility.js"))
    assert_empty code.lines.map(&:strip).reject { |line| line.empty? || line.start_with?("//") }
    # Sprockets reads "//= ..." style lines in a file's leading comments as directives
    code.each_line { |line| refute_match(/\A\W*=\s*\w/, line, "looks like a Sprockets directive: #{line}") }
  end

  test "metadata RubyGems shows" do
    assert_equal "MIT", spec.license
    assert_equal "true", spec.metadata["rubygems_mfa_required"]
    assert_equal "https://github.com/skynettechnologies/allinoneaccessibility-rails", spec.metadata["source_code_uri"]
  end
end
