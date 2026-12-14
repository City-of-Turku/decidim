# frozen_string_literal: true

require "rails_helper"
require "decidim/api/test/type_context"

module Decidim
  module Proposals
    describe ProposalMutationType do
      include_context "with a graphql class type"

      let(:current_user) { create(:user, :confirmed, organization: current_organization) }
      let!(:model) { create(:proposal) }
      let(:accepted_state) { create(:proposal_state, :accepted, component: model.component) }
      let(:evaluating_state) { create(:proposal_state, :evaluating, component: model.component) }
      let(:rejected_state) { create(:proposal_state, :rejected, component: model.component) }
      let(:state) { accepted_state.token }

      let(:answer_en) { ::Faker::Lorem.paragraph }
      let(:answer_fi) { ::Faker::Lorem.paragraph }
      let(:answer_sv) { ::Faker::Lorem.paragraph }

      let(:query) do
        %(
          {
            answer(
              input: {
                attributes: {
                  state: "#{state}",
                  answerContent:
                  {
                    en: "#{answer_en}",
                    fi: "#{answer_fi}",
                    sv: "#{answer_sv}"
                  }
                }
              }
            )
            {
              id
              state
              answer {
                translations {
                  locale
                  text
                }
              }
            }
          }
        )
      end

      context "when non admin user is logged in" do
        describe "try to answer the proposal" do
          it "raises error" do
            expect { response }.to raise_error(Decidim::Api::Errors::MutationNotAuthorizedError)
            expect(model.reload.proposal_state).to be_nil
            expect(model.answer).to be_blank
          end
        end
      end

      context "when admin is logged in" do
        let(:current_user) { create(:user, :admin, :confirmed, organization: current_organization) }

        describe "answer to proposal" do
          it "changes proposals state" do
            expect(response["answer"]).to include("id" => model.id.to_s)
            expect(response["answer"]).to include("state" => state)
            expect(response["answer"]["answer"]["translations"]).to include({ "locale" => "en", "text" => answer_en })
            expect(response["answer"]["answer"]["translations"]).to include({ "locale" => "fi", "text" => answer_fi })
            expect(response["answer"]["answer"]["translations"]).to include({ "locale" => "sv", "text" => answer_sv })
            answer = Decidim::Proposals::Proposal.find(model.id).answer
            expect(answer["en"]).to eq(answer_en)
            expect(answer["fi"]).to eq(answer_fi)
            expect(answer["sv"]).to eq(answer_sv)
          end
        end

        describe "add cost" do
          let(:query) do
            %(
              {
                answer(
                  input: {
                    attributes: {
                      state: "accepted"
                      cost: #{cost}
                      costReport: {
                        en: "#{cost_report[:en]}",
                        fi: "#{cost_report[:fi]}",
                        sv: "#{cost_report[:sv]}"
                      }
                      executionPeriod: {
                        en: "#{execution_period[:en]}",
                        fi: "#{execution_period[:fi]}",
                        sv: "#{execution_period[:sv]}"
                      }
                    }
                  }
                )
                {
                  id
                  state
                }
              }
            )
          end
          let(:cost) { ::Faker::Number.between(from: 1, to: 100_000.0).round(2).to_f }
          let(:cost_report) do
            {
              en: ::Faker::Lorem.paragraph,
              fi: ::Faker::Lorem.paragraph,
              sv: ::Faker::Lorem.paragraph
            }
          end
          let(:execution_period) do
            {
              en: ::Faker::Lorem.paragraph,
              fi: ::Faker::Lorem.paragraph,
              sv: ::Faker::Lorem.paragraph
            }
          end

          it "changes proposal's cost" do
            expect(response["answer"]).to include("state" => "accepted")
            expect(response["answer"]).to include("id" => model.id.to_s)
            proposal = Decidim::Proposals::Proposal.find(model.id)
            expect(proposal.cost).to eq(cost)
            expect(proposal.cost_report["en"]).to eq(cost_report[:en])
            expect(proposal.cost_report["fi"]).to eq(cost_report[:fi])
            expect(proposal.cost_report["sv"]).to eq(cost_report[:sv])
            expect(proposal.execution_period["en"]).to eq(execution_period[:en])
            expect(proposal.execution_period["fi"]).to eq(execution_period[:fi])
            expect(proposal.execution_period["sv"]).to eq(execution_period[:sv])
          end
        end
      end
    end
  end
end
