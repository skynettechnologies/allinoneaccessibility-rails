# frozen_string_literal: true

require "bundler/gem_tasks"
require "rake/testtask"

Rake::TestTask.new(:test) do |t|
  t.libs << "test"
  t.pattern = "test/**/*_test.rb"
  t.warning = false
end

desc "Build the settings page (settings-app/ -> settings/)"
task :settings do
  sh "npm --prefix settings-app install --no-audit --no-fund"
  sh "npm --prefix settings-app run build"
end

# `rake build` / `rake release` package the built settings page
task build: :settings

task default: :test
