# frozen_string_literal: true

require "all_in_one_accessibility/version"
require "all_in_one_accessibility/widget"
require "all_in_one_accessibility/configuration"
require "all_in_one_accessibility/site_config"
require "all_in_one_accessibility/helper"

# All in One Accessibility® widget for Ruby on Rails, by Skynet Technologies USA LLC.
#
#   AllInOneAccessibility.configure do |config|
#     config.website_url = "www.example.com"
#     config.region = :eu
#   end
module AllInOneAccessibility
  LOCAL_ENVIRONMENTS = %w[development test].freeze

  class << self
    def config
      @config ||= Configuration.new
    end
    alias configuration config

    def configure
      yield config
      config
    end

    # Back to the defaults (used by the test suite)
    def reset_config!
      @config = Configuration.new
    end

    # Rails.env, or RAILS_ENV / RACK_ENV outside a Rails app
    def environment
      if defined?(::Rails) && ::Rails.respond_to?(:env) && ::Rails.env
        ::Rails.env.to_s
      else
        ENV["RAILS_ENV"] || ENV["RACK_ENV"] || "development"
      end
    end

    # Development and test: the settings page is on by default and needs no authorization
    def local_environment?
      LOCAL_ENVIRONMENTS.include?(environment)
    end

    # Warn about the options that could not be used (run once the app has booted). They go
    # to the log, and also to stderr when the log does not reach the console (during boot,
    # `rails server` in development only writes the log file), so they are seen.
    # Returns the messages.
    def warn_ignored_options(logger = nil)
      to_console = logger && defined?(ActiveSupport::Logger) &&
                   ActiveSupport::Logger.logger_outputs_to?(logger, $stdout, $stderr, STDOUT, STDERR)
      config.ignored.map do |option|
        message = "[all_in_one_accessibility] Ignoring config.#{option[:name]} #{option[:value].inspect}: " \
                  "#{option[:reason]}."
        logger&.warn(message)
        Kernel.warn(message) unless to_console
        message
      end
    end
  end
end

require "all_in_one_accessibility/engine"
