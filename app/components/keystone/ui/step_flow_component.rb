# frozen_string_literal: true

module Keystone
  module Ui
    class StepFlowComponent < ViewComponent::Base
      FLOW_CLASSES = "flex flex-col"
      NODE_CLASSES = "ks-status-dot"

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
    end
  end
end
