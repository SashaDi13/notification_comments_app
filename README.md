# Rails Comments & Notifications App

A basic Rails 8 application with user authentication, comments, notifications, and search.

## Features
- User authentication (Devise or similar)
- Create, edit, delete comments
- Mention users in comments by `@username`
- Notifications when mentioned
- Mark notifications as read
- Search comments by body using Meilisearch
- TailwindCSS recommended for styling

## Requirements
- Rails 8
- Auth framework (Devise, rails-auth, etc.)
- Meilisearch

## Getting Started
```bash
bundle install
rails db:create db:migrate
rails s
