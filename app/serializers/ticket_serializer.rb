class TicketSerializer
  FIELDS = %i[id title description status priority created_at resolved_at].freeze

  def initialize(ticket)
    @ticket = ticket
  end

  def as_json(*)
    FIELDS.each_with_object({}) { |f, h| h[f] = @ticket.public_send(f) }.merge(
      assignee:   @ticket.assignee&.slice(:id, :name, :email),
      reporter:   @ticket.reporter&.slice(:id, :name),
      tags:       @ticket.tags.map(&:name)
    )
  end
end
