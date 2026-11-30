# frozen_string_literal: true

module Keystone
  module Ui
    class SearchSelectComponent < ViewComponent::Base
      WRAPPER_CLASSES = "ks-form-field relative"
      LABEL_CLASSES = "ks-label"
      LIST_CLASSES = "ks-menu absolute z-10 w-full hidden"

      attr_reader :placeholder, :new_name, :name, :label, :url, :selected_id, :selected_label, :new_label

      def initialize(name:, label:, url:, selected_id: nil, selected_label: nil, new_label: nil, placeholder: nil, new_name: nil)
        @name = name
        @label = label
        @url = url
        @selected_id = selected_id
        @selected_label = selected_label
        @new_label = new_label
        @placeholder = placeholder
        @new_name = new_name
      end

      def input_id = "#{name.to_s.gsub(/[^\w]+/, "_").delete_suffix("_")}_search"
    end
  end
end
