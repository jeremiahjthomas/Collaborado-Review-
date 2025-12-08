RSpec.configure do |config|
  config.before(:each) do
    OmniAuth.config.test_mode = true
    # Disable CSRF protection for OAuth in tests
    OmniAuth.config.request_validation_phase = nil
  end

  config.after(:each) do
    OmniAuth.config.mock_auth[:google_oauth2] = nil
  end
end
