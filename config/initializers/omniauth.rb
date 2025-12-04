Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2,
           ENV["GOOGLE_CLIENT_ID"],
           ENV["GOOGLE_CLIENT_SECRET"],
           {
             scope: "email,profile",
             prompt: "select_account",
             hd: "tamu.edu", # Restrict to Texas A&M accounts
             provider_ignores_state: true
           }
end

# Allow GET requests (required for Google OAuth redirects)
OmniAuth.config.allowed_request_methods = [ :get ]

# Silence Rails GET warnings
OmniAuth.config.silence_get_warning = true

# Disable CSRF token validation for OmniAuth (fixes InvalidAuthenticityToken)
OmniAuth.config.request_validation_phase = nil

# Test mode
if Rails.env.test?
  OmniAuth.config.test_mode = true
end
