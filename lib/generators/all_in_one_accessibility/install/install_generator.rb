# frozen_string_literal: true

require "rails/generators"

module AllInOneAccessibility
  module Generators
    # rails generate all_in_one_accessibility:install
    #
    #   config/initializers/all_in_one_accessibility.rb  the options, all commented out
    #   config/routes.rb                                 mount AllInOneAccessibility::Engine, at: "/aioa"
    #   app/views/layouts/application.html.erb           <%= all_in_one_accessibility_tag %> before </head>
    class InstallGenerator < ::Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      desc "Adds the All in One Accessibility widget to your layout, an initializer, " \
           "and the settings page route."

      class_option :mount_path, type: :string, default: "/aioa",
                                desc: "Path of the settings page"
      class_option :layout, type: :string, default: "application",
                            desc: "Layout (app/views/layouts/<layout>.html.erb) to add the widget to"
      class_option :skip_layout, type: :boolean, default: false,
                                 desc: "Do not change the layout"
      class_option :skip_route, type: :boolean, default: false,
                                desc: "Do not mount the settings page"

      def create_initializer
        template "initializer.rb.tt", "config/initializers/all_in_one_accessibility.rb"
      end

      def mount_settings_page
        return if options[:skip_route]

        routes = File.join(destination_root, "config/routes.rb")
        if File.exist?(routes) && File.read(routes).include?("AllInOneAccessibility::Engine")
          say_status :identical, "config/routes.rb (AllInOneAccessibility::Engine is already mounted)", :blue
          return
        end
        route %(mount AllInOneAccessibility::Engine, at: "#{mount_path}")
      end

      def add_widget_to_layout
        return if options[:skip_layout]

        layout = "app/views/layouts/#{options[:layout]}.html.erb"
        path = File.join(destination_root, layout)
        unless File.exist?(path)
          say_status :skip, "#{layout} not found. Add <%= all_in_one_accessibility_tag %> to your layout's <head>.",
                     :yellow
          return
        end

        content = File.read(path)
        if content.include?("all_in_one_accessibility_tag") || content.include?("aioa_widget_tag")
          say_status :identical, "#{layout} (the widget tag is already there)", :blue
        elsif content.match?(%r{</head>}i)
          insert_into_file layout, "    <%= all_in_one_accessibility_tag %>\n", before: %r{^[ \t]*</head>}i
        else
          say_status :skip, "#{layout} has no </head>. Add <%= all_in_one_accessibility_tag %> to its <head>.",
                     :yellow
        end
      end

      def show_next_steps
        say ""
        say "All in One Accessibility is installed."
        say "  1. Start your Rails server and open #{mount_path}/ to enable the widget for your domain"
        say "     and choose its color, icon, position and size."
        say "  2. Set config.website_url in config/initializers/all_in_one_accessibility.rb if your"
        say "     live domain is not in default_url_options."
        say "  3. The settings page is on in development and test only. To use it in production,"
        say "     set config.settings_page and config.authorize_settings_page."
        say ""
      end

      private

      def mount_path
        path = options[:mount_path].to_s.strip.sub(%r{/+\z}, "")
        path = "/#{path}" unless path.start_with?("/")
        path == "/" ? "/aioa" : path
      end
    end
  end
end
