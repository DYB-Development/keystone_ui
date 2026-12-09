# frozen_string_literal: true

module Keystone
  module Ui
    class StepFlowComponent < ViewComponent::Base
      FLOW_CLASSES = { vertical: "flex flex-col items-center", horizontal: "flex flex-col items-center sm:flex-row sm:overflow-x-auto sm:contain-inline-size" }.freeze
      DONE_CARD_ACTIONS = "mouseenter->step-flow-details#peek mouseleave->step-flow-details#leave focusin->step-flow-details#peek focusout->step-flow-details#blur click@window->step-flow-details#hide scroll@window->step-flow-details#close:capture"
      FLOW_CONTROLLERS = { vertical: nil, horizontal: "step-flow" }.freeze
      CARD_CLASSES = "ks-panel ks-panel-radius-md overflow-hidden flex flex-col"
      CARD_CONTENT_CLASSES = "ks-panel-padding-sm flex flex-col ks-grid-gap-sm"
      EDGE_CLASSES = { team: "h-1 shrink-0 ks-fill-blue", owed: "h-1 shrink-0 ks-fill-orange" }.freeze
      ADDED_EDGE_CLASSES = { team: "h-1 shrink-0 ks-progress-bar ks-fill-blue", owed: "h-1 shrink-0 ks-progress-bar ks-fill-orange" }.freeze
      DONE_CARD_CLASSES = "w-fit shrink-0"
      ADDED_CLASSES = "ks-panel-dashed"
      TYPE_CLASSES = "flex items-center ks-grid-gap-sm min-w-0 ks-tone-muted text-xs"
      TYPE_TEXT_CLASSES = "min-w-0 truncate"
      SWATCH_CLASSES = { team: "size-2.5 shrink-0 ks-fill-blue", owed: "size-2.5 shrink-0 ks-fill-orange" }.freeze
      CARD_WIDTH_CLASSES = { vertical: "w-full", horizontal: "w-full sm:w-64 sm:shrink-0" }.freeze
      HEADING_CLASSES = "flex items-center ks-grid-gap-sm"
      SUMMARY_CLASSES = "ks-badge ks-badge-success ks-grid-gap-sm min-h-8 cursor-pointer text-left"
      CHECK_CLASSES = "ks-status-icon ks-status-icon-pass inline-flex items-center justify-center shrink-0 size-5"
      CHECK_MARK_CLASSES = "size-3"
      DONE_NAME_CLASSES = "min-w-0 wrap-break-word"
      BODY_CLASSES = "flex flex-col ks-grid-gap-sm"
      DONE_BODY_CLASSES = "ks-panel ks-panel-padding-sm ks-card-meta ks-info-popup hidden not-[.hidden]:flex flex-col ks-grid-gap-sm z-30 w-64"
      NAME_CLASSES = "ks-card-title min-w-0 wrap-break-word"
      NOTE_CLASSES = "ks-tone-muted text-xs"
      MOVED_DATE_CLASSES = "ks-tone-warning"
      STATE_CLASSES = "ml-auto shrink-0 whitespace-nowrap"
      STATE_TONES = { done: :success, to_come: :neutral, late: :danger, over_estimate: :warning, in_progress: :info, changes_requested: :warning }.freeze
      CHANGE_CLASSES = "ks-alert ks-alert-error flex flex-col items-start ks-grid-gap-sm text-sm"
      CHANGE_NOTE_CLASSES = "min-w-0 max-w-full wrap-break-word"
      CHANGE_DAYS_CLASSES = "shrink-0"
      STEP_CLASSES = { vertical: "flex flex-col items-center w-full max-w-xl", horizontal: "flex flex-col items-center w-full max-w-xl sm:w-auto sm:max-w-none sm:flex-row" }.freeze
      LINE_CLASSES = { vertical: "flex flex-col items-center ks-grid-gap-sm w-full", horizontal: "flex flex-col items-center ks-grid-gap-sm w-full sm:grid sm:grid-rows-[1fr_auto_1fr] sm:items-stretch sm:w-56 sm:shrink-0 sm:self-stretch" }.freeze
      RULE_CLASSES = { vertical: "flex flex-col items-center ks-grid-gap-sm min-h-16", horizontal: "flex flex-col items-center ks-grid-gap-sm min-h-16 sm:row-start-2 sm:flex-row sm:min-h-0" }.freeze
      TRACK_CLASSES = { vertical: "ks-timeline-track block w-0.5 flex-1 min-h-3", horizontal: "ks-timeline-track block w-0.5 flex-1 min-h-3 sm:h-0.5 sm:w-auto sm:min-h-0 sm:min-w-3" }.freeze
      LINE_CHANGES_CLASSES = { vertical: "flex flex-col ks-grid-gap-sm w-full", horizontal: "flex flex-col ks-grid-gap-sm w-full sm:row-start-3 sm:w-48 sm:justify-self-center" }.freeze
      LINE_LABEL_CLASSES = "ks-meter-label mb-0 text-xs text-center"

      attr_reader :steps

      def initialize(steps:, direction: :vertical)
        steps.each { |step| check_state(step) }
        @steps = steps
        @direction = direction
      end

      def flow_classes
        FLOW_CLASSES.fetch(@direction)
      end

      def flow_controller
        FLOW_CONTROLLERS.fetch(@direction)
      end

      def start?(step)
        flow_controller && step.equal?(steps.find { |each_step| !done?(each_step) })
      end

      def step_classes
        STEP_CLASSES.fetch(@direction)
      end

      def done?(step)
        step[:state] == :done
      end

      def card_classes(step)
        return DONE_CARD_CLASSES if done?(step)

        [ CARD_CLASSES, (ADDED_CLASSES if step[:added]), CARD_WIDTH_CLASSES.fetch(@direction) ].compact.join(" ")
      end

      def card_content_classes
        CARD_CONTENT_CLASSES
      end

      def edge_classes(step)
        (step[:added] ? ADDED_EDGE_CLASSES : EDGE_CLASSES).fetch(owner(step))
      end

      def edge_on_card?(step)
        !step[:added]
      end

      def type_label(step)
        step[:type_label] || ("Owed by #{step[:owed_by]}" if step[:owed_by])
      end

      def type_classes
        TYPE_CLASSES
      end

      def type_text_classes
        TYPE_TEXT_CLASSES
      end

      def swatch_classes(step)
        SWATCH_CLASSES.fetch(owner(step))
      end

      def card_data(step)
        return {} unless done?(step)

        { data: { controller: "step-flow-details", action: DONE_CARD_ACTIONS } }
      end

      def heading_classes
        HEADING_CLASSES
      end

      def summary_classes
        SUMMARY_CLASSES
      end

      def body_classes(step)
        done?(step) ? DONE_BODY_CLASSES : BODY_CLASSES
      end

      def name_classes
        NAME_CLASSES
      end

      def note_classes
        NOTE_CLASSES
      end

      def state_classes
        STATE_CLASSES
      end

      def state_badge(step)
        BadgeComponent.new(label: state_label(step), variant: STATE_TONES[step[:state]])
      end

      def state_label(step)
        step[:state].to_s.humanize
      end

      def check_classes
        CHECK_CLASSES
      end

      def check_mark_classes
        CHECK_MARK_CLASSES
      end

      def done_name_classes
        DONE_NAME_CLASSES
      end

      def dates(step)
        ValueListComponent.new(rows: [ { label: "Planned", value: step[:planned] || step[:unplanned] }, { label: done?(step) ? "Done" : "Expected now", value: second_date(step) } ], columns: :always)
      end

      def progress(step)
        ProgressComponent.new(value: step[:progress], max: 100, thin: true)
      end

      def added_tag(step)
        BadgeComponent.new(label: step[:added], variant: :violet)
      end

      def action_row
        ButtonRowComponent.new
      end

      def action_button(action)
        ButtonComponent.new(label: action[:label], href: action[:href], variant: action[:primary] ? :primary : :secondary, data: { step_flow_action: true })
      end

      def line_classes
        LINE_CLASSES.fetch(@direction)
      end

      def track_classes
        TRACK_CLASSES.fetch(@direction)
      end

      def rule_classes
        RULE_CLASSES.fetch(@direction)
      end

      def line_changes_classes
        LINE_CHANGES_CLASSES.fetch(@direction)
      end

      def line_label(step)
        step[:line_label] unless done?(step)
      end

      def line_label_classes
        LINE_LABEL_CLASSES
      end

      def changes(list)
        safe_join(Array(list).map { |change| change_tag(change) })
      end

      def last?(index)
        index == steps.size - 1
      end

      private

      def second_date(step)
        return step[:actual] unless moved?(step)

        tag.span(step[:actual], class: MOVED_DATE_CLASSES)
      end

      def moved?(step)
        !done?(step) && step[:planned] && step[:actual] && step[:planned] != step[:actual]
      end

      def owner(step)
        step[:owed_by] ? :owed : :team
      end

      def change_tag(change)
        tag.div(class: CHANGE_CLASSES, data: { step_flow_change: true }) do
          safe_join([
            tag.span(render(BadgeComponent.new(label: moved_days(change[:days]), variant: :danger)), class: CHANGE_DAYS_CLASSES, data: { step_flow_change_days: true }),
            tag.span(change[:note], class: CHANGE_NOTE_CLASSES, data: { step_flow_change_note: true })
          ])
        end
      end

      def moved_days(days)
        "#{format('%+d', days)} #{'day'.pluralize(days.abs)}"
      end

      def check_state(step)
        raise ArgumentError, "Step #{step[:name].inspect} has unknown state #{step[:state].inspect}, expected one of #{STATE_TONES.keys.join(', ')}" unless STATE_TONES.key?(step[:state])
      end
    end
  end
end
