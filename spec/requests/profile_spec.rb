require 'rails_helper'

RSpec.describe "Profile", type: :request do
  let(:user) { create(:user, role: nil) }
  let(:student) { create(:user, role: 'student') }

  def login_as(u)
    allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(u)
  end

  describe "GET /select_role" do
    it "shows role selection for new user" do
      login_as(user)
      get select_role_path
      expect(response).to have_http_status(:success)
      expect(response.body).to include("Select Your Role")
    end

    it "redirects existing user with role" do
      login_as(student)
      get select_role_path
      expect(response).to redirect_to(dashboard_path)
    end
  end

  describe "PATCH /profile (first-time role)" do
    it "saves role and redirects to dashboard" do
      login_as(user)
      patch profile_path, params: { user: { role: 'student' }, from_select_role: true }
      expect(response).to redirect_to(dashboard_path)
      expect(user.reload.role).to eq('student')
    end
  end

  describe "PATCH /profile (edit profile)" do
    it "updates names and role" do
      login_as(student)
      patch profile_path, params: { user: { first_name: 'Alice', last_name: 'Smith', role: 'ta' } }
      expect(response).to redirect_to(edit_profile_path)
      student.reload
      expect(student.first_name).to eq('Alice')
      expect(student.role).to eq('ta')
    end
  end
end
