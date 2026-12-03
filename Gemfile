# frozen_string_literal: true

source "https://rubygems.org"

gemspec

gem "minitest", ">= 5.0"
gem "rake", ">= 13.0"

# Windows has no zoneinfo files for Active Support's time zones
gem "tzinfo-data", platforms: %i[windows jruby]

# Test against another Rails version: RAILS_VERSION="~> 7.1" bundle update
rails_version = ENV.fetch("RAILS_VERSION", ">= 6.1")
gem "actionpack", rails_version
gem "actionview", rails_version
gem "railties", rails_version
