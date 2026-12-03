# frozen_string_literal: true

module AllInOneAccessibility
  # What the settings page needs to know, served as <mount path>/config.json:
  # the live site's domain (and where it came from) and the gem's options.
  #
  # The domain is the first public hostname of
  #   1. config.website_url
  #   2. Rails.application.routes.default_url_options[:host]
  #   3. config.action_mailer.default_url_options[:host]
  #   4. the host the settings page was opened on (on the live site itself)
  class SiteConfig
    def initialize(config = AllInOneAccessibility.config, request: nil, application: default_application)
      @config = config
      @request = request
      @application = application
    end

    def to_h
      site = website
      {
        platform: Widget::PLATFORM,
        pluginVersion: VERSION,
        website: site[:website],
        websiteSource: site[:source],
        websiteProblem: site[:problem],
        siteUrl: site[:site_url].to_s,
        region: @config.region.to_s,
        loadStrategy: @config.load_strategy.to_s,
        delay: @config.delay,
        scriptSrc: @config.script_src,
        widgetEnabled: @config.enabled?,
        environment: AllInOneAccessibility.environment,
        ignoredOptions: @config.ignored
      }
    end

    # { website:, source:, problem:, site_url: }
    def website
      if @config.website_url
        return { website: @config.website_url, source: "website_url", problem: "", site_url: "" }
      end

      not_public = nil
      configured_hosts.each do |source, value|
        next if value.to_s.strip.empty?

        domain = Widget.normalize_domain(value)
        return { website: domain, source: source, problem: "", site_url: "" } if Widget.valid_domain?(domain)

        not_public ||= { website: "", source: source, problem: "not-public", site_url: value.to_s }
      end

      # The request's host counts only when it is a public domain (the page was opened
      # on the live site); "localhost" on a development server is not a problem to report
      request_host = @request.respond_to?(:host) ? Widget.normalize_domain(@request.host) : ""
      if Widget.valid_domain?(request_host)
        return { website: request_host, source: "request", problem: "", site_url: "" }
      end

      not_public || { website: "", source: "", problem: "missing", site_url: "" }
    end

    private

    def default_application
      defined?(::Rails) && ::Rails.respond_to?(:application) ? ::Rails.application : nil
    end

    def configured_hosts
      return [] unless @application

      hosts = [["default_url_options", host_of(@application.routes.default_url_options)]]
      if @application.config.respond_to?(:action_mailer)
        hosts << ["action_mailer", host_of(@application.config.action_mailer.default_url_options)]
      end
      hosts
    end

    def host_of(options)
      return nil unless options.respond_to?(:[])

      options[:host] || options["host"]
    rescue StandardError
      nil
    end
  end
end
