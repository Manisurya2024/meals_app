source "https://rubygems.org"

ruby "3.4.8"

# Rails
gem "rails", "~> 8.1.2"

# Web server used by Heroku
gem "puma", ">= 5.0"

# Frontend / assets / turbo
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

# Asset pipeline (safe default)
gem "sprockets-rails"

# Image processing (optional)
gem "image_processing", "~> 1.2"

# Timezone data (Windows)
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Speed up boots (optional)
gem "bootsnap", require: false

# HTTP client for your API calls
gem "httparty"

# Optional: Bootstrap & Sass integration (if you prefer gem-based bootstrap)
gem "bootstrap", "~> 5.3"
gem "sassc-rails"

# Use sqlite locally (dev + test)
group :development, :test do
  gem "sqlite3", ">= 2.1"

  # Debugging / dev helpers
  gem "debug", platforms: %i[ mri windows ]
  gem "web-console"
  gem "listen"
end

# Gems needed only for tests
group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

# Use PostgreSQL on Heroku (production)
group :production do
  gem "pg"
end