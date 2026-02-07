# README

This README would normally document whatever steps are necessary to get the
application up and running.

## Docker development

Edit code on your machine and see changes in the container (Rails reloads in development):

```bash
# First time (or after Gemfile change): build the image
docker compose build

# Start the app (pass your master key)
RAILS_MASTER_KEY=$(cat config/master.key) docker compose up -d

# Open http://localhost:3000
# Edit files locally; reload the page to see changes.

# View logs
docker compose logs -f web

# Stop
docker compose down
```

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
