require "rails_helper"

RSpec.describe Tickets::Resolve, "#call" do
  let(:agent)  { create(:user, role: "agent") }
  let(:ticket) { create(:ticket, status: "open") }

  subject(:service) { described_class.new(ticket: ticket, agent: agent, note: "Fixed") }

  it "sets resolved_at" do
    service.call
    expect(ticket.reload.resolved_at).not_to be_nil
  end

  it "sets status to resolved" do
    service.call
    expect(ticket.reload.status).to eq("resolved")
  end

  describe "already resolved" do
    before { ticket.update!(status: "resolved", resolved_at: 1.day.ago) }

    it "returns nil" do
      expect(service.call).to be_nil
    end
  end
end
