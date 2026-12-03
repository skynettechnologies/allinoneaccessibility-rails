# frozen_string_literal: true

module AllInOneAccessibility
  # Serves the settings page: a prebuilt static app (settings/, built from
  # settings-app/) and its config.json. The page talks to Skynet Technologies straight
  # from the browser; this controller sends nothing anywhere and stores nothing.
  #
  #   GET <mount>/             index.html (redirects <mount> to <mount>/ for relative asset URLs)
  #   GET <mount>/config.json  the live site's domain and the gem's options (SiteConfig)
  #   GET <mount>/*file        the page's assets
  #
  # Access: config.settings_page (default: development and test only), and outside
  # development and test, config.authorize_settings_page.
  class SettingsController < AllInOneAccessibility.config.parent_controller.to_s.constantize
    SETTINGS_DIR = File.expand_path("../../../settings", __dir__).freeze
    INDEX = File.join(SETTINGS_DIR, "index.html").freeze

    # Hosts the settings page calls from the browser (see settings-app/src/settings/config.ts)
    API_HOSTS = %w[
      https://ada.skynettechnologies.us
      https://freeada.skynettechnologies.com
      https://skynetaccessibilityscan.com
    ].freeze

    if respond_to?(:content_security_policy)
      content_security_policy do |policy|
        policy.default_src :self
        policy.script_src :self
        policy.style_src :self, :unsafe_inline
        policy.img_src :self, :data, :https
        policy.font_src :self, :data
        policy.connect_src :self, *API_HOSTS
        policy.object_src :none
        policy.base_uri :self
        policy.form_action :self
        policy.frame_ancestors :self
      end
    end

    # Every action is a read-only GET. Forgery protection would also refuse the page's
    # own JavaScript bundle (a non-XHR GET answered with JavaScript).
    skip_forgery_protection if respond_to?(:skip_forgery_protection)

    before_action :aioa_check_access
    before_action :aioa_no_csp_nonce

    def show
      # Inside the engine both /aioa and /aioa/ arrive as "/", so look at the path the
      # app received. The page's asset URLs are relative and need the trailing slash.
      path, query = request.original_fullpath.to_s.split("?", 2)
      unless path.to_s.end_with?("/")
        return redirect_to("#{path}/#{query.to_s.empty? ? '' : "?#{query}"}", status: :found)
      end

      unless File.file?(INDEX)
        return render plain: "The settings page is missing from this install (settings/index.html). " \
                             "Reinstall the allinoneaccessibility gem.", status: :not_found
      end

      aioa_no_store
      send_data File.binread(INDEX), type: "text/html; charset=utf-8", disposition: "inline"
    end

    def site_config
      aioa_no_store
      render json: AllInOneAccessibility::SiteConfig.new(AllInOneAccessibility.config, request: request).to_h
    end

    def asset
      file = params[:file].to_s
      path = File.expand_path(file, SETTINGS_DIR)
      unless path.start_with?("#{SETTINGS_DIR}/") && path != INDEX && File.file?(path)
        return head(:not_found)
      end

      # Built file names carry a content hash
      expires_in(1.year, public: true) if file.start_with?("assets/")
      type = Rack::Mime.mime_type(File.extname(path), "application/octet-stream")
      send_data File.binread(path), type: type, disposition: "inline"
    rescue ArgumentError # a path with a null byte
      head(:not_found)
    end

    private

    def aioa_check_access
      config = AllInOneAccessibility.config
      return head(:not_found) unless config.settings_page_enabled?

      hook = config.authorize_settings_page
      if hook
        allowed = hook.arity.zero? ? instance_exec(&hook) : instance_exec(self, &hook)
        aioa_forbidden("You are not allowed to open the All in One Accessibility settings.") unless performed? || allowed
      elsif !AllInOneAccessibility.local_environment?
        aioa_forbidden(
          "The All in One Accessibility settings page is turned on in the #{AllInOneAccessibility.environment} " \
          "environment, but config.authorize_settings_page is not set. Set it in " \
          "config/initializers/all_in_one_accessibility.rb to say who may open this page."
        )
      end
    end

    def aioa_forbidden(message)
      render plain: message, status: :forbidden
    end

    def aioa_no_store
      response.headers["Cache-Control"] = "no-store"
    end

    # The page has no inline scripts. A nonce in style-src would make browsers ignore
    # 'unsafe-inline', which the page's inline <style> needs.
    def aioa_no_csp_nonce
      return unless request.respond_to?(:content_security_policy_nonce_directives=)

      request.content_security_policy_nonce_directives = []
    end
  end
end
