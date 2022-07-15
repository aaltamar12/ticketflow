# Ticket System with Roles

Role-based ticket system: Admin, Agent, Customer. Pundit policies enforce access per role.

## Roles
- **Admin**: full access, can reassign, close, delete
- **Agent**: can view assigned tickets, add comments, update status
- **Customer**: can create tickets, view own tickets only

## Stack
- Ruby 3.2 / Rails 7
- PostgreSQL
- Pundit authorization
- JWT authentication

## Setup
```bash
bundle install && rails db:create db:migrate && rails s
```
