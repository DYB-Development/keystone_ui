# frozen_string_literal: true

module Keystone
  module Ui
    class StepFlowComponent < ViewComponent::Base
      FLOW_CLASSES = "flex flex-col"
      CARD_CLASSES = "ks-panel ks-panel-padding-sm flex flex-col ks-grid-gap-sm"
      HEADING_CLASSES = "flex items-center ks-grid-gap-sm"
      NAME_CLASSES = "ks-card-title min-w-0 wrap-break-word"
      NODE_CLASSES = "ks-status-dot"
      LINE_CLASSES = "ks-timeline-track block w-0.5 min-h-6"

      attr_reader :steps

      def initialize(steps:)
        @steps = steps
      end

      def flow_classes
        FLOW_CLASSES
      end

      def card_classes
        CARD_CLASSES
      end

      def heading_classes
        HEADING_CLASSES
      end

      def name_classes
        NAME_CLASSES
      end

      def node_classes
        NODE_CLASSES
      end

      def line_classes
        LINE_CLASSES
      end

      def dates(step)
        ValueListComponent.new(rows: [ { label: "Planned", value: step[:planned] }, { label: "Actual", value: step[:actual] } ], compact: true)
      end

      def last?(index)
        index == steps.size - 1
      end
    end
  end
end
