# frozen_string_literal: true

module ProposalsHelperExtensions
  extend ActiveSupport::Concern

  included do
    def proposal_has_costs?
      @proposal.cost.present?
    end
  end
end
