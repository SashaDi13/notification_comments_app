# Notification Comments App

A Ruby on Rails 8 application with Postgres, TailwindCSS, Stimulus, Turbo, Devise authentication, and Meilisearch full‑text search.

---

##  Features
- Rails 8.1 with Turbo & Stimulus  
- TailwindCSS for styling  
- Devise for authentication  
- Postgres database  
- Meilisearch for fast full‑text search  
- RSpec, FactoryBot, and Capybara for testing  
- Docker & docker‑compose setup for local development  
- RuboCop for linting and code style  

---

## Requirements
- Docker & Docker Compose installed  
- Ruby and Bundler (optional, if you want to run outside Docker)  

---

##  Setup

### 1. Clone the repository
```bash
git clone https://github.com/yourname/notification_comments_app.git
cd notification_comments_app


## Environment variables

Create a `.env` file:

```env
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
POSTGRES_DB=notification_comments_app_development

MEILISEARCH_URL=http://meilisearch:7700
MEILISEARCH_API_KEY=masterKey



## Start application

```bash
docker-compose up --build


## Database setup

```bash
docker-compose run web bin/rails db:prepare


## Assets (TailwindCSS)

```bash
docker-compose run web bin/rails tailwindcss:build


## Search (Meilisearch)

# Reindex data:

```bash
docker-compose run web bin/rails meilisearch:reindex

Search endpoint:

```bash
GET /comments/search?q=keyword


## Testing

# Run tests inside Docker:

```bash
docker-compose run web bundle exec rspec