# frozen_string_literal: true

module KeystoneUi
  class NavigationGroup
    Tab = Struct.new(:key, :label, :href, :permitted, :count, :stays_first, keyword_init: true) do
      def href_for(view)
        href.respond_to?(:call) ? href.call(view) : href
      end

      def count_for(view)
        count&.call(view)
      end

      def stays_first?
        stays_first == true
      end
    end

    attr_reader :label, :tabs

    def initialize(label, standalone: false)
      @label = label
      @standalone = standalone
      @tabs = []
    end

    def standalone?
      @standalone
    end

    def tabs_permitted_for(view)
      tabs.select { |tab| tab.permitted.call(view) }
    end

    def tab(key, label:, href:, permitted:, count: nil, stays_first: false)
      @tabs << Tab.new(key: key, label: label, href: href, permitted: permitted, count: count, stays_first: stays_first)
    end
  end
end
