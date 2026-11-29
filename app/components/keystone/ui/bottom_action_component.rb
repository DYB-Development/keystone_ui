# frozen_string_literal: true

module Keystone
  module Ui
    class BottomActionComponent < ViewComponent::Base
      BAR_CLASSES = "ks-bottom-action sm:hidden hotwire-native:hidden print:hidden"
      NATIVE_BAR_CLASSES = "ks-bottom-action sm:hidden hotwire-native:bottom-0 print:hidden"
      SPACER_CLASSES = "sm:hidden hotwire-native:hidden print:hidden"
      NATIVE_SPACER_CLASSES = "sm:hidden print:hidden"
      BAR_COPY_CLASSES = "!static invisible"
      TAB_BAR_ROOM_CLASSES = "hidden h-(--ks-bottom-nav-height) [body:has(.ks-bottom-nav)_&]:block"
      NATIVE_TAB_BAR_ROOM_CLASSES = "hidden h-(--ks-bottom-nav-height) [html:not(.hotwire-native)_body:has(.ks-bottom-nav)_&]:block"

      def initialize(native: false, form: nil, label: nil)
        @native = native
        @form = form
        @label = label
      end

      def render?
        @form || content_for?(:mobile_action_url)
      end

      def call
        safe_join([ tag.div(class: bar_classes) { render button }, spacer ])
      end

      private

      def bar_classes
        @native ? NATIVE_BAR_CLASSES : BAR_CLASSES
      end

      def spacer
        tag.div(class: @native ? NATIVE_SPACER_CLASSES : SPACER_CLASSES, inert: true, data: { bottom_action_spacer: true }) do
          safe_join([ tag.div(class: "#{bar_classes} #{BAR_COPY_CLASSES}") { render button }, tag.div(class: @native ? NATIVE_TAB_BAR_ROOM_CLASSES : TAB_BAR_ROOM_CLASSES) ])
        end
      end

      def button
        return ButtonComponent.new(label: @label, form: @form, full_width: true) if @form

        ButtonComponent.new(label: content_for(:mobile_action_label), href: content_for(:mobile_action_url), method: action_method, confirm: content_for(:mobile_action_confirm), full_width: true)
      end

      def action_method
        content_for?(:mobile_action_method) ? content_for(:mobile_action_method).to_sym : :get
      end
    end
  end
end
