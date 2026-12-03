# frozen_string_literal: true

module AllInOneAccessibility
  # ---------------------------------------------------------------------------
  # The widget script and the live site's domain.
  # ---------------------------------------------------------------------------
  # Same values and rules as lib/widget.js of the Gatsby plugin.
  #
  # The widget loader reads its own <script> tag (found by the id "aioa-adawidget")
  # and splits its src by hand, so the query string must stay exactly
  #   ?colorcode=#<hex>&token=<license key>&position=<position>
  # in that order, with a literal "#" before the color.
  module Widget
    # Id the widget loader finds its own tag by. Never change it.
    SCRIPT_ID = "aioa-adawidget"

    # Platform sent to Skynet Technologies when a free widget account is created
    PLATFORM = "Ruby on Rails"

    # Widget script host per data region
    REGION_HOSTS = {
      global: "https://www.skynettechnologies.com",
      eu: "https://eu.skynettechnologies.com"
    }.freeze

    SCRIPT_PATH = "/accessibility/js/all-in-one-accessibility-js-widget-minify.js"

    # Values the script URL starts from (same as the other platforms). The widget
    # replaces them with the settings saved on the settings page.
    DEFAULT_COLOR = "420083"
    DEFAULT_POSITION = "bottom_right"

    # Bare public hostname: "www.example.com", "shop.example.co.uk".
    # "localhost" and IP addresses never match: a free widget account is created per
    # domain, with no-reply@<domain> as its contact address.
    DOMAIN_RE = /\A(?=.{3,253}\z)(?:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z]{2,63}\z/.freeze

    # License key sent as the script's token (paid plans that use one)
    LICENSE_KEY_RE = /\A[A-Za-z0-9._~-]{1,200}\z/.freeze

    module_function

    # Reduce a URL to its hostname: "https://www.Example.com/shop" -> "www.example.com"
    def normalize_domain(value)
      value.to_s.strip.downcase
           .sub(%r{\A[a-z][a-z0-9+.-]*://}, "") # scheme
           .sub(%r{[/?#].*\z}m, "")              # path, query, hash
           .sub(/\A[^@]*@/, "")                  # user info
           .sub(/:\d+\z/, "")                    # port
           .gsub(/\A\.+|\.+\z/, "")
    end

    def valid_domain?(domain)
      DOMAIN_RE.match?(domain.to_s)
    end

    # The widget script URL, the same URL the Gatsby, Framer and Strapi plugins use
    def script_src(region: :global, license_key: "")
      host = REGION_HOSTS.fetch(region.to_s.to_sym, REGION_HOSTS[:global])
      "#{host}#{SCRIPT_PATH}?colorcode=##{DEFAULT_COLOR}&token=#{license_key}&position=#{DEFAULT_POSITION}"
    end
  end
end
