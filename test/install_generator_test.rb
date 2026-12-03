# frozen_string_literal: true

require "test_helper"
require "generators/all_in_one_accessibility/install/install_generator"

class InstallGeneratorTest < Rails::Generators::TestCase
  tests AllInOneAccessibility::Generators::InstallGenerator
  destination File.expand_path("tmp/generator", __dir__)

  LAYOUT = <<~ERB
    <!DOCTYPE html>
    <html>
      <head>
        <title>App</title>
        <%= csrf_meta_tags %>
      </head>
      <body>
        <%= yield %>
      </body>
    </html>
  ERB

  setup do
    prepare_destination
    write "config/routes.rb", "Rails.application.routes.draw do\nend\n"
    write "app/views/layouts/application.html.erb", LAYOUT
  end

  test "creates the initializer, mounts the engine and adds the tag to the layout" do
    run_generator

    assert_file "config/initializers/all_in_one_accessibility.rb" do |content|
      assert_includes content, "AllInOneAccessibility.configure do |config|"
      assert_includes content, "<%= all_in_one_accessibility_tag %>"
      assert_includes content, "settings\n# page at /aioa/"
    end
    assert_file "config/routes.rb", %r{mount AllInOneAccessibility::Engine, at: "/aioa"}
    assert_file "app/views/layouts/application.html.erb",
                %r{<%= csrf_meta_tags %>\n    <%= all_in_one_accessibility_tag %>\n  </head>}
  end

  test "running it twice changes nothing more" do
    run_generator
    run_generator
    assert_file("config/routes.rb") { |c| assert_equal 1, c.scan("AllInOneAccessibility::Engine").size }
    assert_file("app/views/layouts/application.html.erb") do |c|
      assert_equal 1, c.scan("all_in_one_accessibility_tag").size
    end
  end

  test "--mount-path" do
    run_generator ["--mount-path=admin/accessibility/"]
    assert_file "config/routes.rb", %r{mount AllInOneAccessibility::Engine, at: "/admin/accessibility"}
  end

  test "--skip-layout and --skip-route" do
    run_generator ["--skip-layout", "--skip-route"]
    assert_file("app/views/layouts/application.html.erb") { |c| assert_equal LAYOUT, c }
    assert_file("config/routes.rb") { |c| refute_includes c, "AllInOneAccessibility" }
  end

  test "no layout file: tells you what to add" do
    File.delete(File.join(destination_root, "app/views/layouts/application.html.erb"))
    output = run_generator
    assert_includes output, "Add <%= all_in_one_accessibility_tag %> to your layout"
  end

  private

  def write(path, content)
    full = File.join(destination_root, path)
    FileUtils.mkdir_p(File.dirname(full))
    File.write(full, content)
  end
end
