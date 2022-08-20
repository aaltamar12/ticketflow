class TicketAssignmentMailer < ApplicationMailer
  def assigned(ticket)
    @ticket  = ticket
    @agent   = ticket.assignee
    @url     = ticket_url(ticket)

    mail(
      to:      @agent.email,
      subject: "[Ticketflow] Ticket ##{ticket.id} assigned to you: #{ticket.title}"
    )
  end

  def resolved(ticket)
    @ticket   = ticket
    @reporter = ticket.reporter

    mail(
      to:      @reporter.email,
      subject: "[Ticketflow] Your ticket ##{ticket.id} has been resolved"
    )
  end
end
