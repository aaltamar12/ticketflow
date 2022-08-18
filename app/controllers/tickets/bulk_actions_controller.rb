module Tickets
  class BulkActionsController < ApplicationController
    before_action :require_agent!

    def update
      tickets = current_workspace.tickets.where(id: params[:ticket_ids])
      case params[:action_type]
      when "close"
        tickets.update_all(status: "closed", resolved_at: Time.current)
      when "assign"
        tickets.update_all(assignee_id: params[:assignee_id])
      when "escalate"
        tickets.update_all(priority: "high")
      else
        render json: { error: "Unknown action" }, status: :unprocessable_entity
        return
      end
      render json: { updated: tickets.count }
    end
  end
end
