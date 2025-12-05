require 'rails_helper'

RSpec.describe RewardsController, type: :controller do
  let(:user) { create(:user) }
  let(:course1) { create(:course) }
  let(:course2) { create(:course) }
  let(:channel1) { create(:channel, course: course1) }
  let(:channel2) { create(:channel, course: course2) }

  before do
    session[:user_id] = user.id
  end

  describe 'GET #show' do
    context 'when the user has no posts or comments' do
      it 'assigns an empty hash to @total_upvotes_by_course' do
        get :show
        expect(assigns(:total_upvotes_by_course)).to eq({})
      end
    end

    context 'when the user has posts and comments with upvotes' do
      let!(:post1) { create(:post, user: user, channel: channel1, upvote_count: 3) }
      let!(:post2) { create(:post, user: user, channel: channel2, upvote_count: 5) }
      let!(:comment1) { create(:comment, user: user, post: post1, upvote_count: 2) }
      let!(:comment2) { create(:comment, user: user, post: post2, upvote_count: 4) }

      it 'assigns correct total upvotes by course' do
        get :show
        totals = assigns(:total_upvotes_by_course)
        expect(totals[course1]).to eq(5) # 3 from post + 2 from comment
        expect(totals[course2]).to eq(9) # 5 from post + 4 from comment
      end

      it 'includes all courses the user has participated in' do
        get :show
        totals = assigns(:total_upvotes_by_course)
        expect(totals.keys).to contain_exactly(course1, course2)
      end
    end

    
  end
end
