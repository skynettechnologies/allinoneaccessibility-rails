# frozen_string_literal: true

ENV["RAILS_ENV"] = "test"

require "logger"
require "rails"
require "action_controller/railtie"
require "action_view/railtie"
require "allinoneaccessibility"

# The smallest Rails app that mounts the engine
module Dummy
  class Application < ::Rails::Application
    config.load_defaults "#{Rails::VERSION::MAJOR}.#{Rails::VERSION::MINOR}"
    config.root = __dir__
    config.eager_load = false
    config.secret_key_base = "all_in_one_accessibility_test_#{'0' * 40}"
    config.logger = Logger.new(nil)
    config.hosts.clear if config.respond_to?(:hosts)
  end
end

Dummy::Application.initialize!
Dummy::Application.routes.draw do
  mount AllInOneAccessibility::Engine, at: "/aioa"
end

require "rails/test_help"
require "rails/generators/test_case"

module AioaTestSupport
  def setup
    super
    AllInOneAccessibility.reset_config!
  end

  def teardown
    AllInOneAccessibility.reset_config!
    super
  end

  # Run the block as if the app were running in another environment
  def with_rails_env(name)
    previous = Rails.env
    Rails.env = name
    yield
  ensure
    Rails.env = previous
  end
end
