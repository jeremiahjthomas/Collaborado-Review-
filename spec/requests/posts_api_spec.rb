require 'rails_helper'

RSpec.describe "Posts API", type: :request do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }
  let(:professor_user) { create(:user, role: 'professor') }
  let(:course) { create(:course, creator: user) }
  let(:channel) { create(:channel, course: course) }
  let(:post_record) { create(:post, channel: channel, user: user) }

  def login_as(user)
    allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(user)
  end

  describe "POST /channels/:channel_id/posts (create)" do
    context "when user is logged in" do
      before { login_as(user) }

      context "with valid parameters" do
        let(:valid_params) do
          {
            post: {
              title: "New Question",
              content: "This is a test question",
              type: "question"
            }
          }
        end

        it "creates a new post" do
          expect {
            post channel_posts_path(channel), params: valid_params
          }.to change(Post, :count).by(1)
        end

        it "assigns the post to the current user" do
          post channel_posts_path(channel), params: valid_params
          expect(Post.last.user).to eq(user)
        end

        it "initializes upvote_count to 0" do
          post channel_posts_path(channel), params: valid_params
          expect(Post.last.upvote_count).to eq(0)
        end

        it "creates a question type post" do
          post channel_posts_path(channel), params: valid_params
          expect(Post.last.type).to eq("question")
        end

        it "creates a note type post" do
          note_params = valid_params.deep_merge(post: { type: "note" })
          post channel_posts_path(channel), params: note_params
          expect(Post.last.type).to eq("note")
        end
      end
    end
  end

  describe "Post model scopes" do
    let!(:question1) { create(:post, :question, channel: channel, user: user) }
    let!(:question2) { create(:post, :question, :resolved, channel: channel, user: user) }
    let!(:note1) { create(:post, :note, channel: channel, user: user) }

    it "questions scope returns only questions" do
      expect(Post.questions).to include(question1, question2)
      expect(Post.questions).not_to include(note1)
    end

    it "notes scope returns only notes" do
      expect(Post.notes).to include(note1)
      expect(Post.notes).not_to include(question1, question2)
    end

    it "resolved scope returns only resolved posts" do
      expect(Post.resolved).to include(question2)
      expect(Post.resolved).not_to include(question1, note1)
    end

    it "unresolved scope returns only unresolved posts" do
      expect(Post.unresolved).to include(question1, note1)
      expect(Post.unresolved).not_to include(question2)
    end
  end

  describe "Post helper methods" do
    let(:question) { create(:post, :question, channel: channel, user: user) }
    let(:note) { create(:post, :note, channel: channel, user: user) }

    it "question? returns true for questions" do
      expect(question.question?).to be true
      expect(note.question?).to be false
    end

    it "note? returns true for notes" do
      expect(note.note?).to be true
      expect(question.note?).to be false
    end

    it "upvoted_by? returns true when user has upvoted" do
      create(:post_upvote, post: question, user: user)
      expect(question.upvoted_by?(user)).to be true
      expect(question.upvoted_by?(other_user)).to be false
    end
  end
end
