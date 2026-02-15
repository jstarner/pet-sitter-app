# Pet Sitter App (LoadUp Coding Challenge)

Rails app for collecting animal-sitting bookings, calculating price, and viewing all bookings in an authenticated admin page.

## Features

- Booking form (server-rendered) with:
  - first name
  - last name
  - animal name
  - animal type (`Dog`, `Cat`, `Pig`)
  - hours requested (`2..8`)
  - date of service (today or future)
- Pricing engine:
  - base charge: `$20`
  - dog: `+$10/hour`
  - cat: `+$5/hour`
  - pig: `+$20/hour`
- Admin bookings page with Rails built-in authentication
- Page-mounted React widget showing pricing preview
- RSpec unit tests (pricing engine) + feature/system tests (booking + admin flows)

## Setup

```bash
bundle install
yarn install
bin/rails db:prepare
bin/rails db:seed
```

## Run App

```bash
bin/dev
```

Visit:
- Booking form: `http://localhost:3000/`
- Admin sign-in: `http://localhost:3000/session/new`
- Admin bookings: `http://localhost:3000/admin/bookings`

Default seeded admin credentials:
- Email: `admin@example.com`
- Password: `password123`

Override with env vars before seeding:
- `ADMIN_EMAIL`
- `ADMIN_PASSWORD`

## Run Tests

```bash
bundle exec rspec
```
