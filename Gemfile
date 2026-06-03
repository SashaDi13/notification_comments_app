source "https://rubygems.org"

gem "rails", "~> 8.1.3"

gem "propshaft"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

gem "devise"
gem "simple_form"

gem "tzinfo-data", platforms: %i[ windows jruby ]

gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

gem "bootsnap", require: false

gem "kamal", require: false

gem "thruster", require: false

gem "image_processing", "~> 2.0"

gem "tailwindcss-rails"

gem "ransack"
gem "kaminari"

gem "foreman"
gem "inline_svg"

gem "meilisearch-rails"


group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  gem "bundler-audit", require: false

  gem "brakeman", require: false

  gem "rubocop-rails-omakase", require: false
  gem "rspec-rails", "~> 7.0"

  gem "annotaterb"
  gem 'factory_bot_rails'
  gem 'faker'
  gem "shoulda-matchers"
end

group :development do
  gem "web-console"

  gem "rubocop", require: false
  gem "rubocop-rails", require: false
  gem "rubocop-performance", require: false
  gem "rubocop-rspec", require: false
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
