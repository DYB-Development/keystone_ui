# frozen_string_literal: true

require "test_helper"
require "active_support/core_ext/string/output_safety"
require_relative "../../app/helpers/keystone_ui_helper"

class KeystoneUi::StepFlowHelperTest < Minitest::Test
  class View
    include KeystoneUiHelper

    attr_reader :rendered

    def render(component)
      @rendered = component
    end
  end

  def test_renders_a_step_flow_with_its_steps
    view = View.new
    steps = [ { name: "Kickoff", state: :done, planned: "Dec 1", actual: "Dec 1" } ]

    view.ui_step_flow(steps: steps)

    assert_equal steps, view.rendered.steps
  end
end
