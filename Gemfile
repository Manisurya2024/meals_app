source "https://rubygems.org"
ruby "3.2.2"

# Rails
gem "rails", "~> 7.1.0"

# Web server (required for Heroku)
gem "puma", ">= 5.0"

# Database
group :development, :test do
  gem "sqlite3", ">= 2.1"
end

group :production do
  gem "pg"
end

# Frontend / Assets
gem "sprockets-rails"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

# Passwords / Auth
gem "bcrypt", "~> 3.1.7"

# Timezone data (Windows fix)
gem "tzinfo-data", platforms: %i[ mingw mswin x64_mingw jruby ]

# Boot speed
gem "bootsnap", require: false

# Image processing (optional but safe)
gem "image_processing", "~> 1.2"

group :development, :test do
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
end

group :development do
  gem "web-console"
  gem "listen"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end