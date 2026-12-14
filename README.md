# Yo It's Food

A restaurant review site built with Ruby on Rails for my CISY 8403 capstone (Ruby on Rails Lab). The restaurants are fictional.

**Live site:** https://restaurant-reviews.greenmushroom-907fb45d.eastus.azurecontainerapps.io

## What it does

- Anyone can browse restaurants and read reviews without an account
- Users can sign up and log in to write reviews
- Logged in users can add, edit, and delete their own reviews (not anyone else's)
- Star ratings, average scores, and a landing page with top rated spots and latest reviews

## Built with

- Ruby 3.4 and Rails 8.1
- Rails' built-in authentication (bcrypt password hashing)
- PostgreSQL locally, SQLite in production
- Plain CSS, no framework
- Docker, deployed to Azure Container Apps

## Security and accessibility

- Users can only change their own reviews, checked on the server
- CSRF protection, escaped output, Content Security Policy, and rate limits on sign up and reviews
- Brakeman security scan: no warnings
- Skip link, keyboard focus outlines, screen reader labels on star ratings, and reduced motion support

## Run it locally

```bash
bundle install
bin/rails db:prepare
bin/rails db:seed
bin/rails server
```

Then open http://localhost:3000. In development you can log in with `demo@example.com` / `password`.

## Run the tests

```bash
bin/rails test
```

## Photos

Restaurant photos are from Unsplash and free to use under the Unsplash License.
