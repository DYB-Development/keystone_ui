# frozen_string_literal: true

module Keystone
  module Ui
    class StepFlowComponent < ViewComponent::Base
      FLOW_CLASSES = "flex flex-col"
      CARD_CLASSES = "ks-panel ks-panel-padding-sm flex flex-col ks-grid-gap-sm"
      OWED_CARD_CLASSES = "ks-panel ks-panel-shaded ks-panel-padding-sm flex flex-col ks-grid-gap-sm"
      HEADING_CLASSES = "flex items-center ks-grid-gap-sm"
      NAME_CLASSES = "ks-card-title min-w-0 wrap-break-word"
      OWED_BY_CLASSES = "ks-tone-muted text-xs"
      NODE_CLASSES = "flex shrink-0"
      STATE_CLASSES = States::NAMES.to_h { |tone| [ tone, "ks-tone-#{tone} ml-auto shrink-0 text-sm" ] }.freeze
      STATE_TONES = { done: :success, to_come: :neutral, late: :danger, over_estimate: :warning, in_progress: :info }.freeze
      LINE_CLASSES = "flex items-center ks-grid-gap-sm min-h-8"
      TRACK_CLASSES = "ks-timeline-track block w-0.5 self-stretch shrink-0"
      LINE_LABEL_CLASSES = "ks-meter-label text-xs"

      attr_reader :steps

      def initialize(steps:)
        steps.each { |step| check_state(step) }
        @steps = steps
      end

      def flow_classes
        FLOW_CLASSES
      end

      def card_classes(step)
        step[:owed_by] ? OWED_CARD_CLASSES : CARD_CLASSES
      end

      def heading_classes
        HEADING_CLASSES
      end

      def name_classes
        NAME_CLASSES
      end

      def owed_by_classes
        OWED_BY_CLASSES
      end

      def node_classes
        NODE_CLASSES
      end

      def line_classes
        LINE_CLASSES
      end

      def state_classes(step)
        STATE_CLASSES.fetch(STATE_TONES[step[:state]])
      end

      def state_label(step)
        step[:state].to_s.humanize
      end

      def node(step)
        StatusDotComponent.new(state: STATE_TONES[step[:state]], label: state_label(step))
      end

      def dates(step)
        ValueListComponent.new(rows: [ { label: "Planned", value: step[:planned] }, { label: "Actual", value: step[:actual] } ], compact: true)
      end

      def track_classes
        TRACK_CLASSES
      end

      def line_label_classes
        LINE_LABEL_CLASSES
      end

      def last?(index)
        index == steps.size - 1
      end

      private

      def check_state(step)
        raise ArgumentError, "Step #{step[:name].inspect} has unknown state #{step[:state].inspect}, expected one of #{STATE_TONES.keys.join(', ')}" unless STATE_TONES.key?(step[:state])
      end
    end
  end
end
