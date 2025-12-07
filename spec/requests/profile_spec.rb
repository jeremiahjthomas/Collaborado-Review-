require 'rails_helper'

RSpec.describe "Profile", type: :request do
  let(:student) { create(:user, role: 'student') }

  def login_as(u)
    allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(u)
  end

  describe "PATCH /profile (edit profile)" do
    it "updates names but not role" do
      login_as(student)
      patch profile_path, params: { user: { first_name: 'Alice', last_name: 'Smith' } }
      expect(response).to redirect_to(dashboard_path)
      student.reload
      expect(student.first_name).to eq('Alice')
      expect(student.role).to eq('student')
    end
  end
end
