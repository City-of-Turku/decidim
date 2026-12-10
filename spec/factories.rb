# frozen_string_literal: true

require "decidim/core/test/factories"
require "decidim/participatory_processes/test/factories"
require "decidim/accountability/test/factories"
require "decidim/budgets/test/factories"
require "decidim/proposals/test/factories"

# Modify organization factory because core tries to set available locales to include :ca which is not part of this app
FactoryBot.modify do
  factory :organization do
    available_locales { [:fi, :en, :sv] }
    default_locale { :fi }
  end
end
