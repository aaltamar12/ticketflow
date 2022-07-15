class User < ApplicationRecord
  has_secure_password

  ROLES = %w[admin agent customer].freeze
  enum role: ROLES.zip(ROLES).to_h

  validates :email, presence: true, uniqueness: true,
    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :role, inclusion: { in: ROLES }

  def admin?  = role == "admin"
  def agent?  = role == "agent"
  def customer? = role == "customer"
end
