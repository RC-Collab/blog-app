# Rails Social Blog

A Rails 8.1 blog application with Devise authentication, rich text posts, multi-image uploads, comments, likes, notifications, profiles, search/filtering, and an admin dashboard.

## Stack

- Ruby 3.2.11
- Rails 8.1.3
- Devise authentication
- Action Text for rich post bodies
- Active Storage for post images and user avatars
- Pagy pagination
- Bootstrap 5 styling
- SQLite for development/test
- PostgreSQL for production

## Setup

```bash
bundle install
npm install
bin/rails db:prepare
npm run build:css
bin/rails server
```

Open `http://127.0.0.1:3000`.

## Useful Commands

```bash
bin/rails db:migrate
bin/rails test
npm run build:css
bin/rails routes
```

## Feature Tests

1. Sign up, then edit `/profile` to add name, avatar, address, contact number, gender, and bio.
2. Create a post with title, rich text body, and multiple images.
3. Open a post and verify the image carousel, image counter, likes, comments, edit, and delete actions.
4. Use the feed search box, date filter, and sort dropdown on `/` or `/posts`.
5. Like or comment on another user's post, then check the author's notification bell.
6. Set a user as admin in Rails console with `User.find_by(email: "...").update!(admin: true)`, then open `/admin`.

## Render Deployment

1. Push the project to GitHub.
2. Create a PostgreSQL database on Render.
3. Create a Web Service from the repository.
4. Use these settings:
   - Build command: `bundle install && npm install && npm run build:css && bin/rails assets:precompile`
   - Start command: `bundle exec puma -C config/puma.rb`
5. Add environment variables:
   - `RAILS_MASTER_KEY`: value from `config/master.key`
   - `DATABASE_URL`: Render PostgreSQL internal database URL
   - `RAILS_ENV`: `production`
   - `RAILS_SERVE_STATIC_FILES`: `true`
6. Run migrations from Render shell or release command:

```bash
bin/rails db:migrate
```

## Admin

Admins can access `/admin`, view stats, manage users, delete posts, and delete comments. Promote a user from console:

```ruby
User.find_by(email: "admin@example.com").update!(admin: true)
```
