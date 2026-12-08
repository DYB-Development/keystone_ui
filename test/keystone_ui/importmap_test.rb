# frozen_string_literal: true

require "test_helper"

class KeystoneUi::ImportmapTest < Minitest::Test
  ROOT = File.expand_path("../..", __dir__)

  def test_every_controller_has_an_importmap_pin
    pins = File.read(File.join(ROOT, "config/importmap.rb"))
    controllers = Dir.glob(File.join(ROOT, "app/assets/javascripts/keystone_ui/*_controller.js"))
      .map { |file| File.basename(file, ".js") }

    missing = controllers.reject { |name| pins.include?("keystone_ui/#{name}") }

    assert_empty missing, "controllers missing an importmap pin: #{missing.join(", ")}"
  end

  def test_chart_js_is_provided_for_the_line_chart_controller
    pins = File.read(File.join(ROOT, "config/importmap.rb"))

    assert_includes pins, 'pin "chart.js"'
  end

  def test_chart_js_is_not_fetched_by_pages_that_have_no_chart
    pins = File.read(File.join(ROOT, "config/importmap.rb"))

    assert_match(/^pin "chart\.js",.*preload: false/, pins)
  end

  def test_the_page_theme_module_is_pinned
    pins = File.read(File.join(ROOT, "config/importmap.rb"))

    assert_includes pins, 'pin "keystone_ui/page_theme"'
  end

  def test_the_sortable_list_controller_is_registered
    index = File.read(File.join(ROOT, "app/assets/javascripts/keystone_ui/index.js"))

    assert_includes index, 'application.register("sortable-list", SortableListController)'
  end

  def test_the_row_detail_controller_is_registered
    index = File.read(File.join(ROOT, "app/assets/javascripts/keystone_ui/index.js"))

    assert_includes index, 'application.register("row-detail", RowDetailController)'
  end

  def test_the_reading_hold_controller_is_registered
    index = File.read(File.join(ROOT, "app/assets/javascripts/keystone_ui/index.js"))

    assert_includes index, 'application.register("reading-hold", ReadingHoldController)'
  end

  def test_the_step_flow_controller_is_registered
    index = File.read(File.join(ROOT, "app/assets/javascripts/keystone_ui/index.js"))

    assert_includes index, 'application.register("step-flow", StepFlowController)'
  end

  def test_the_step_flow_details_controller_is_registered
    index = File.read(File.join(ROOT, "app/assets/javascripts/keystone_ui/index.js"))

    assert_includes index, 'application.register("step-flow-details", StepFlowDetailsController)'
  end
end
