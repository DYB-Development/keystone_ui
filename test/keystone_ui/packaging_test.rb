# frozen_string_literal: true

require "test_helper"
require "rubygems"

class KeystoneUi::PackagingTest < Minitest::Test
  ROOT = File.expand_path("../..", __dir__)

  def test_packaged_files_include_the_importmap_the_engine_pins
    assert_includes packaged_files, "config/importmap.rb"
  end

  def test_packaged_files_include_the_committed_locals
    assert_includes packaged_files, "the_local/agents/keystone_ui-develop.md"
  end

  def test_packaged_files_include_the_license_the_gemspec_declares
    assert_includes packaged_files, "MIT-LICENSE"
  end

  def test_view_component_dependency_excludes_the_next_major
    requirement = gemspec.dependencies.find { |d| d.name == "view_component" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("5.0.0"))
  end

  def test_depends_on_keystone_ui_styles
    assert gemspec.dependencies.any? { |d| d.name == "keystone_ui-styles" && d.type == :runtime }
  end

  def test_requires_a_keystone_ui_styles_with_the_dashed_panel_and_the_violet_badge
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.48.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_compact_table_cell
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.44.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_compact_stat_card_and_the_normal_case_caption
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.41.0"))
  end

  def test_requires_a_keystone_ui_styles_that_reports_its_tailwind_file
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.1.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_shared_page_component_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.1.2"))
  end

  def test_requires_a_keystone_ui_styles_with_the_button_look_variables
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.3.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_overlay_and_form_control_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.4.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_grid_form_and_page_title_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.5.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_joined_funnel_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.9.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_back_link_and_breadcrumbs_spacing_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.11.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_heading_caption_and_paragraph_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.18.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_value_list_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.19.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_bar_chart_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.21.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_stat_note_and_plain_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.24.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_timeline_waiting_class
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.34.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_current_value_list_row_class
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.35.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_review_card_warning_edge_and_meta_line_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.36.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_bar_chart_group_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.37.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_pill_and_underlined_tab_row_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.38.0"))
  end

  def test_requires_a_keystone_ui_styles_with_the_small_capital_label_and_summary_chip_classes
    requirement = gemspec.dependencies.find { |d| d.name == "keystone_ui-styles" }.requirement

    refute requirement.satisfied_by?(Gem::Version.new("0.43.0"))
  end

  private

  def gemspec
    Dir.chdir(ROOT) { Gem::Specification.load(File.join(ROOT, "keystone_ui.gemspec")) }
  end

  def packaged_files
    gemspec.files
  end
end
