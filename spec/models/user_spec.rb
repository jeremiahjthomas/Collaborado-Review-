require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'default role' do
    it 'sets role to student for new users' do
      user = User.new(
        email: 'test@tamu.edu',
        first_name: 'Test',
        last_name: 'User'
      )
      expect(user.role).to eq('student')
    end
  end

  describe 'role methods' do
    it 'correctly identifies student role' do
      user = create(:user, role: 'student')
      expect(user.student?).to be true
      expect(user.moderator?).to be false
      expect(user.admin?).to be false
    end

    it 'correctly identifies moderator role' do
      user = create(:user, role: 'moderator')
      expect(user.student?).to be false
      expect(user.moderator?).to be true
      expect(user.admin?).to be false
    end

    it 'correctly identifies admin role' do
      user = create(:user, role: 'admin')
      expect(user.student?).to be false
      expect(user.moderator?).to be false
      expect(user.admin?).to be true
    end
  end
end
