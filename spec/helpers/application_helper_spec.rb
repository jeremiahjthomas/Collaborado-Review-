require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  describe '#can_manage_courses?' do
    context 'when user is a professor' do
      it 'returns true' do
        user = create(:user, role: 'professor')
        expect(helper.can_manage_courses?(user)).to be true
      end
    end

    context 'when user is a TA' do
      it 'returns false' do
        user = create(:user, role: 'ta')
        expect(helper.can_manage_courses?(user)).to be false
      end
    end

    context 'when user is a student' do
      it 'returns false' do
        user = create(:user, role: 'student')
        expect(helper.can_manage_courses?(user)).to be false
      end
    end

    context 'when user has no role' do
      it 'returns false' do
        user = create(:user, role: nil)
        expect(helper.can_manage_courses?(user)).to be false
      end
    end

    context 'when role changes' do
      it 'reflects new permissions immediately' do
        user = create(:user, role: 'professor')
        expect(helper.can_manage_courses?(user)).to be true

        user.update!(role: 'student')
        expect(helper.can_manage_courses?(user)).to be false

        user.update!(role: 'professor')
        expect(helper.can_manage_courses?(user)).to be true
      end
    end
  end
end
