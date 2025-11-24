Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2,
           ENV["GOOGLE_CLIENT_ID"],
           ENV["GOOGLE_CLIENT_SECRET"],
           {
             scope: "email,profile",
             prompt: "select_account",
             hd: "tamu.edu" # Restrict to tamu.edu domain
           }
end

# Configure OmniAuth to handle CSRF protection
OmniAuth.config.allowed_request_methods = [ :post, :get ]
OmniAuth.config.silence_get_warning = true

# Disable CSRF protection in development and test environments
# In production, you should use proper CSRF protection
unless Rails.env.production?
  OmniAuth.config.request_validation_phase = nil
end

# Enable test mode in test environment
if Rails.env.test?
  OmniAuth.config.test_mode = true
end
