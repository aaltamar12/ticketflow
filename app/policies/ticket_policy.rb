class TicketPolicy < ApplicationPolicy
  def index?  = true
  def show?   = admin_or_agent? || own_ticket?
  def create? = true
  def update? = admin_or_agent?
  def assign? = record.persisted? && (user.admin? || user.agent?)
  def close?  = user.admin? || (user.agent? && record.assignee == user)
  def destroy? = user.admin?

  class Scope < Scope
    def resolve
      scope.visible_to(user)
    end
  end

  private

  def admin_or_agent? = user.admin? || user.agent?
  def own_ticket? = record.requester == user
end
