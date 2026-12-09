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

  def test_draws_a_status_dot_on_no_step_that_is_not_done_since_its_badge_names_its_state
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ 0, 0 ], page.css("[data-step-flow-card]").drop(1).map { |card| card.css(".ks-status-dot").size }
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

  def test_labels_a_done_steps_second_date_done_and_every_other_steps_expected_now
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ %w[Planned Done], [ "Planned", "Expected now" ], [ "Planned", "Expected now" ] ], page.css("[data-step-flow-step]").map { |step| step.css("dt").map { |term| term.text.strip } }
  end

  def test_keeps_a_steps_two_dates_side_by_side_on_a_phone_screen
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ true ] * 3, page.css("[data-step-flow-card] dl").map { |dates| dates[:class].split.include?("grid-cols-2") }
  end

  def test_draws_an_expected_date_in_the_warning_colour_only_when_it_differs_from_the_planned_date
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Demo", state: :to_come, planned: "Dec 8", actual: "Dec 9" }, { name: "Launch", state: :to_come, planned: "Dec 15", actual: "Dec 15" } ]))

    assert_equal [ true, false ], page.css("[data-step-flow-card]").map { |card| card.css("dd").last.css(".ks-tone-warning").any? }
  end

  def test_shows_a_thin_progress_bar_under_the_dates_of_a_step_given_how_far_along_it_is
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Demo", state: :in_progress, progress: 60 }, { name: "Launch", state: :to_come } ]))

    assert_equal [ [ "width: 60%" ], [] ], page.css("[data-step-flow-card]").map { |card| card.css("dl + [data-step-flow-progress] .ks-progress-track.h-1 .ks-progress-bar").map { |bar| bar[:style] } }
  end

  def test_shows_each_steps_actual_date
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ "Dec 1", "Dec 9", "Dec 16" ], page.css("[data-step-flow-step]").map { |step| step.css("dd").last&.text&.strip }
  end

  def test_draws_each_states_badge_in_the_status_colour_the_library_uses_for_it
    states = %i[done to_come late over_estimate in_progress]
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: states.map { |state| { name: state.to_s, state: state } }))

    assert_equal %w[success neutral danger warning info], page.css("[data-step-flow-state] .ks-badge").map { |badge| badge[:class].split.last.delete_prefix("ks-badge-") }
  end

  def test_names_each_steps_state_in_a_badge_of_that_states_status_colour
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Review", state: :over_estimate } ]))

    assert_equal "Over estimate", page.at_css("[data-step-flow-state] .ks-badge.ks-badge-warning")&.text
  end

  def test_names_a_changes_requested_step_in_a_warning_badge
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Demo 2", state: :changes_requested } ]))

    assert_equal "Changes requested", page.at_css("[data-step-flow-state] .ks-badge.ks-badge-warning")&.text
  end

  def test_refuses_a_state_outside_the_five_naming_it
    error = assert_raises(ArgumentError) { Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Review", state: :paused } ]) }

    assert_match(/paused/, error.message)
  end

  def test_draws_a_step_owed_by_someone_outside_the_team_unshaded_since_its_edge_and_type_label_tell_it_apart
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :done }, { name: "Client review", state: :to_come, owed_by: "Client" } ]))

    assert_equal [ false, false ], page.css("[data-step-flow-card]").map { |card| card[:class].split.include?("ks-panel-shaded") }
  end

  def test_draws_a_blue_top_edge_on_the_teams_own_steps_and_an_orange_one_on_steps_owed_outside_the_team
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :in_progress }, { name: "Client review", state: :to_come, owed_by: "Client" } ]))

    assert_equal [ "ks-fill-blue", "ks-fill-orange" ], page.css("[data-step-flow-card] > [data-step-flow-edge]:first-child").map { |edge| edge[:class].split.grep(/\Aks-fill-/).first }
  end

  def test_shows_a_steps_type_label_above_its_name_on_the_line_of_its_state
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :in_progress, type_label: "Deliverable" } ]))
    type = page.at_css("[data-step-flow-type]")

    assert_equal [ "Deliverable", true, true ], [ type&.text&.strip, type&.parent&.css("> [data-step-flow-state]")&.any?, type&.parent&.next_element&.key?("data-step-flow-name") ]
  end

  def test_draws_an_added_steps_top_edge_as_a_rounded_bar_inside_its_dashed_outline_and_other_steps_edge_along_the_card_top
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :in_progress }, { name: "Re-plan", state: :to_come, owed_by: "Client", added: "Added Feb 24" } ]))

    assert_equal [ [ true, false ], [ false, true ] ], page.css("[data-step-flow-card]").map { |card| edge = card.at_css("[data-step-flow-edge]"); [ edge.parent == card, edge[:class].split.include?("ks-progress-bar") ] }
  end

  def test_names_who_owes_a_step_owed_outside_the_team_once
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Client review", state: :to_come, owed_by: "Client" } ]))

    assert_equal [ "Owed by Client" ], page.css("[data-step-flow-card]").text.scan("Owed by Client")
  end

  def test_shows_a_label_on_the_line_from_a_step_to_the_next
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :in_progress, line_label: "5 working days" }, { name: "Launch", state: :to_come } ]))

    assert_equal "5 working days", page.at_css("[data-step-flow-line] [data-step-flow-line-label]")&.text
  end

  def test_draws_a_done_step_with_a_button_and_every_other_step_in_full
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ "button", "div", "div" ], page.css("[data-step-flow-card] > :first-child").map(&:name)
  end

  def test_centres_a_lines_label_on_the_line_between_two_lengths_of_track_in_either_direction
    parts = %i[vertical horizontal].map do |direction|
      page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :in_progress, line_label: "5 working days" }, { name: "Launch", state: :to_come } ], direction: direction))
      page.at_css("[data-step-flow-rule]")&.element_children&.map { |part| part.keys.grep(/\Adata-step-flow-/).first }
    end

    assert_equal [ %w[data-step-flow-track data-step-flow-line-label data-step-flow-track] ] * 2, parts
  end

  def test_shows_the_note_of_a_timeline_change_placed_on_a_step_in_that_step
    note = "You finished Client review 2 working days late, so every later date moved 2 working days"
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Client review", state: :late, changes: [ { note: note, days: 2 } ] } ]))

    assert_equal note, page.at_css("[data-step-flow-card] [data-step-flow-change] [data-step-flow-change-note]")&.text
  end

  def test_draws_each_change_on_a_step_or_a_line_in_the_danger_colour
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :late, changes: [ { note: "Late", days: 2 } ], line_changes: [ { note: "Holiday added", days: 1 } ] }, { name: "Launch", state: :to_come } ]))

    assert_equal [ [ "ks-alert-error", "ks-badge-danger" ] ] * 2, page.css("[data-step-flow-change]").map { |change| change[:class].split.grep(/\Aks-alert-/) + change.css(".ks-badge").map { |badge| badge[:class].split.last } }
  end

  def test_puts_a_changes_days_on_their_own_line_above_its_note_so_the_note_keeps_the_boxs_full_width
    change = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :late, changes: [ { note: "Late", days: 2 } ] } ])).at_css("[data-step-flow-change]")

    assert_equal [ [ "data-step-flow-change-days", "data-step-flow-change-note" ], true ], [ change.element_children.map { |part| part.keys.grep(/\Adata-step-flow-change-/).first }, change[:class].split.include?("flex-col") ]
  end

  def test_shows_how_many_days_each_timeline_change_moved_the_timeline_with_its_direction
    changes = [ { note: "Late", days: 2 }, { note: "Early", days: -1 } ]
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Client review", state: :late, changes: changes } ]))

    assert_equal [ "+2 days", "-1 day" ], page.css("[data-step-flow-change] [data-step-flow-change-days]").map { |days| days.text.strip }
  end

  def test_shows_a_timeline_change_placed_between_two_steps_on_the_line_between_them
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :done, line_changes: [ { note: "Holiday added", days: 1 } ] }, { name: "Launch", state: :to_come } ]))

    assert_equal "Holiday added", page.at_css("[data-step-flow-line] [data-step-flow-change-note]")&.text
  end

  def test_lays_a_horizontal_flow_out_left_to_right_from_sm_up
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps, direction: :horizontal))

    assert_includes page.at_css("[data-step-flow]")[:class].split, "sm:flex-row"
  end

  def test_draws_a_horizontal_flows_lines_sideways_from_sm_up
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps, direction: :horizontal))

    assert_equal [ [ "sm:flex-row" ] ] * 2 + [ [ "sm:h-0.5" ] ] * 2, page.css("[data-step-flow-rule]").map { |rule| rule[:class].split & [ "sm:flex-row" ] } + page.css("[data-step-flow-track]").map { |track| track[:class].split & [ "sm:h-0.5" ] }
  end

  def test_holds_each_step_that_is_not_done_of_a_horizontal_flow_to_one_width_from_sm_up
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps, direction: :horizontal))

    assert_equal [ true ] * 2, page.css("[data-step-flow-card]").drop(1).map { |card| card[:class].split.include?("sm:w-64") }
  end

  def test_keeps_a_steps_state_badge_whole_on_its_type_label_line_by_cutting_the_type_label_short_instead
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Re-plan", state: :changes_requested, owed_by: "Client" } ], direction: :horizontal))
    state = page.at_css("[data-step-flow-card] [data-step-flow-state]")

    assert_equal [ false, [ "shrink-0", "whitespace-nowrap" ], [ "truncate" ] ], [ state.parent[:class].split.include?("flex-wrap"), state[:class].split & [ "shrink-0", "whitespace-nowrap" ], page.at_css("[data-step-flow-type] [data-step-flow-type-text]")&.[](:class).to_s.split & [ "truncate" ] ]
  end

  def test_draws_a_steps_action_as_a_button_linking_to_its_address
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Plan sign-off", state: :in_progress, action: { label: "Sign", href: "/plans/1/sign" } } ]))

    assert_equal "/plans/1/sign", page.at_css("[data-step-flow-card] a.ks-button[data-step-flow-action]")&.[](:href)
  end

  def test_shows_a_steps_action_label_on_its_button
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Plan sign-off", state: :in_progress, action: { label: "Sign", href: "/plans/1/sign" } } ]))

    assert_equal "Sign", page.at_css("[data-step-flow-action]")&.text
  end

  def test_draws_an_action_not_marked_primary_as_a_secondary_button
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Plan sign-off", state: :done, action: { label: "Signed copy", href: "/plans/1/signed" } } ]))

    assert_includes page.at_css("[data-step-flow-action]")&.[](:class).to_s.split, "ks-button-secondary"
  end

  def test_draws_an_action_marked_primary_as_the_primary_button
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Plan sign-off", state: :in_progress, action: { label: "Sign", href: "/plans/1/sign", primary: true } } ]))

    assert_includes page.at_css("[data-step-flow-action]")&.[](:class).to_s.split, "ks-button-primary"
  end

  def test_keeps_a_done_steps_action_in_its_details
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Plan sign-off", state: :done, action: { label: "Signed copy", href: "/plans/1/signed" } } ]))

    assert_equal "/plans/1/signed", page.at_css("[data-step-flow-details] [data-step-flow-action]")&.[](:href)
  end

  def test_holds_a_steps_action_to_the_touch_target_height_the_button_row_gives_buttons_on_a_phone_screen
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Plan sign-off", state: :in_progress, action: { label: "Sign", href: "/plans/1/sign" } } ]))

    assert_equal Keystone::Ui::ButtonRowComponent::ROW_CLASSES, page.at_css("[data-step-flow-action]")&.parent&.[](:class)
  end

  def test_draws_a_steps_action_inside_its_card_in_a_horizontal_flow
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Plan sign-off", state: :in_progress, action: { label: "Sign", href: "/plans/1/sign" } } ], direction: :horizontal))

    assert_equal "/plans/1/sign", page.at_css("[data-step-flow-card].sm\\:w-64 [data-step-flow-action]")&.[](:href)
  end

  def test_draws_a_step_with_no_action_with_only_its_dates_in_its_body
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Launch", state: :to_come, planned: "Dec 15" } ]))

    assert_equal 1, page.at_css("[data-step-flow-card] [data-step-flow-body]").element_children.size
  end

  def test_shows_a_steps_description_under_its_dates
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Demo 2", state: :to_come, planned: "Mar 3", description: "A 45-minute call where we show Demo 2." } ]))

    assert_equal "A 45-minute call where we show Demo 2.", page.at_css("[data-step-flow-card] dl + [data-step-flow-description]")&.text
  end

  def test_shows_a_steps_waiting_note_where_its_action_would_be
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Sign criteria", state: :to_come, waiting: "Sign criteria opens once the re-plan is done.", action: { label: "Sign", href: "/criteria/1/sign" } } ]))

    assert_equal [ "Sign criteria opens once the re-plan is done." ], page.css("[data-step-flow-card] [data-step-flow-waiting], [data-step-flow-card] [data-step-flow-action]").map(&:text)
  end

  def test_shows_the_hosts_text_in_place_of_the_planned_date_of_a_step_with_none
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Re-plan", state: :to_come, added: "Added Feb 24 · you asked for changes", unplanned: "Not in the signed plan" } ]))

    assert_equal "Not in the signed plan", date(page.at_css("[data-step-flow-step]"), "Planned")
  end

  def test_shows_an_added_steps_note_as_a_tag_on_it
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Re-plan", state: :to_come, added: "Added Feb 24 · you asked for changes" } ]))

    assert_equal "Added Feb 24 · you asked for changes", page.at_css("[data-step-flow-card] [data-step-flow-added] .ks-badge")&.text
  end

  def test_draws_an_added_steps_tag_in_violet_a_tone_no_step_state_uses
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Re-plan", state: :to_come, added: "Added Feb 24 · you asked for changes" } ]))

    assert_includes page.at_css("[data-step-flow-added] .ks-badge")[:class].split, "ks-badge-violet"
  end

  def test_draws_an_added_step_with_the_dashed_violet_outline_and_other_steps_without_it
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Demo 2", state: :changes_requested }, { name: "Re-plan", state: :to_come, added: "Added Feb 24 · you asked for changes" } ]))

    assert_equal [ false, true ], page.css("[data-step-flow-card]").map { |card| card[:class].split.include?("ks-panel-dashed") }
  end

  def test_draws_an_added_steps_outline_tag_unplanned_text_description_and_waiting_note_in_either_direction
    drawn = %i[vertical horizontal].map do |direction|
      card = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ added_step ], direction: direction)).at_css("[data-step-flow-card]")
      [ card[:class].split.include?("ks-panel-dashed"), card.at_css("[data-step-flow-added]")&.text&.strip, date(card, "Planned"), card.at_css("[data-step-flow-description]")&.text, card.at_css("[data-step-flow-waiting]")&.text ]
    end

    assert_equal [ [ true, "Added Feb 24 · you asked for changes", "Not in the signed plan", "A 45-minute call where we show Demo 2.", "Sign criteria opens once the re-plan is done." ] ] * 2, drawn
  end

  def test_lets_an_added_steps_tag_wrap_its_note_inside_the_card_on_a_phone_screen
    card = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ added_step ], direction: :horizontal)).at_css("[data-step-flow-card]")
    held_to_one_line = card.at_css("[data-step-flow-added] .ks-badge").ancestors.take_while { |node| node != card }.unshift(card.at_css("[data-step-flow-added] .ks-badge"))

    assert_empty held_to_one_line.flat_map { |node| node[:class].to_s.split & %w[whitespace-nowrap truncate] }
  end

  def test_names_a_done_steps_state_in_its_details
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))

    assert_equal "Done", page.at_css("[data-step-flow-details] [data-step-flow-state]")&.text&.strip
  end

  def test_draws_a_done_step_as_only_its_done_marker_and_its_name
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))

    assert_equal %w[data-step-flow-node data-step-flow-name], page.at_css("[data-step-flow-card] > button").element_children.map { |part| part.keys.grep(/\Adata-step-flow/).first }
  end

  def test_draws_a_done_step_as_a_success_pill_holding_a_filled_check_mark_and_its_name
    button = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ])).at_css("[data-step-flow-card] > button")

    assert_equal [ true, true, true ], [ (button[:class].split & %w[ks-badge ks-badge-success]).size == 2, button.css("[data-step-flow-node].ks-status-icon.ks-status-icon-pass svg").any?, button.css(".ks-status-dot").empty? ]
  end

  def test_keeps_a_done_steps_details_beside_its_button
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))

    assert_equal "button", page.at_css("[data-step-flow-details]")&.previous_element&.name
  end

  def test_draws_a_done_steps_marker_and_name_without_a_card_around_them
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))

    refute_includes page.at_css("[data-step-flow-card]")[:class].split, "ks-panel"
  end

  def test_opens_a_done_steps_details_as_the_panel_the_controller_places_over_the_page_so_no_step_moves
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))

    assert_equal "panel", page.at_css("[data-step-flow-details]")["data-step-flow-details-target"]
  end

  def test_opens_a_done_steps_details_while_the_pointer_is_over_it
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))

    assert_equal [ "mouseenter->step-flow-details#peek", "mouseleave->step-flow-details#leave" ], page.at_css("[data-step-flow-card]")["data-action"].to_s.split & [ "mouseenter->step-flow-details#peek", "mouseleave->step-flow-details#leave" ]
  end

  def test_opens_and_closes_a_done_steps_details_on_a_tap_on_its_button
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))
    button = page.at_css("[data-step-flow-card] > button")

    assert_equal [ "button", "click->step-flow-details#toggle" ], [ button["data-step-flow-details-target"], button["data-action"] ]
  end

  def test_opens_a_done_steps_details_while_keyboard_focus_is_on_it
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))

    assert_equal [ "focusin->step-flow-details#peek", "focusout->step-flow-details#blur" ], page.at_css("[data-step-flow-card]")["data-action"].to_s.split & [ "focusin->step-flow-details#peek", "focusout->step-flow-details#blur" ]
  end

  def test_shows_no_label_on_the_line_after_a_done_step
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :done, line_label: "5 working days" }, { name: "Launch", state: :to_come } ]))

    assert_nil page.at_css("[data-step-flow-line-label]")
  end

  def test_draws_a_done_step_as_wide_as_its_marker_and_name_in_either_direction
    widths = %i[vertical horizontal].map do |direction|
      page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ], direction: direction))
      page.at_css("[data-step-flow-card]")[:class].split & [ "w-fit", "sm:w-64" ]
    end

    assert_equal [ [ "w-fit" ], [ "w-fit" ] ], widths
  end

  def test_starts_the_step_flow_controller_only_on_a_horizontal_flow
    controllers = %i[vertical horizontal].map do |direction|
      render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps, direction: direction)).at_css("[data-step-flow]")["data-controller"]
    end

    assert_equal [ nil, "step-flow" ], controllers
  end

  def test_marks_the_first_step_not_done_of_a_horizontal_flow_as_where_its_row_starts_scrolled
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps, direction: :horizontal))

    assert_equal [ "Client demo" ], page.css("[data-step-flow-target=start] [data-step-flow-name]").map(&:text)
  end

  def test_keeps_a_horizontal_flows_steps_from_widening_the_page_so_only_its_row_scrolls_sideways
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps, direction: :horizontal))

    assert_equal [ "sm:overflow-x-auto", "sm:contain-inline-size" ], page.at_css("[data-step-flow]")[:class].split & [ "sm:overflow-x-auto", "sm:contain-inline-size" ]
  end

  def test_runs_a_horizontal_flows_line_through_the_middle_row_of_its_step_from_sm_up_so_a_change_under_it_moves_no_step
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :in_progress, line_changes: [ { note: "Holiday added", days: 1 } ] }, { name: "Launch", state: :to_come } ], direction: :horizontal))
    line = page.at_css("[data-step-flow-line]")

    assert_equal [ [ "sm:grid-rows-[1fr_auto_1fr]", "sm:self-stretch" ], [ "sm:row-start-2" ] ], [ line[:class].split & [ "sm:grid-rows-[1fr_auto_1fr]", "sm:self-stretch" ], line.at_css("[data-step-flow-rule]")[:class].split & [ "sm:row-start-2" ] ]
  end

  def test_holds_a_horizontal_lines_change_to_a_centred_width_under_its_label_from_sm_up_so_its_note_does_not_wrap_word_by_word
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Build", state: :in_progress, line_label: "3 working days", line_changes: [ { note: "Holiday added", days: 1 } ] }, { name: "Launch", state: :to_come } ], direction: :horizontal))
    line = page.at_css("[data-step-flow-line]")

    assert_equal [ [ "sm:w-56" ], [ "sm:w-48", "sm:justify-self-center" ] ], [ line[:class].split & [ "sm:w-56" ], line.at_css("[data-step-flow-change]").parent[:class].split & [ "sm:w-48", "sm:justify-self-center" ] ]
  end

  def test_centres_a_vertical_flows_steps_and_lines_in_a_column_of_a_set_maximum_width
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps))

    assert_equal [ [ "items-center", "max-w-xl" ] ] * 3, page.css("[data-step-flow-step]").map { |step| step[:class].split & [ "items-center", "max-w-xl" ] }
  end

  def test_centres_a_horizontal_flows_steps_on_the_line_between_them
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: steps, direction: :horizontal))

    assert_equal [ true ] * 3, page.css("[data-step-flow-step]").map { |step| step[:class].split.include?("items-center") }
  end

  def test_leaves_a_done_steps_details_out_of_the_row_in_either_direction_for_the_controller_to_place
    placements = %i[vertical horizontal].map do |direction|
      page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ], direction: direction))
      page.at_css("[data-step-flow-details]")[:class].split & [ "absolute", "top-full", "left-0", "sm:static" ]
    end

    assert_equal [ [], [] ], placements
  end

  def test_closes_a_done_steps_details_on_a_tap_outside_it_and_on_any_scroll
    page = render_inline(Keystone::Ui::StepFlowComponent.new(steps: [ { name: "Kickoff", state: :done } ]))
    card = page.at_css("[data-step-flow-card]")

    assert_equal [ "step-flow-details", [ "click@window->step-flow-details#hide", "scroll@window->step-flow-details#close:capture" ] ], [ card["data-controller"], card["data-action"].to_s.split & [ "click@window->step-flow-details#hide", "scroll@window->step-flow-details#close:capture" ] ]
  end

  private

  def added_step
    { name: "Re-plan", state: :changes_requested, added: "Added Feb 24 · you asked for changes", unplanned: "Not in the signed plan", description: "A 45-minute call where we show Demo 2.", waiting: "Sign criteria opens once the re-plan is done." }
  end

  def date(step, label)
    step.css("dt").find { |term| term.text.strip == label }&.next_element&.text&.strip
  end
end
