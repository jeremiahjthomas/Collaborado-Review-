require 'rails_helper'

RSpec.describe "Dashboard", type: :request do
  describe 'GET /dashboard' do
    context 'when user is logged in' do
      it 'returns http success' do
        user = sign_in_user
        # The sign_in_user helper triggers OAuth callback which redirects to dashboard
        # Follow the redirect to actually test the dashboard page
        follow_redirect!
        expect(response).to have_http_status(:success)
        expect(response.body).to include('Dashboard')
      end
    end

    context 'when user is not logged in' do
      it 'redirects to root page' do
        get '/dashboard'
        expect(response).to redirect_to(root_path)
        expect(flash[:alert]).to include('Please sign in')
      end
    end
  end
end
