require 'rails_helper'

RSpec.describe CommentsController, type: :controller do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }
  let(:post_record) { create(:post, user: user) }
  
  before do
    session[:user_id] = user.id
  end

  describe "POST #create" do
    context "with valid attributes" do
      it "creates a new comment" do
        expect {
          post :create, params: { post_id: post_record.id, comment: { content: "This is a test comment" } }
        }.to change(Comment, :count).by(1)
      end

      it "assigns the comment to the current user" do
        post :create, params: { post_id: post_record.id, comment: { content: "Test content" } }
        expect(assigns(:comment).user).to eq(user)
      end

      it "redirects back to the post" do
        post :create, params: { post_id: post_record.id, comment: { content: "Test content" } }
        expect(response).to redirect_to(post_record)
      end
    end

    context "with invalid attributes" do
      it "does not create a comment without content" do
        expect {
          post :create, params: { post_id: post_record.id, comment: { content: "" } }
        }.not_to change(Comment, :count)
      end

      it "redirects back with alert" do
        post :create, params: { post_id: post_record.id, comment: { content: "" } }
        expect(flash[:alert]).to eq("Could not post comment.")
      end
    end
  end

  describe "GET #edit" do
    let(:comment) { create(:comment, post: post_record, user: user, content: "Original content") }

    it "assigns the requested comment" do
      get :edit, params: { post_id: post_record.id, id: comment.id }
      expect(assigns(:comment)).to eq(comment)
    end
  end

  describe "PATCH #update" do
    let(:comment) { create(:comment, post: post_record, user: user, content: "Original content") }

    context "with valid attributes" do
      it "updates the comment" do
        patch :update, params: { post_id: post_record.id, id: comment.id, comment: { content: "Updated content" } }
        comment.reload
        expect(comment.content).to eq("Updated content")
      end

      it "redirects to the post" do
        patch :update, params: { post_id: post_record.id, id: comment.id, comment: { content: "Updated content" } }
        expect(response).to redirect_to(post_record)
      end
    end

    context "with invalid attributes" do
      it "does not update the comment with blank content" do
        patch :update, params: { post_id: post_record.id, id: comment.id, comment: { content: "" } }
        comment.reload
        expect(comment.content).to eq("Original content")
      end

      it "renders the edit template" do
        patch :update, params: { post_id: post_record.id, id: comment.id, comment: { content: "" } }
        expect(response).to render_template(:edit)
      end
    end
  end

  

  describe "DELETE #destroy" do
    let!(:comment) { create(:comment, post: post_record, user: user) }

    it "deletes the comment" do
      expect {
        delete :destroy, params: { post_id: post_record.id, id: comment.id }
      }.to change(Comment, :count).by(-1)
    end

    it "redirects to the post" do
      delete :destroy, params: { post_id: post_record.id, id: comment.id }
      expect(response).to redirect_to(post_record)
    end
  end

  describe "POST #upvote" do
    let(:comment) { create(:comment, post: post_record, user: other_user) }

    it "creates a new comment_upvote" do
      expect {
        post :upvote, params: { post_id: post_record.id, id: comment.id }
      }.to change(CommentUpvote, :count).by(1)
    end

    it "increments comment upvote_count" do
      expect {
        post :upvote, params: { post_id: post_record.id, id: comment.id }
      }.to change { comment.reload.upvote_count }.by(1)
    end

    it "redirects back with notice" do
      post :upvote, params: { post_id: post_record.id, id: comment.id }
      expect(flash[:notice]).to eq("Comment upvoted.")
    end

    context "when already upvoted" do
      before { comment.comment_upvotes.create!(user: user) }

      it "does not duplicate upvotes" do
        expect {
          post :upvote, params: { post_id: post_record.id, id: comment.id }
        }.not_to change(CommentUpvote, :count)
      end

      it "redirects back with alert" do
        post :upvote, params: { post_id: post_record.id, id: comment.id }
        expect(flash[:alert]).to eq("Already upvoted.")
      end
    end
  end

  describe "DELETE #remove_upvote" do
    let(:comment) { create(:comment, post: post_record, user: other_user, upvote_count: 1) }
    let!(:upvote) { comment.comment_upvotes.create!(user: user) }

    it "removes the upvote" do
      expect {
        delete :remove_upvote, params: { post_id: post_record.id, id: comment.id }
      }.to change(CommentUpvote, :count).by(-1)
    end

    it "decrements comment upvote_count" do
      expect {
        delete :remove_upvote, params: { post_id: post_record.id, id: comment.id }
      }.to change { comment.reload.upvote_count }.by(-1)
    end

    it "redirects back with notice" do
      delete :remove_upvote, params: { post_id: post_record.id, id: comment.id }
      expect(flash[:notice]).to eq("Upvote removed.")
    end

    context "when user hasn't upvoted" do
      before { upvote.destroy }

      it "redirects back with alert" do
        delete :remove_upvote, params: { post_id: post_record.id, id: comment.id }
        expect(flash[:alert]).to eq("You haven't upvoted this comment.")
      end
    end
  end
end
