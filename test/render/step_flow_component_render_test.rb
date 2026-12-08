# frozen_string_literal: true

require "render_helper"

class Keystone::Ui::StepFlowComponentRenderTest < ViewComponent::TestCase
  def steps
    [
      { name: "Kickoff", state: :done, planned: "Dec 1", actual: "Dec 1" },
      { name: "Client demo", state: :in_progress, planned: "Dec 8", actual: "Dec 9" },
      { name: "Launch", state: :to_come, planned: "Dec 15", actual: "Dec 16" }
    ]
  end

  def test_draws_each_step_as_a_node
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal 3, page.css("[data-step-flow-step] [data-step-flow-node]").size
  end

  def test_draws_a_line_from_each_step_to_the_next_and_none_after_the_last
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ 1, 1, 0 ], page.css("[data-step-flow-step]").map { |step| step.css("[data-step-flow-line]").size }
  end

  def test_shows_each_steps_name
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ "Kickoff", "Client demo", "Launch" ], page.css("[data-step-flow-step] [data-step-flow-name]").map(&:text)
  end

  def test_shows_each_steps_planned_date
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ "Dec 1", "Dec 8", "Dec 15" ], page.css("[data-step-flow-step]").map { |step| date(step, "Planned") }
  end

  def test_shows_each_steps_actual_date
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ "Dec 1", "Dec 9", "Dec 16" ], page.css("[data-step-flow-step]").map { |step| date(step, "Actual") }
  end

  private

  def date(step, label)
    step.css("dt").find { |term| term.text.strip == label }&.next_element&.text&.strip
  end
end
