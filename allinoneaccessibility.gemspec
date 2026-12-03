# frozen_string_literal: true

require_relative "lib/all_in_one_accessibility/version"

Gem::Specification.new do |spec|
  # The RubyGems name of the All in One Accessibility gem since 0.0.2 (2023). The code is
  # in lib/all_in_one_accessibility (module AllInOneAccessibility); lib/allinoneaccessibility.rb
  # is the entry point Bundler requires.
  spec.name = "allinoneaccessibility"
  spec.version = AllInOneAccessibility::VERSION
  spec.authors = ["Skynet Technologies USA LLC"]
  spec.email = ["hello@skynettechnologies.com"]

  spec.summary = "All in One Accessibility® widget for Ruby on Rails: WCAG 2.0, 2.1, 2.2, ADA and EAA compliance."
  spec.description = <<~DESC
    Adds the All in One Accessibility® website accessibility widget by Skynet Technologies to a Rails app
    with one view helper, and serves a settings page (a mountable Rails engine) to enable the widget for
    your domain and set its color, icon, position and size.
  DESC
  spec.homepage = "https://www.skynettechnologies.com/all-in-one-accessibility"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.7"

  repository = "https://github.com/skynettechnologies/allinoneaccessibility-rails"
  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => repository,
    "changelog_uri" => "#{repository}/blob/main/CHANGELOG.md",
    "bug_tracker_uri" => "#{repository}/issues",
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir[
    "app/**/*",
    "config/**/*",
    "lib/**/*",
    "settings/**/*",
    "CHANGELOG.md",
    "LICENSE",
    "README.md"
  ]
  spec.require_paths = ["lib"]

  spec.add_dependency "actionpack", ">= 6.1", "< 9"
  spec.add_dependency "actionview", ">= 6.1", "< 9"
  spec.add_dependency "railties", ">= 6.1", "< 9"
end
