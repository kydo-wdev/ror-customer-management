# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

# Customer Management Application (Ruby on Rails)

## Requirements
- Ruby 3.x
- Rails 8.x
- Supabase PostgreSQL credentials in `.env`

## Setup
1. Install dependencies:
   ```bash
   bundle install
   ```
2. Configure Supabase credentials in `.env`:
   ```env
   SUPABASE_DB_HOST=your-host.supabase.com
   SUPABASE_DB_PORT=5432
   SUPABASE_DB_NAME=postgres
   SUPABASE_DB_USER=your-user
   SUPABASE_DB_PASSWORD=your-password
   ```
3. Run database migration:
   ```bash
   rails db:migrate
   ```

## Running the App
Start the Rails server:
```bash
rails server
```
Visit [http://localhost:3000/customers](http://localhost:3000/customers) for the web UI.

## API Endpoints
- `GET    /customers`         - List customers
- `POST   /customers`         - Create customer
- `GET    /customers/:id`     - Show customer
- `PATCH  /customers/:id`     - Update customer
- `DELETE /customers/:id`     - Delete customer

## Testing
Run all tests (use development DB for Supabase):
```bash
RAILS_ENV=development rails test
```

## Notes
- `.env` is ignored by git; never commit secrets.
- Supabase session pooler does not support test DB management, so tests run in development DB.
- All CRUD and validations are covered by automated tests.
