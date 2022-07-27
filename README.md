# Ticketflow

Role-based IT ticket management system with Pundit policies.

## Stack
Ruby 3.1, Rails 7, PostgreSQL, Pundit, Sidekiq

## Setup
```bash
bundle install
cp .env.example .env
bin/rails db:create db:migrate db:seed
bin/rails s
```

## Roles
`admin`, `agent`, `user`

## Environment Variables
See `.env.example`.
