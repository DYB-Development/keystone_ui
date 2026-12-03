# frozen_string_literal: true

require "render_helper"

class Keystone::Ui::SelectComponentRenderTest < ViewComponent::TestCase
  def test_draws_a_choice_given_disabled_as_not_choosable
    page = render_inline(Keystone::Ui::SelectComponent.new(name: "offer[plan]", options: [ [ "Monthly", "monthly" ], [ "Yearly", "yearly", { disabled: true } ] ]))

    assert_equal [ "yearly" ], page.css("select option[disabled]").map { |option| option["value"] }
  end

  def test_given_grouped_options_draws_a_heading_for_each_group
    page = render_inline(Keystone::Ui::SelectComponent.new(name: "filter", options: [ [ "Census data", [ [ "Income", "income" ] ] ], [ "Your estimate", [ [ "Interested", "interested" ] ] ] ]))

    assert_equal [ "Census data", "Your estimate" ], page.css("select optgroup").map { |group| group["label"] }
  end

  def test_given_grouped_options_draws_each_option_under_its_group
    page = render_inline(Keystone::Ui::SelectComponent.new(name: "filter", options: [ [ "Census data", [ [ "Income", "income" ], [ "Age", "age" ] ] ], [ "Your estimate", [ [ "Interested", "interested" ] ] ] ]))

    assert_equal [ [ "Income", "income" ], [ "Age", "age" ] ], page.css("optgroup[label='Census data'] option").map { |option| [ option.text, option["value"] ] }
  end

  def test_selects_its_selected_value_inside_a_group
    page = render_inline(Keystone::Ui::SelectComponent.new(name: "filter", selected: "interested", options: [ [ "Census data", [ [ "Income", "income" ] ] ], [ "Your estimate", [ [ "Interested", "interested" ] ] ] ]))

    assert_equal [ "interested" ], page.css("select option[selected]").map { |option| option["value"] }
  end

  def test_draws_a_grouped_choice_given_disabled_as_not_choosable
    page = render_inline(Keystone::Ui::SelectComponent.new(name: "filter", options: [ [ "Census data", [ [ "Income", "income" ], [ "Age", "age", { disabled: true } ] ] ] ]))

    assert_equal [ "age" ], page.css("select option[disabled]").map { |option| option["value"] }
  end
end
