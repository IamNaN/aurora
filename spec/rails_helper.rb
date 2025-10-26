require "simplecov"
SimpleCov.start "rails" do
  add_filter "/bin/"
  add_filter "/channels/"
  add_filter "/db/"
  add_filter "/jobs/"
  add_filter "/spec/"
  add_filter "/vendor/"
end

require 'spec_helper'
ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'

abort("The Rails environment is running in production mode!") if Rails.env.production?
require 'rspec/rails'
require "capybara/cuprite"
require "rack_session_access/capybara"
require "factory_bot"
require 'database_cleaner/active_record'
DatabaseCleaner.strategy = :truncation

Rails.root.glob('spec/support/**/*.rb').sort_by(&:to_s).each { |f| require f }

begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

Capybara.javascript_driver = :cuprite
Capybara.register_driver(:cuprite) do |app|
  Capybara::Cuprite::Driver.new(app, window_size: [ 1200, 800 ])
end

Shoulda::Matchers.configure do |config|
  config.integrate do |with|
    with.test_framework :rspec
    with.library :rails
  end
end

RSpec.configure do |config|
  config.include Rails.application.routes.url_helpers
  config.include FactoryBot::Syntax::Methods
  # config.use_transactional_fixtures = true
  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!
  config.include FeatureHelpers, type: :feature
  # config.filter_gems_from_backtrace("gem name")

  config.before(:all) do
    if Rails.env.test?
      FileUtils.rm_rf(Dir["#{Rails.root}/public/uploads/[^.]*"])
      FileUtils.rm_rf(Dir["#{Rails.root}/coverage/*"])
    end
  end

  config.after(:all) do
    if Rails.env.test? || Rails.env.cucumber?
      FileUtils.rm_rf(Dir["#{Rails.root}/public/uploads/[^.]*"])
    end
  end

  config.before(:suite) do
    DatabaseCleaner[:active_record].strategy = :truncation
  end

  config.before(:each) do
    DatabaseCleaner.start
  end

  config.after(:each) do
    DatabaseCleaner.clean
  end
end
