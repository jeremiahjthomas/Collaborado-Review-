module AuthenticationHelpers
  def sign_in_user(user = nil)
    user ||= create(:user)
    
    OmniAuth.config.test_mode = true
    OmniAuth.config.mock_auth[:google_oauth2] = OmniAuth::AuthHash.new({
      provider: 'google_oauth2',
      uid: user.google_uid || '123456789',
      info: {
        name: user.full_name,
        email: user.email
      }
    })
    
    # Use the correct callback route
    get '/auth/google_oauth2/callback'
    user
  end
end

RSpec.configure do |config|
  config.include AuthenticationHelpers, type: :request
end