# frozen_string_literal: true

require "rails"

module AllInOneAccessibility
  # Mount it to serve the settings page (the install generator adds this line):
  #
  #   # config/routes.rb
  #   mount AllInOneAccessibility::Engine, at: "/aioa"
  #
  # The view helper (all_in_one_accessibility_tag) works with or without the mount.
  class Engine < ::Rails::Engine
    isolate_namespace AllInOneAccessibility

    initializer "all_in_one_accessibility.helper" do
      ActiveSupport.on_load(:action_view) { include AllInOneAccessibility::Helper }
    end

    config.after_initialize do
      AllInOneAccessibility.warn_ignored_options(Rails.logger)
    end
  end
end
