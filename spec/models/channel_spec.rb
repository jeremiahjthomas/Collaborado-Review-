require 'rails_helper'

RSpec.describe Channel, type: :model do
  let(:course) { create(:course) }
  let(:user) { create(:user) }

  describe 'associations' do
    it 'belongs to course' do
      channel = build(:channel)
      expect(channel).to respond_to(:course)
    end

    it 'has many posts' do
      channel = build(:channel)
      expect(channel).to respond_to(:posts)
    end
  end

  describe 'validations' do
    it 'validates presence of name' do
      channel = build(:channel, name: nil)
      expect(channel).not_to be_valid
      expect(channel.errors[:name]).to include("can't be blank")
    end
  end

  describe '.search_by_content' do
    let!(:channel1) { create(:channel, name: 'General Discussion', description: 'Main chat', course: course) }
    let!(:channel2) { create(:channel, name: 'Homework Help', description: 'Get assistance', course: course) }
    let!(:channel3) { create(:channel, name: 'Project Ideas', description: 'Brainstorm projects', course: course) }

    context 'when searching by channel name and description' do
      it 'finds channels matching name' do
        results = Channel.search_by_content('General')
        expect(results).to include(channel1)
        expect(results).not_to include(channel2, channel3)
      end

      it 'finds channels matching description' do
        results = Channel.search_by_content('assistance')
        expect(results).to include(channel2)
        expect(results).not_to include(channel1, channel3)
      end

      it 'is case insensitive' do
        results = Channel.search_by_content('GENERAL')
        expect(results).to include(channel1)
        expect(results).not_to include(channel2, channel3)
      end
    end

    context 'when searching by post titles' do
      let!(:post1) { create(:post, title: 'Debugging Best Practices', content: 'General content', channel: channel1, user: user) }
      let!(:post2) { create(:post, title: 'Assignment Submission Guidelines', content: 'Another content', channel: channel2, user: user) }

      it 'finds channels with matching post titles' do
        results = Channel.search_by_content('debugging')
        expect(results).to include(channel1)
        expect(results).not_to include(channel2, channel3)
      end

      it 'finds channels with partial word matches in post titles' do
        results = Channel.search_by_content('assignment')
        expect(results).to include(channel2)
        expect(results).not_to include(channel1, channel3)
      end

      it 'is case insensitive for post titles' do
        results = Channel.search_by_content('DEBUGGING')
        expect(results).to include(channel1)
        expect(results).not_to include(channel2, channel3)
      end
    end

    context 'when searching by post content' do
      let!(:post1) { create(:post, content: 'Welcome to debugging workshop', channel: channel1, user: user) }
      let!(:post2) { create(:post, content: 'Submit assignments here', channel: channel2, user: user) }

      it 'finds channels with matching post content' do
        results = Channel.search_by_content('debugging')
        expect(results).to include(channel1)
        expect(results).not_to include(channel2, channel3)
      end

      it 'finds channels with partial word matches in posts' do
        results = Channel.search_by_content('workshop')
        expect(results).to include(channel1)
        expect(results).not_to include(channel2, channel3)
      end
    end

    context 'when searching by comment content' do
      let!(:post1) { create(:post, content: 'General post', channel: channel1, user: user) }
      let!(:post2) { create(:post, content: 'Another post', channel: channel2, user: user) }
      let!(:comment1) { create(:comment, content: 'Unit testing strategies discussion', post: post1, user: user) }
      let!(:comment2) { create(:comment, content: 'Mobile app development tips', post: post2, user: user) }

      it 'finds channels with matching comment content' do
        results = Channel.search_by_content('unit testing')
        expect(results).to include(channel1)
        expect(results).not_to include(channel2, channel3)
      end

      it 'finds channels with partial matches in comments' do
        results = Channel.search_by_content('mobile')
        expect(results).to include(channel2)
        expect(results).not_to include(channel1, channel3)
      end
    end

    context 'when searching across multiple content types' do
      let!(:post1) { create(:post, title: 'Database Tutorial', content: 'Assignment posted here', channel: channel1, user: user) }
      let!(:post2) { create(:post, title: 'General Discussion', content: 'Regular discussion', channel: channel2, user: user) }
      let!(:post3) { create(:post, title: 'Random Topic', content: 'Some content', channel: channel3, user: user) }
      let!(:comment1) { create(:comment, content: 'Database schema help needed', post: post2, user: user) }

      it 'returns all channels with matching content in any location including titles' do
        results = Channel.search_by_content('database')
        expect(results).to include(channel1, channel2)
        expect(results).not_to include(channel3)
      end

      it 'removes duplicates when channel matches multiple criteria' do
        # Channel1 has 'General' in name AND in post content via post2
        create(:post, content: 'General programming tips', channel: channel1, user: user)
        results = Channel.search_by_content('General')
        expect(results.count { |c| c.id == channel1.id }).to eq(1)
      end
    end

    context 'with empty or blank search term' do
      it 'returns all channels when search term is nil' do
        results = Channel.search_by_content(nil)
        expect(results).to include(channel1, channel2, channel3)
      end

      it 'returns all channels when search term is empty string' do
        results = Channel.search_by_content('')
        expect(results).to include(channel1, channel2, channel3)
      end

      it 'returns all channels when search term is blank' do
        results = Channel.search_by_content('   ')
        expect(results).to include(channel1, channel2, channel3)
      end
    end

    context 'when no content matches' do
      it 'returns empty collection' do
        results = Channel.search_by_content('nonexistent')
        expect(results).to be_empty
      end
    end
  end
end
