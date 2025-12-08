require 'rails_helper'

# Profile editing now lives in ProfilesController
RSpec.describe ProfilesController, type: :controller do
  let(:user_with_role) { create(:user, role: 'student') }

  before do
    session[:user_id] = user_with_role.id
  end

  describe 'GET #edit' do
    it 'renders the edit template' do
      get :edit
      expect(response).to render_template(:edit)
      expect(assigns(:user)).to eq(user_with_role)
    end

    context 'when user is not logged in' do
      before { session[:user_id] = nil }

      it 'redirects to root path' do
        get :edit
        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe 'PATCH #update' do
    context 'with valid params' do
      it 'updates user profile and redirects to dashboard' do
        patch :update, params: { user: { first_name: 'Alice', last_name: 'Smith' } }

        expect(user_with_role.reload.first_name).to eq('Alice')
        expect(user_with_role.reload.last_name).to eq('Smith')
        expect(response).to redirect_to(dashboard_path)
      end

      it 'does not allow role changes' do
        patch :update, params: { user: { first_name: 'Alice', role: 'moderator' } }

        expect(user_with_role.reload.role).to eq('student')
        expect(response).to redirect_to(dashboard_path)
      end
    end

    context 'when user is not logged in' do
      before { session[:user_id] = nil }

      it 'redirects to root path' do
        patch :update, params: { user: { first_name: 'Alice' } }
        expect(response).to redirect_to(root_path)
      end
    end
  end
end
