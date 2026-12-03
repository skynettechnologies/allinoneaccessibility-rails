# frozen_string_literal: true

require "json"
require "active_support/core_ext/string/output_safety"

module AllInOneAccessibility
  # View helper that adds the widget. Put it in your layout's <head>:
  #
  #   <%= all_in_one_accessibility_tag %>
  #
  # Depending on config.load_strategy it renders
  #   :idle / :delay  a small inline script that adds the widget script after the page
  #                   has loaded (when the browser is idle, or after config.delay ms)
  #   :head           <script id="aioa-adawidget" src="..." defer>, the earliest load
  #
  # The widget script is found by its id, so it is never added twice. With
  # config.turbo (default) the inline script also keeps the widget on the page across
  # Turbo Drive visits, which replace <body> (where the widget lives), and while a
  # visitor has an adjustment on (font size, ...) it loads pages in full so the widget
  # applies it to the new content.
  #
  # Both tags carry the request's Content Security Policy nonce when the app has a
  # nonce generator (nonce: true, the default). Pass nonce: false to leave it out.
  module Helper
    # The inline loader (lib/all_in_one_accessibility/loader.js), a function expression
    # called with the widget options. Indentation and blank lines are dropped, since it is
    # inlined into every page; line breaks stay.
    LOADER = File.read(File.expand_path("loader.js", __dir__)).gsub(/^[ \t]+/, "").squeeze("\n").strip.freeze

    def all_in_one_accessibility_tag(nonce: true)
      config = AllInOneAccessibility.config
      return "".html_safe unless config.enabled?

      nonce_value = aioa_csp_nonce(nonce)
      src = config.script_src
      head = config.load_strategy == :head

      tags = []
      tags << content_tag(:script, "", id: Widget::SCRIPT_ID, src: src, defer: true, nonce: nonce_value) if head
      # With :head the tag is already there; the loader is only needed for Turbo
      tags << aioa_loader_tag(config, src, nonce_value) unless head && !config.turbo
      safe_join(tags, "\n")
    end
    alias aioa_widget_tag all_in_one_accessibility_tag

    private

    def aioa_loader_tag(config, src, nonce_value)
      options = {
        id: Widget::SCRIPT_ID,
        src: src,
        strategy: config.load_strategy.to_s,
        delay: config.delay,
        turbo: config.turbo ? true : false
      }
      # json_escape: no "</script>", "<!--" or U+2028 can end or break the script
      code = "#{LOADER}(#{ERB::Util.json_escape(JSON.generate(options))});"
      content_tag(:script, code.html_safe, nonce: nonce_value)
    end

    def aioa_csp_nonce(nonce)
      return nonce if nonce.is_a?(String) && !nonce.empty?
      return nil unless nonce == true
      return nil unless respond_to?(:content_security_policy_nonce)

      content_security_policy_nonce
    end
  end
end
