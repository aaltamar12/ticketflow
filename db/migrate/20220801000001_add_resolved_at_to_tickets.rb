class AddResolvedAtToTickets < ActiveRecord::Migration[7.0]
  def change
    add_column :tickets, :resolved_at, :datetime
    add_column :tickets, :resolution_note, :text
    add_index  :tickets, :resolved_at
    add_index  :tickets, [:status, :priority]
  end
end
