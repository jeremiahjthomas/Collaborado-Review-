require 'rails_helper'

# The role selection/edit flow now lives in ProfilesController
RSpec.describe ProfilesController, type: :controller do
  let(:user) { create(:user, role: nil) }
  let(:user_with_role) { create(:user, role: 'professor') }

  before do
    session[:user_id] = user.id
  end

  describe 'GET #select_role' do
    context 'when user has no role' do
      it 'renders the select_role template' do
        get :select_role
        expect(response).to render_template(:select_role)
        expect(assigns(:user)).to eq(user)
      end
    end

    context 'when user already has a role and wants to change it' do
      before { session[:user_id] = user_with_role.id }

      it 'allows access to change role' do
        get :select_role
        expect(response).to redirect_to(dashboard_path)
      end
    end

    context 'when user is not logged in' do
      before { session[:user_id] = nil }

      it 'redirects to root path' do
        get :select_role
        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe 'PATCH #update' do
    context 'with valid role' do
      it 'updates user role and redirects to dashboard' do
        @request.path = select_role_path
        patch :update, params: { user: { role: 'professor' } }

        expect(user.reload.role).to eq('professor')
        expect(response).to redirect_to(dashboard_path)
      end
    end

    context 'when changing existing role' do
      before { session[:user_id] = user_with_role.id }

      it 'does not change role and redirects' do
        patch :update, params: { user: { role: 'student' } }

        expect(user_with_role.reload.role).to eq('professor')
        expect(response).to redirect_to(dashboard_path)
      end
    end

    context 'with invalid role' do
      it 'does not update role and renders select_role' do
        @request.path = select_role_path
        patch :update, params: { user: { role: 'invalid_role' } }

        expect(user.reload.role).to be_nil
        expect(response).to have_http_status(:unprocessable_entity)
        expect(response).to render_template(:select_role)
      end
    end

    context 'with no role parameter' do
      it 'does not update role and renders select_role' do
        @request.path = select_role_path
        patch :update, params: { user: { role: '' } }

        expect(user.reload.role).to be_nil
        expect(response).to have_http_status(:unprocessable_entity)
        expect(response).to render_template(:select_role)
      end
    end

    context 'when user is not logged in' do
      before { session[:user_id] = nil }

      it 'redirects to root path' do
        patch :update, params: { user: { role: 'professor' } }
        expect(response).to redirect_to(root_path)
      end
    end
  end
end
