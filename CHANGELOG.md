# Changelog

All notable changes to the All in One Accessibility® Ruby on Rails gem (`allinoneaccessibility` on RubyGems).

## [1.0.0]

A rewrite. Version 0.0.x (2023) required Rails 4.0 and did not add the widget itself; 1.0.0 adds it with a view helper and comes with a settings page. See **Upgrading from 0.0.x** in the README.

### Changed from 0.0.x

- Requires Rails 6.1 to 8 (0.0.x required Rails 4.0); Rails 4.0 apps keep 0.0.3.
- The widget is added by `<%= all_in_one_accessibility_tag %>` in the layout, set up by `rails generate all_in_one_accessibility:install`. The code is in the `AllInOneAccessibility` module (0.0.x: an empty `AllinOneAccessibility::Rails::Engine`).
- `app/assets/javascripts/allinoneaccessibility.js` is now an empty file. In 0.0.x it was a copy of the Chart.js library, not widget code. It stays so that `//= require allinoneaccessibility` in an app's `application.js` keeps working.
- The gem declares the MIT license (0.0.x had none in its gemspec).

### Added

- **`all_in_one_accessibility_tag` view helper** (alias `aioa_widget_tag`) that adds the widget script, `<script id="aioa-adawidget" src="…">`, found by its id so it is never added twice. The script URL is the same as in the Gatsby, Framer and Strapi plugins (`?colorcode=#420083&token=&position=bottom_right`).
- **`load_strategy` option**: `:idle` (default) adds the widget after the page has loaded, when the browser is idle; `:delay` adds it `delay` ms later (default 5000); `:head` renders a deferred tag in the `<head>`.
- **Turbo (Hotwire) support** (`turbo`, default on): the widget's elements are moved into the new `<body>` on every Turbo Drive visit, stale copies from Turbo's page cache are dropped, and Turbo 8 page refreshes leave the widget alone. While a visitor has an adjustment on (font size, spacing, contrast, …), links and Back / Forward load the next page in full, and turning an adjustment on while viewing a Turbo-rendered page reloads it once, so the widget applies the adjustments to the new content. Visitors with no adjustments on keep Turbo navigation.
- **Content Security Policy nonce** on the helper's tags when the app has a nonce generator.
- **Settings page**, a mountable Rails engine (`mount AllInOneAccessibility::Engine, at: "/aioa"`). It is the same settings page as the Gatsby and Framer plugins, with the same three tabs: **Appearance Design** (color, widget size, position, icon type, icon size), **Paid Features** (mobile position, custom links, widget behavior switches) and **Accessibility Score** (scan results), the free and paid plan banners, validation, the Dashboard button and a light / dark theme. It is a prebuilt static page that calls the Skynet Technologies API from the browser; the engine only serves its files and its `config.json`, with a Content Security Policy that allows only the Skynet Technologies API hosts.
- **Explicit consent before anything is sent.** The first visit to the settings page shows the site's domain and where it came from, the data region and the widget script, and states what **Enable** sends and to whom. A free widget account (`add-user-domain`, platform `Ruby on Rails`) is created only after **Enable**, only when `widget-settings` has no record of the domain, and only once per 10 minutes.
- **Access control for the settings page**: on in development and test only by default (`settings_page`); outside them it also needs `authorize_settings_page`, a block that runs in the settings controller (HTTP basic auth, `current_user&.admin?`, …), and answers `403 Forbidden` without one. `parent_controller` lets the settings controller inherit from the app's `ApplicationController`.
- **`website_url` option**, defaulting to the host of `Rails.application.routes.default_url_options`, then of `config.action_mailer.default_url_options`, then the address the settings page was opened on. URLs are reduced to their hostname; `localhost` and IP addresses are refused.
- **`region` option** (`:global` or `:eu`): serves the widget from `www.skynettechnologies.com` or `eu.skynettechnologies.com`, and is the data region of a new account (`no_required_eu`). No geolocation service is used.
- **`enabled`**, **`license_key`** options.
- **Option checks at boot**: an unknown `region` or `load_strategy`, or a `delay` that is not a number, raises an `ArgumentError`; a `website_url` or `license_key` that can't be used is ignored with a warning (in the log, and on stderr when the log does not reach the console) and listed on the settings page.
- **Install generator**, `rails generate all_in_one_accessibility:install`: creates the initializer, mounts the settings page and adds the helper to `app/views/layouts/application.html.erb` (options `--mount-path`, `--layout`, `--skip-layout`, `--skip-route`).
- Minitest suite for the options, the helper, `config.json`, the settings page's access rules and the generator.
