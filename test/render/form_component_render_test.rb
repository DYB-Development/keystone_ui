# frozen_string_literal: true

require "render_helper"

class Keystone::Ui::FormComponentRenderTest < ViewComponent::TestCase
  def test_given_an_id_writes_it_on_the_form_element
    page = render_inline(Keystone::Ui::FormComponent.new(action: "/answers", id: "answer"))

    assert_equal "answer", page.css("form").attr("id")&.value
  end
end
