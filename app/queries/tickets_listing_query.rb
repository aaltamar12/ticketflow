class TicketsListingQuery
  def initialize(scope = Ticket.all)
    @scope = scope
  end

  def call
    @scope
      .includes(:assignee, :reporter, :tags, :comments)
      .order(priority: :desc, created_at: :desc)
  end
end
