# frozen_string_literal: true

module AllInOneAccessibility
  # Options set in config/initializers/all_in_one_accessibility.rb.
  #
  # A region, load strategy or delay that can't be used raises an ArgumentError when
  # the app boots. A website_url or license_key that can't be used is ignored (the
  # default applies), logged as a warning and listed on the settings page, so a
  # value read from ENV never stops the app from booting.
  class Configuration
    REGIONS = %i[global eu].freeze
    LOAD_STRATEGIES = %i[idle delay head].freeze
    DEFAULT_DELAY = 5000
    MAX_DELAY = 60_000

    # Live site's domain ("www.example.com"), nil when not set
    attr_reader :website_url
    # :global or :eu
    attr_reader :region
    # :idle, :delay or :head
    attr_reader :load_strategy
    # Milliseconds to wait with load_strategy :delay
    attr_reader :delay
    # Sent as the widget script's token, "" when not set
    attr_reader :license_key
    # Options that could not be used: [{ name:, value:, reason: }]
    attr_reader :ignored

    # Add the widget in this environment (true, false, or a callable)
    attr_accessor :enabled
    # Keep the widget on the page across Turbo Drive visits
    attr_accessor :turbo
    # Serve the settings page: true, false, or nil for development and test only
    attr_accessor :settings_page
    # Class the settings controller inherits from
    attr_accessor :parent_controller
    attr_writer :authorize_settings_page

    def initialize
      @website_url = nil
      @region = :global
      @load_strategy = :idle
      @delay = DEFAULT_DELAY
      @license_key = ""
      @ignored = []
      @enabled = true
      @turbo = true
      @settings_page = nil
      @parent_controller = "ActionController::Base"
      @authorize_settings_page = nil
    end

    def website_url=(value)
      forget(:website_url)
      @website_url = nil
      return if blank?(value)

      domain = Widget.normalize_domain(value)
      if Widget.valid_domain?(domain)
        @website_url = domain
      else
        ignore(:website_url, value, "expected your live site's domain, for example www.example.com " \
                                    "(localhost and IP addresses can't be used)")
      end
    end

    def region=(value)
      region = symbol(value)
      unless REGIONS.include?(region)
        raise ArgumentError, "AllInOneAccessibility: config.region must be :global or :eu, got #{value.inspect}"
      end

      @region = region
    end

    def load_strategy=(value)
      strategy = symbol(value)
      unless LOAD_STRATEGIES.include?(strategy)
        raise ArgumentError,
              "AllInOneAccessibility: config.load_strategy must be :idle, :delay or :head, got #{value.inspect}"
      end

      @load_strategy = strategy
    end

    def delay=(value)
      number = value.is_a?(Numeric) ? value : Float(value.to_s, exception: false)
      if number.nil? || !number.finite? || number.negative?
        raise ArgumentError,
              "AllInOneAccessibility: config.delay must be a number of milliseconds (0 to #{MAX_DELAY}), " \
              "got #{value.inspect}"
      end

      @delay = [number.round, MAX_DELAY].min
    end

    def license_key=(value)
      forget(:license_key)
      @license_key = ""
      return if blank?(value)

      key = value.to_s.strip
      if Widget::LICENSE_KEY_RE.match?(key)
        @license_key = key
      else
        ignore(:license_key, value, "expected letters, digits, '.', '_', '~' or '-'")
      end
    end

    # Who may open the settings page outside development and test. Runs in the settings
    # controller (so current_user, request, authenticate_or_request_with_http_basic, ...
    # work); a truthy result allows the request.
    #
    #   config.authorize_settings_page { current_user&.admin? }
    #   config.authorize_settings_page = ->(controller) { controller.request.remote_ip == "10.0.0.1" }
    def authorize_settings_page(&block)
      @authorize_settings_page = block if block
      @authorize_settings_page
    end

    def enabled?
      value = enabled.respond_to?(:call) ? enabled.call : enabled
      value ? true : false
    end

    def settings_page_enabled?
      return AllInOneAccessibility.local_environment? if settings_page.nil?

      settings_page ? true : false
    end

    def script_src
      Widget.script_src(region: region, license_key: license_key)
    end

    private

    def symbol(value)
      value.to_s.strip.downcase.to_sym
    end

    def blank?(value)
      value.nil? || value.to_s.strip.empty?
    end

    def ignore(name, value, reason)
      @ignored << { name: name.to_s, value: value.to_s, reason: reason }
    end

    def forget(name)
      @ignored.reject! { |option| option[:name] == name.to_s }
    end
  end
end
