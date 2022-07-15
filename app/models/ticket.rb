class Ticket < ApplicationRecord
  belongs_to :requester, class_name: "User"
  belongs_to :assignee, class_name: "User", optional: true
  has_many :comments, dependent: :destroy

  enum status: { open: "open", in_progress: "in_progress", resolved: "resolved", closed: "closed" }
  enum priority: { low: "low", medium: "medium", high: "high", urgent: "urgent" }

  validates :title, :body, presence: true
  validates :status, :priority, presence: true

  scope :visible_to, ->(user) {
    case user.role
    when "admin", "agent" then all
    when "customer"       then where(requester: user)
    end
  }
end
