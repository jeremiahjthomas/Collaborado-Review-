require 'rails_helper'

RSpec.describe Admin::UsersController, type: :controller do
  let(:admin_user) { create(:user, role: 'admin') }
  let(:regular_user) { create(:user, role: 'student') }
  let(:moderator_user) { create(:user, role: 'moderator') }
  let(:another_admin) { create(:user, role: 'admin') }
  let(:user_without_role) { create(:user, role: nil) }

  describe 'GET #index' do
    context 'when logged in as admin' do
      before { session[:user_id] = admin_user.id }

      it 'returns a successful response' do
        get :index
        expect(response).to be_successful
      end

      it 'assigns @users' do
        get :index
        expect(assigns(:users)).to include(admin_user)
      end

      it 'renders the index template' do
        get :index
        expect(response).to render_template(:index)
      end

      context 'with role filter' do
        before do
          regular_user
          moderator_user
        end

        it 'filters users by student role' do
          get :index, params: { role: 'student' }
          expect(assigns(:users)).to include(regular_user)
          expect(assigns(:users)).not_to include(moderator_user)
        end

        it 'filters users by moderator role' do
          get :index, params: { role: 'moderator' }
          expect(assigns(:users)).to include(moderator_user)
          expect(assigns(:users)).not_to include(regular_user)
        end

        it 'filters users with no role set' do
          user_without_role
          get :index, params: { role: 'none' }
          expect(assigns(:users)).to include(user_without_role)
          expect(assigns(:users)).not_to include(regular_user)
        end
      end

      context 'with search filter' do
        let!(:john_user) { create(:user, first_name: 'John', last_name: 'Smith', email: 'john.smith@tamu.edu') }
        let!(:jane_user) { create(:user, first_name: 'Jane', last_name: 'Doe', email: 'jane.doe@tamu.edu') }

        it 'searches by first name' do
          get :index, params: { search: 'John' }
          expect(assigns(:users)).to include(john_user)
          expect(assigns(:users)).not_to include(jane_user)
        end

        it 'searches by last name' do
          get :index, params: { search: 'Doe' }
          expect(assigns(:users)).to include(jane_user)
          expect(assigns(:users)).not_to include(john_user)
        end

        it 'searches by email' do
          get :index, params: { search: 'john.smith' }
          expect(assigns(:users)).to include(john_user)
          expect(assigns(:users)).not_to include(jane_user)
        end

        it 'searches case-insensitively' do
          get :index, params: { search: 'JOHN' }
          expect(assigns(:users)).to include(john_user)
        end
      end
    end

    context 'when logged in as non-admin' do
      before { session[:user_id] = regular_user.id }

      it 'redirects to dashboard with alert' do
        get :index
        expect(response).to redirect_to(dashboard_path)
        expect(flash[:alert]).to eq('You are not authorized to access this page.')
      end
    end

    context 'when not logged in' do
      it 'redirects to root path' do
        get :index
        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe 'GET #edit' do
    context 'when logged in as admin' do
      before { session[:user_id] = admin_user.id }

      it 'returns a successful response' do
        get :edit, params: { id: regular_user.id }
        expect(response).to be_successful
      end

      it 'assigns @user' do
        get :edit, params: { id: regular_user.id }
        expect(assigns(:user)).to eq(regular_user)
      end

      it 'renders the edit template' do
        get :edit, params: { id: regular_user.id }
        expect(response).to render_template(:edit)
      end
    end

    context 'when logged in as non-admin' do
      before { session[:user_id] = regular_user.id }

      it 'redirects to dashboard with alert' do
        get :edit, params: { id: moderator_user.id }
        expect(response).to redirect_to(dashboard_path)
        expect(flash[:alert]).to eq('You are not authorized to access this page.')
      end
    end

    context 'when not logged in' do
      it 'redirects to root path' do
        get :edit, params: { id: regular_user.id }
        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe 'PATCH #update' do
    context 'when logged in as admin' do
      before { session[:user_id] = admin_user.id }

      it 'updates the user role' do
        patch :update, params: { id: regular_user.id, user: { role: 'moderator' } }
        expect(regular_user.reload.role).to eq('moderator')
      end

      it 'redirects to admin users path with notice' do
        patch :update, params: { id: regular_user.id, user: { role: 'moderator' } }
        expect(response).to redirect_to(admin_users_path)
        expect(flash[:notice]).to eq('User role updated successfully.')
      end

      it 'can update user to admin role' do
        patch :update, params: { id: regular_user.id, user: { role: 'admin' } }
        expect(regular_user.reload.role).to eq('admin')
      end

      it 'can update user to student role' do
        patch :update, params: { id: moderator_user.id, user: { role: 'student' } }
        expect(moderator_user.reload.role).to eq('student')
      end

      context 'with invalid role' do
        it 'does not update the user' do
          patch :update, params: { id: regular_user.id, user: { role: 'invalid_role' } }
          expect(regular_user.reload.role).to eq('student')
        end

        it 'renders the edit template with unprocessable entity status' do
          patch :update, params: { id: regular_user.id, user: { role: 'invalid_role' } }
          expect(response).to have_http_status(:unprocessable_entity)
          expect(response).to render_template(:edit)
        end
      end
    end

    context 'when logged in as non-admin' do
      before { session[:user_id] = regular_user.id }

      it 'redirects to dashboard with alert' do
        patch :update, params: { id: moderator_user.id, user: { role: 'student' } }
        expect(response).to redirect_to(dashboard_path)
        expect(flash[:alert]).to eq('You are not authorized to access this page.')
      end

      it 'does not update the user role' do
        patch :update, params: { id: moderator_user.id, user: { role: 'student' } }
        expect(moderator_user.reload.role).to eq('moderator')
      end
    end

    context 'when not logged in' do
      it 'redirects to root path' do
        patch :update, params: { id: regular_user.id, user: { role: 'moderator' } }
        expect(response).to redirect_to(root_path)
      end
    end
  end
end
