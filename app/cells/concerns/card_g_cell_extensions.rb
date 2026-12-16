# frozen_string_literal: true

module CardGCellExtensions
  extend ActiveSupport::Concern

  included do
    def title_class
      "#{highlight? ? "h3" : "h4"} text-[#006bb6]"
    end
  end
end
