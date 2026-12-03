# frozen_string_literal: true

AllInOneAccessibility::Engine.routes.draw do
  root to: "settings#show"
  get "config", to: "settings#site_config", as: :settings_config, defaults: { format: "json" }
  get "*file", to: "settings#asset", as: :settings_asset, format: false
end
