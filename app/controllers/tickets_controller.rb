class TicketsController < ApplicationController
  include Pundit::Authorization

  before_action :set_ticket, only: [:show, :update, :assign, :close, :destroy]

  def index
    tickets = policy_scope(Ticket).order(created_at: :desc)
    render json: tickets
  end

  def create
    ticket = Ticket.create!(ticket_params.merge(requester: current_user, status: :open))
    render json: ticket, status: :created
  end

  def assign
    authorize @ticket
    @ticket.update!(assignee_id: params[:assignee_id], status: :in_progress)
    render json: @ticket
  end

  def close
    authorize @ticket
    @ticket.update!(status: :closed)
    render json: @ticket
  end

  def destroy
    authorize @ticket
    @ticket.destroy!
    head :no_content
  end

  private

  def set_ticket
    @ticket = Ticket.find(params[:id])
    authorize @ticket
  end

  def ticket_params
    params.require(:ticket).permit(:title, :body, :priority)
  end
end
