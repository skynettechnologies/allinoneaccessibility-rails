# All in One Accessibility® – Free ADA Accessibility Widget for Ruby on Rails

This free Ruby on Rails accessibility gem makes your website more usable for people with visual, auditory, motor, or cognitive disabilities. It supports assistive technologies and helps align with WCAG 2.1, 2.2, ADA, EAA, Section 508, France RGAA, California Unruh, European EAA EN 301 549, UK Equality Act, Spain UNE 139803:2012, Australian DDA, Israeli Standard 5568, UAE Disability Act (Federal Law No. 29 of 2006), Saudi Web Accessibility Standards, Qatar National e-Accessibility Policy, Ontario AODA, Canada ACA, German BITV, Brazilian Inclusion Law (LBI 13.146/2015), JIS X 8341 (Japan), Italian Stanca Act, Indian RPwD Act, Switzerland DDA, and other [accessibility standards](https://www.skynettechnologies.com/accessibility-standards).

This lightweight [free ADA accessibility widget](https://www.skynettechnologies.com/free-website-accessibility-widget) quickly adds essential accessibility features that support inclusive browsing and compliance efforts.

## Highlights

- **Free forever:** Essential accessibility features at no cost.
- **Quick setup:** Add the gem, run one generator, and the widget is on every page that uses your layout.
- **Multilingual:** 190+ languages with automatic language detection.
- **Customizable:** Match the widget's colors, size, icon, and position to your site's mobile and desktop designs, from a settings page that the gem mounts in your Rails app.
- **Fast:** The widget loads after your page has loaded, so it does not slow down your Rails app.
- **Works with Hotwire:** The widget stays on the page across Turbo Drive visits.
- **Free support:** Our support team helps with installation and any queries.
- **Easy upgrade:** Upgrade to advanced accessibility anytime and get 100+ features, including screen reader, talk & type, and voice navigation. Try them with a [10-day free trial](https://ada.skynettechnologies.us/trial-subscription).

## What You Get with the Free Widget

- Auto-detect language
- 190+ languages
- Skip to Navigation / Content / Footer
- Content adjustment options
- Visual & color adjustments
- Reading mask
- Widget customization (colors, size, icon, and position)
- Accessibility statement

Explore the [**free accessibility widget features guide**](https://www.skynettechnologies.com/sites/default/files/Free-Accessibility-Widget-Features-Guide.pdf).

## Who Is the Free Widget For?

Businesses, developers, agencies, content teams, ecommerce brands, educational institutions, and public-facing organizations using Ruby on Rails who want to improve WCAG accessibility, usability, and user experience quickly without complex development.

## Why Choose This Free Widget?

- Aligns with global accessibility standards.
- Improves usability for people with visual, cognitive, and motor impairments.
- Works with any Rails app that renders HTML: ERB, Haml or Slim layouts, Hotwire / Turbo, importmap, jsbundling or Webpacker.
- Supports multisite setups for global reach.
- Free support from our team for installation and queries.
- Core features at no cost.

## Free vs Pro

See the full [free widget vs paid app comparison](https://www.skynettechnologies.com/installation-guide/free-vs-paid-accessibility-widget-comparison-video).

## Security and Privacy

- This free accessibility gem follows several data and application security practices, including ISO 9001:2015 & ISO 27001:2022, GDPR, CCPA, COPPA, HIPAA, and SOC 2 Type II.
- Skynet Technologies USA LLC is an organizational member of IAAP and W3C.
- No personal data is intentionally stored by the gem itself. It adds no database tables, models, cookies or background jobs.
- Your Rails server never contacts Skynet Technologies. The widget runs in your visitors' browsers, and the settings page calls Skynet Technologies from your browser, only after you press **Enable** (see [Settings page](#settings-page)).
- The settings page is on in development and test only. In production it stays off until you turn it on **and** say who may open it (see [Settings page in production](#settings-page-in-production)).
- Site owners are responsible for reviewing their own compliance requirements.

## Limitations

- Some advanced features require a commercial subscription and Paid Add-ons.
- The gem improves accessibility and usability but is not a full replacement for manual WCAG remediation.
- API-only Rails apps (`config.api_only = true`) render no HTML layouts, so there is nowhere to add the widget. Add it in the front end that renders your pages instead.

## FAQs

**Does this free accessibility gem support multilingual Rails sites?**

Yes. It supports 190+ languages.

**Which languages do the screen reader, virtual keyboard, and other advanced features support?**

In the paid app, Screen Reader, Talk & Type, and Live Site Translation support 50+ languages; the Virtual Keyboard supports 40+ languages; Voice Navigation and Dictionary Search support 15+ languages. [See language support details](https://www.skynettechnologies.com/all-in-one-accessibility/languages).

**How can I upgrade from the free widget to the paid app?**

Upgrade to a paid subscription with 100+ advanced features. Check out the [upgrade steps](https://www.skynettechnologies.com/blog/upgrade-from-all-in-one-accessibility-free-widget-to-premium-version).

**What additional features are available in the paid version?**

The paid app includes a screen reader, voice navigation, talk & type, virtual keyboard, dictionary search, 12 accessibility profiles tailored for different disability groups, Libras (Brazilian Sign Language), automated compliance accessibility reports, AI-based remediation guidelines, and more. Explore the [paid accessibility app](https://www.skynettechnologies.com/all-in-one-accessibility) and buy now.

**Can I try Pro before buying?**

Yes. Pro comes with a [10-day free trial](https://ada.skynettechnologies.us/trial-subscription) that includes all features.

**Which Rails and Ruby versions are supported?**

Rails 6.1 to 8 on Ruby 2.7 or later. The gem depends only on `railties`, `actionpack` and `actionview`. The test suite runs on Rails 7.1 and 8.1 (Ruby 3.4), and the gem is tested in a Rails 8.1 app with Turbo 8.

**Does it work with Turbo (Hotwire)?**

Yes. Turbo Drive replaces the page's `<body>` on every visit, and the widget lives in `<body>`. The gem's loader moves the widget into the new page before Turbo shows it, so the widget stays on the page, and with Turbo 8 page refreshes (morphing) it keeps the widget out of the morph. The widget applies adjustments such as font size to the elements on the page when it starts, so while a visitor has any adjustment on, links and Back / Forward load the next page in full and the widget applies them to it. Visitors with no adjustments on keep Turbo's fast navigation. See [Turbo](#turbo-hotwire). Turn this off with `config.turbo = false`.

**Does the widget slow down my site?**

By default the widget script is added only after the page has loaded, when the browser is idle, so it does not delay your content. See [`load_strategy`](#options).

## Supported Languages (190+)

English (USA), English (UK), English (Australian), English (Canadian), English (South Africa), Español, Español (Mexicano), Deutsch, عربى, Português, Português (Brazil), 日本語, Français, Italiano, Polski, Pусский, 中文, 中文 (Traditional), עִברִית, Magyar, Slovenčina, Suomenkieli, Türkçe, Ελληνικά, Latinus, Български, Català, Čeština, Dansk, Nederlands, हिंदी, Bahasa Indonesia, 한국인, Lietuvių, Bahasa Melayu, Norsk, Română, Slovenščina, Svenska, แบบไทย, Українська, Việt Nam, বাঙালি, සිංහල, አማርኛ, Hmoob, မြန်မာ, Eesti keel, latviešu, Cрпски, Hrvatski, ქართული, ʻŌlelo Hawaiʻi, Cymraeg, Cebuano, Samoa, Kreyòl ayisyen, Føroyskt, Crnogorski, Azerbaijani, Euskara, Tagalog, Galego, Norsk Bokmål, فارسی, ਪੰਜਾਬੀ, shqiptare, Hայերեն, অসমীয়া, Aymara, Bamanankan, беларускі, bosanski, Corsu, ދިވެހި, Esperanto, Eʋegbe, Frisian, guarani, ગુજરાતી, Hausa, íslenskur, Igbo, Gaeilge, basa jawa, ಕನ್ನಡ, қазақ, ខ្មែរ, Kinyarwanda, Kurdî, Кыргызча, ພາສາລາວ, Lingala, Luganda, lëtzebuergesch, македонски, Malagasy, മലയാളം, Malti, Maori, मराठी, Монгол, नेपाली, Sea, ଓଡିଆ, Afaan Oromoo, پښتو, Runasimi, संस्कृत, Gàidhlig na h-Alba, Sesotho, Shona, سنڌي, Soomaali, basa Sunda, kiswahili, тоҷикӣ, தமிழ், Татар, తెలుగు, ትግሪኛ, Tsonga, Türkmenler, Ride, اردو, ئۇيغۇر, o'zbek, isiXhosa, יידיש, Yoruba, Zulu, भोजपुरी, डोगरी, कोंकणी, Kurdî, Krio, मैथिली, Meiteilon, Mizo tawng, Sepedi, Ilocano, دری

## Prerequisites

- A Rails app that renders HTML pages (Rails 6.1 to 8, Ruby 2.7 or later).
- Your live site's domain, for the settings page: `config.website_url` in the gem's initializer, or the host in `Rails.application.routes.default_url_options` or `config.action_mailer.default_url_options`. All in One Accessibility works per domain, so the settings page manages the widget of that domain. `localhost` and IP addresses can't be used.

## Installation

1. Add the gem to your `Gemfile` and install it:

   ```bash
   bundle add allinoneaccessibility
   ```

   or add `gem "allinoneaccessibility"` to the `Gemfile` and run `bundle install`.

2. Run the install generator:

   ```bash
   bin/rails generate all_in_one_accessibility:install
   ```

   It makes three changes:

   | File | Change |
   | --- | --- |
   | `config/initializers/all_in_one_accessibility.rb` | Every option, commented out (see [Options](#options)) |
   | `config/routes.rb` | `mount AllInOneAccessibility::Engine, at: "/aioa"`, the [settings page](#settings-page) |
   | `app/views/layouts/application.html.erb` | `<%= all_in_one_accessibility_tag %>` just before `</head>` |

   The widget is now on every page that uses that layout. Generator options: `--mount-path=/admin/accessibility`, `--layout=public` (for `app/views/layouts/public.html.erb`), `--skip-layout`, `--skip-route`.

   With a Haml or Slim layout, or more than one layout, add the helper to each layout's `<head>` yourself:

   ```erb
   <%= all_in_one_accessibility_tag %>
   ```

   ```haml
   = all_in_one_accessibility_tag
   ```

3. Set your live domain in `config/initializers/all_in_one_accessibility.rb`, unless it is already the host of `default_url_options`:

   ```ruby
   AllInOneAccessibility.configure do |config|
     config.website_url = "www.example.com"
   end
   ```

4. Start your Rails server (`bin/rails server`) and open the settings page at **`http://localhost:3000/aioa/`**. Press **Enable** to link your domain to its All in One Accessibility account, then configure the widget. See [Settings page](#settings-page).

5. Deploy your app as usual.

Gem name: [`allinoneaccessibility`](https://rubygems.org/gems/allinoneaccessibility). In your code everything is named `all_in_one_accessibility` / `AllInOneAccessibility` (the helper, the generator, the initializer and the engine).

## Upgrading from 0.0.x

Version 1.0.0 is a rewrite. The 0.0.x gem (2023) required Rails 4.0 and did not add the widget itself: it shipped an `allinoneaccessibility.js` asset, and the widget script was pasted into `application.js` by hand.

1. Update the gem (`bundle update allinoneaccessibility`). Version 1.0.0 needs Rails 6.1 or later; Rails 4.0 apps keep 0.0.3.
2. Run `bin/rails generate all_in_one_accessibility:install`.
3. Remove the widget script you pasted into `application.js`, if any; the helper adds it now. The line `//= require allinoneaccessibility` can stay (the asset is now an empty file) or be removed.

Your widget settings (color, icon, position, size) are stored with your domain's account at Skynet Technologies, so they carry over; the [settings page](#settings-page) shows them.

## Options

Set them in `config/initializers/all_in_one_accessibility.rb`:

```ruby
AllInOneAccessibility.configure do |config|
  config.website_url = ENV["AIOA_WEBSITE_URL"]
  config.region = :eu
  config.load_strategy = :idle
  config.enabled = !Rails.env.test?
end
```

| Option | Default | Description |
| --- | --- | --- |
| `website_url` | host of `default_url_options` | Your live site's domain, for example `www.example.com` (a URL is reduced to its hostname). The settings page manages the widget of this domain. Without it the settings page uses the host of `Rails.application.routes.default_url_options`, then of `config.action_mailer.default_url_options`, then the address the settings page was opened on, if that is a public domain. |
| `region` | `:global` | Where the widget is served from and its data kept: `:global` (`www.skynettechnologies.com`) or `:eu` (`eu.skynettechnologies.com`, European Union). Also the data region of a new widget account. |
| `load_strategy` | `:idle` | When the widget loads. `:idle`: after the page has loaded, when the browser is idle. `:delay`: `delay` milliseconds after the page has loaded. `:head`: a deferred `<script>` tag in the `<head>`, the earliest load. |
| `delay` | `5000` | Milliseconds to wait with `load_strategy = :delay` (0 to 60000). |
| `enabled` | `true` | Add the widget in this environment. `true`, `false` or a lambda, for example `!Rails.env.test?`. When `false`, `all_in_one_accessibility_tag` renders nothing. |
| `turbo` | `true` | Keep the widget on the page across Turbo Drive visits (see [Turbo](#turbo-hotwire)). |
| `license_key` | `""` | Sent as the widget script's `token`, only for plans that use a license key. |
| `settings_page` | development and test only | Serve the settings page. `true` or `false`; leave it unset for development and test only. Outside development and test it also needs `authorize_settings_page`. |
| `authorize_settings_page` | none | Who may open the settings page outside development and test: a block that runs in the settings controller and returns `true` to allow the request. See [Settings page in production](#settings-page-in-production). |
| `parent_controller` | `"ActionController::Base"` | The class the settings controller inherits from. Set `"ApplicationController"` to use your app's sign-in helpers (for example Devise's `current_user`) in `authorize_settings_page`. |

An unknown `region` or `load_strategy`, or a `delay` that is not a number, raises an `ArgumentError` when the app boots. A `website_url` or `license_key` that can't be used is ignored with a warning (in the log, and on the terminal while the app boots) and listed on the settings page, so a value read from `ENV` never stops the app from booting.

### The helper

`all_in_one_accessibility_tag` (alias `aioa_widget_tag`) renders, depending on `load_strategy`:

- `:idle` / `:delay`: a small inline `<script>` that adds the widget script after the page has loaded, and keeps the widget across Turbo visits.
- `:head`: `<script id="aioa-adawidget" src="…" defer>`, plus the inline script for Turbo (none with `turbo = false`).

Both carry your [Content Security Policy](#content-security-policy) nonce when your app has a nonce generator. Pass `nonce: false` to leave it out, or `nonce: "…"` to set it yourself.

## Settings page

Configure the widget from the settings page that the gem mounts in your Rails app.

**Path:** `http://localhost:3000/aioa/` (your server's address, and the path of the `mount` line in `config/routes.rb`)

**Steps:**

1. Start your Rails server and open `/aioa/` in your browser.
2. **First visit: Enable.** The page shows your site's domain and where it comes from (`config.website_url` or `default_url_options`), the data region and the widget script, and what **Enable** does. Nothing is sent before you press it. **Enable**:
   - **Sends your site's domain** to `ada.skynettechnologies.us` to look up its All in One Accessibility account, and creates a free widget account only if the domain has none (name: the domain, email: `no-reply@<domain>`). The widget is provisioned per domain, so this is required. No page content, visitor data, user records, or other app data is sent.
   - Changes nothing in your Rails app or its database.
3. Configure options (color, icon type, position, size) on the **Appearance Design** tab. On a paid plan, the **Paid Features** tab adds the mobile position, custom accessibility statement and report-a-problem links, and widget behavior switches, and the **Accessibility Score** tab shows your site's scan results.
4. Click **Save Changes**. It may take a few seconds for changes to appear on your website.

**Save Changes** checks every field first. A custom color, exact position or exact icon size that is missing or out of range (and, on a paid plan, the Paid Features fields) is marked in red with a message under it, and nothing is saved until it is fixed.

Settings are stored with your domain's account at Skynet Technologies, not in your Rails app, so they apply to the live site right away, without a deploy. Later visits to the settings page open the settings directly.

The settings page loads and saves the widget settings of your site's domain with Skynet Technologies (`ada.skynettechnologies.us`, `freeada.skynettechnologies.com`, and `skynetaccessibilityscan.com` for the Accessibility Score tab), straight from your browser. It is a prebuilt page that ships with the gem (no CDN, no asset pipeline needed), served with its own Content Security Policy that allows only those hosts.

**Upgrade to Paid Plan** (on the free plan banner and the locked tabs) opens the trial form with your site's domain filled in.

### Settings page in production

You can manage the widget from development only: the settings are stored with your domain's account, not in your app, so a change made on `localhost` applies to the live site.

To open the settings page on a deployed app as well, turn it on and say who may open it. Without `authorize_settings_page`, the page answers `403 Forbidden` outside development and test.

A password (HTTP basic authentication):

```ruby
AllInOneAccessibility.configure do |config|
  config.settings_page = true
  config.authorize_settings_page do
    password = ENV["AIOA_SETTINGS_PASSWORD"].to_s
    authenticate_or_request_with_http_basic("All in One Accessibility") do |_name, given|
      password.present? && ActiveSupport::SecurityUtils.secure_compare(given, password)
    end
  end
end
```

Your app's own sign-in, for example Devise:

```ruby
AllInOneAccessibility.configure do |config|
  config.settings_page = true
  config.parent_controller = "ApplicationController" # current_user, your before_actions, ...
  config.authorize_settings_page { current_user&.admin? }
end
```

With Devise you can also protect the route itself, and then allow every request that reaches the controller:

```ruby
# config/routes.rb
authenticate :user, ->(user) { user.admin? } do
  mount AllInOneAccessibility::Engine, at: "/aioa"
end

# config/initializers/all_in_one_accessibility.rb
config.settings_page = true
config.authorize_settings_page { true }
```

To remove the settings page altogether, delete the `mount` line, or set `config.settings_page = false`.

## Widget script

The accessibility widget that runs on your site is served by Skynet Technologies. The gem adds this script to every page that renders the helper (global data region; the European Union region uses `eu.skynettechnologies.com`):

```html
<script id="aioa-adawidget" src="https://www.skynettechnologies.com/accessibility/js/all-in-one-accessibility-js-widget-minify.js?colorcode=#420083&token=&position=bottom_right"></script>
```

- **When it loads** depends on [`load_strategy`](#options). With the default `:idle`, the tag is added in the browser after the page has loaded, when the browser is idle.
- **Added once.** The tag is found by its `aioa-adawidget` id, so it is never added twice, also when the helper is in more than one layout or Turbo renders the loader again. Keep the id: the widget finds its own tag by it.
- **Your choice of data region.** The gem does not use any geolocation service. The `region` option decides which server the widget is served from, and is sent once, when a new free widget account is created.
- The widget communicates with `*.skynettechnologies.com` and `*.skynettechnologies.us`, and loads the services listed in [CORS Policy Configuration](#cors-policy-configuration).

### Turbo (Hotwire)

Turbo Drive replaces `<body>` on every visit, and the widget lives in `<body>`. With `config.turbo = true` (the default) the gem's loader:

- moves the widget's elements into the new `<body>` on `turbo:before-render`, at the same place (the skip links stay first), and drops stale copies from Turbo's page cache, so the back button never shows two widgets;
- keeps the widget's elements out of Turbo 8 page refreshes (`turbo:before-morph-element`).

The widget script itself stays in `<head>`, which Turbo keeps, so it runs only once.

**Adjustments (font size, line height, spacing, contrast, …).** The widget applies them when it starts, to the elements on the page at that time, so content that Turbo renders later would not get them. While a visitor has any adjustment on (the widget's icon shows a check mark), the loader:

- lets link clicks load the next page in full (it cancels `turbo:click`), so the widget applies the adjustments to it;
- reloads the page on Back / Forward (Turbo restore visits);
- reloads the page once when the visitor turns an adjustment on while viewing a page that Turbo rendered.

Visitors with no adjustments on keep Turbo Drive navigation as usual. Links that target a Turbo Frame or request a Turbo Stream, and form submissions, still go through Turbo (so a redirect's flash message is not lost); the content they render gets the adjustments on the next full page load.

### Content Security Policy

If your app sends a Content Security Policy (`config/initializers/content_security_policy.rb`), allow the widget's hosts:

```ruby
Rails.application.configure do
  config.content_security_policy do |policy|
    policy.script_src  :self, "https://*.skynettechnologies.com"
    policy.style_src   :self, :unsafe_inline, "https://*.skynettechnologies.com", "https://fonts.googleapis.com"
    policy.connect_src :self, "https://*.skynettechnologies.com", "https://*.skynettechnologies.us"
    policy.img_src     :self, :data, "https://*.skynettechnologies.com"
    policy.font_src    :self, :data, "https://*.skynettechnologies.com", "https://fonts.gstatic.com"
    policy.media_src   :self, :data, :blob # the widget's open / close sounds
  end

  # The helper's inline loader carries this nonce
  config.content_security_policy_nonce_generator = ->(request) { SecureRandom.base64(16) }
  config.content_security_policy_nonce_directives = %w[script-src]
end
```

The settings page sets its own policy and does not need these.

## Demo

See how the widget performs with improved accessibility features:

[![Free accessibility widget demo video](https://img.youtube.com/vi/VMHx30aUnR4/0.jpg)](https://www.youtube.com/watch?v=VMHx30aUnR4)

## CORS Policy Configuration

To avoid CORS policy issues, ensure the following URLs are allowed on your website. Add them to your CORS configuration or trusted domains list.

| **Domain** | **Description** | **Usage** |
| --- | --- | --- |
| https://\*.skynettechnologies.com | Skynet Technologies (Global Domain) | API access and resources |
| https://\*.skynettechnologies.us | Skynet Technologies (US Domain) | API access and resources |
| https://skynetaccessibilityscan.com | SkynetAccessibility Scanner | Accessibility scan results and score |
| https://\*.googleapis.com | Google APIs | Services like Fonts, Translation |
| https://\*.gstatic.com | Fonts APIs | Custom Fonts |
| https://vlibras.gov.br | VLibras – Brazilian Sign Language Service | Sign Language |

**Instructions**

1. Update your server's CORS configuration to include these URLs.
2. Ensure wildcard subdomains (\*) are supported where necessary.
3. Verify functionality by testing requests to these domains.
4. If issues persist, consult the documentation for CORS configuration guidance.

## Development

The gem is plain Ruby with no runtime dependencies beyond Rails. The settings page is a React + Vite app in `settings-app/`, built into `settings/` (which is what the gem ships):

```bash
bundle install
bundle exec rake settings   # installs settings-app's dependencies and builds settings/
bundle exec rake test       # options, helper, settings page and generator (Minitest)
```

`rake build` builds the settings page first. To work on the settings page alone, run `AIOA_WEBSITE=www.example.com npm run dev` in `settings-app/`; it serves a `config.json` like the Rails engine does.

Layout:

| Path | What it is |
| --- | --- |
| `allinoneaccessibility.gemspec`, `lib/allinoneaccessibility.rb` | The gem (RubyGems name `allinoneaccessibility`) and its entry point |
| `lib/all_in_one_accessibility/configuration.rb` | The options and their checks |
| `lib/all_in_one_accessibility/widget.rb` | The widget script URL and domain rules |
| `lib/all_in_one_accessibility/helper.rb`, `loader.js` | `all_in_one_accessibility_tag` and its inline loader |
| `lib/all_in_one_accessibility/engine.rb`, `config/routes.rb` | The mountable engine |
| `app/assets/javascripts/allinoneaccessibility.js` | Empty, keeps the 0.0.x `//= require allinoneaccessibility` line working |
| `app/controllers/all_in_one_accessibility/settings_controller.rb` | Serves the settings page and its `config.json` |
| `lib/all_in_one_accessibility/site_config.rb` | What `config.json` holds |
| `lib/generators/all_in_one_accessibility/install/` | `rails generate all_in_one_accessibility:install` |
| `settings-app/` → `settings/` | Settings page source, and its build |

## Documentation

- [**All in One Accessibility**](https://www.skynettechnologies.com/all-in-one-accessibility)
- [**Free Accessibility Widget Features Guide**](https://www.skynettechnologies.com/sites/default/files/Free-Accessibility-Widget-Features-Guide.pdf)
- [**Free Widget vs Paid App Comparison**](https://www.skynettechnologies.com/installation-guide/free-vs-paid-accessibility-widget-comparison-video)

## Support

**Submit a Support Request**

Visit our [**support page**](https://www.skynettechnologies.com/report-accessibility-problem) and fill out the form. Our team will get back to you as soon as possible.

**Send Us an Email**

Email our support team: [**hello@skynettechnologies.com**](mailto:hello@skynettechnologies.com)

## Accessibility Paid Add-on Services

[**Manual Accessibility Audit**](https://www.skynettechnologies.com/website-accessibility-audit)

- Evaluate your website's accessibility with a [web accessibility consultant](https://www.skynettechnologies.com/web-accessibility-consultant).
- WCAG 2.0 / 2.1 / 2.2 Level AA conformance testing
- Automated, semi-automated, and manual testing
- Simple before-after UI/UX recommendations on how to fix the issues
- Comprehensive audit report

[**Manual Accessibility Remediation**](https://www.skynettechnologies.com/full-website-accessibility-remediation)

Our experts manually fix accessibility issues across your website to meet WCAG standards, improve the experience for people with disabilities, and provide a detailed report of the improvements made.

[**VPAT Report / Accessibility Conformance Report (ACR)**](https://www.skynettechnologies.com/vpat-accessibility-conformance-report)

The Voluntary Product Accessibility Template (VPAT), also known as an Accessibility Conformance Report (ACR), starts with an audit and documents the current accessibility of a website, application, or other digital asset.

## Accessibility Paid Add-ons

A faster, cost-effective way to extend accessibility across your website and documents.

[**SkynetAccessibility Scanner**](https://www.skynettechnologies.com/accessibility-scanning-and-monitoring)

Automatically scan and monitor your website for WCAG and ADA issues, and track compliance progress quickly.

[**SkynetA11y PDF Remediation**](https://www.skynettechnologies.com/pdf-accessibility-remediation)

AI-powered PDF accessibility remediation - upload PDFs, scan website PDFs, and download remediated files.

[**MS Office File Accessibility Checker**](https://www.skynettechnologies.com/file-accessibility-checker)

Microsoft Office files (Word, Excel, PowerPoint) accessible quickly and cost-effectively.

[**Voice Search**](https://www.skynettechnologies.com/voice-enabled-search)

Let visitors search your website using their voice.

[**White Label Accessibility**](https://www.skynettechnologies.com/all-in-one-accessibility/addons#accessibility-widget-add-ons)

Remove the Skynet Technologies logo and all footer links, popups, the "report a problem" link, and more for full white-label control.

[**Instant Live Site Translations**](https://www.skynettechnologies.com/all-in-one-accessibility/addons#accessibility-widget-add-ons)

Translate your website into over 190 languages instantly to enhance accessibility for non-native speakers, individuals with language acquisition difficulties, and those with learning disabilities.

[**Modify Accessibility Menu**](https://www.skynettechnologies.com/all-in-one-accessibility/addons#accessibility-widget-add-ons)

Reorder, remove, and restructure menu buttons to fit users' specific accessibility needs.

## Partnership Opportunities

[**Agency Accessibility Partnership**](https://www.skynettechnologies.com/agency-partners)

Partner with us as an agency to provide comprehensive ADA, EAA, and WCAG accessibility solutions to clients. Get access to exclusive resources, training, and support to implement and manage accessibility features effectively.

[**Affiliate Partnership**](https://www.skynettechnologies.com/affiliate-partner)

Earn commissions by promoting our accessibility solutions and help businesses improve their website accessibility.

For more details, explore [**accessibility partnership opportunities**](https://www.skynettechnologies.com/partner-program).

## Screenshots

![App Screenshot](https://www.skynettechnologies.com/sites/default/files/screenshot-1-free.jpg?v=3)

![App Screenshot](https://www.skynettechnologies.com/sites/default/files/screenshot-2-free.jpg?v=3)

![App Screenshot](https://www.skynettechnologies.com/sites/default/files/screenshot-3-free.jpg?v=3)

![App Screenshot](https://www.skynettechnologies.com/sites/default/files/screenshot-4-free.jpg?v=3)

![App Screenshot](https://www.skynettechnologies.com/sites/default/files/screenshot-5-free.jpg?v=3)

![App Screenshot](https://www.skynettechnologies.com/sites/default/files/screenshot-6-free.jpg?v=3)

![App Screenshot](https://www.skynettechnologies.com/sites/default/files/screenshot-7-free.jpg?v=3)

## Credits

This gem is developed and maintained by [website accessibility remediation company](https://www.skynettechnologies.com/) – Skynet Technologies USA LLC.

## Current Maintainers

- [**Skynet Technologies USA LLC**](https://github.com/skynettechnologies)

---

_README Version: 26.11.28_
