# frozen_string_literal: true

require "test_helper"
require_relative "../../lib/keystone_ui/navigation_group"

class KeystoneUi::NavigationGroupTest < Minitest::Test
  def test_a_group_declared_standalone_says_so
    assert_predicate KeystoneUi::NavigationGroup.new("Home", standalone: true), :standalone?
  end

  def test_a_tab_declared_to_stay_first_says_so
    group = KeystoneUi::NavigationGroup.new("Sales")

    group.tab(:overview, label: "Overview", href: "/sales", permitted: ->(_view) { true }, stays_first: true)

    assert_predicate group.tabs.first, :stays_first?
  end
end
