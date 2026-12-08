# frozen_string_literal: true

module Keystone
  module Ui
    class StepFlowComponent < ViewComponent::Base
      FLOW_CLASSES = "flex flex-col"
      NODE_CLASSES = "ks-status-dot"
      LINE_CLASSES = "ks-timeline-track block w-0.5 min-h-6"

      attr_reader :steps

      def initialize(steps:)
        @steps = steps
      end

      def flow_classes
        FLOW_CLASSES
      end

      def node_classes
        NODE_CLASSES
      end

      def line_classes
        LINE_CLASSES
      end

      def last?(index)
        index == steps.size - 1
      end
    end
  end
end
