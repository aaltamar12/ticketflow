require "rails_helper"

RSpec.describe Ticket, type: :model do
  subject(:ticket) { build(:ticket) }

  describe "validations" do
    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_presence_of(:status) }
    it { is_expected.to validate_presence_of(:priority) }
  end

  describe "associations" do
    it { is_expected.to belong_to(:assignee).optional }
    it { is_expected.to belong_to(:reporter) }
    it { is_expected.to have_many(:comments) }
    it { is_expected.to have_and_belong_to_many(:tags) }
  end

  describe "#resolved?" do
    it "returns true when resolved_at is set" do
      ticket.resolved_at = 1.hour.ago
      expect(ticket.resolved?).to be true
    end
  end
end
