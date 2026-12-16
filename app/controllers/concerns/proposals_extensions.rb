# frozen_string_literal: true

# Customizes the proposals controller
module ProposalsExtensions
  extend ActiveSupport::Concern

  included do
    private

    def default_filter_params
      {
        search_text_cont: "",
        activity: "all",
        related_to: "",
        with_any_state: %w(accepted evaluating rejected state_not_published),
        with_any_taxonomies: nil,
        with_any_origin: nil,
        type: "all"
      }
    end
  end
end
