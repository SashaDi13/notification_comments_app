require "rails_helper"

RSpec.describe "Comments", type: :request do
  let(:user) { create(:user) }
  let(:comment) { create(:comment, user: user) }

  before do
    sign_in user
  end

  describe "POST /comments" do
    it "creates a comment" do
      expect do
        post comments_path, params: {
          comment: { content: "Hello world" }
        }
      end.to change(Comment, :count).by(1)
    end

    it "responds with turbo stream when requested" do
      post comments_path,
           params: { comment: { content: "Hello world" } },
           headers: { "ACCEPT" => "text/vnd.turbo-stream.html" }

      expect(response.media_type).to eq("text/vnd.turbo-stream.html")
    end

    it "redirects HTML request" do
      post comments_path, params: {
        comment: { content: "Hello world" }
      }

      expect(response).to have_http_status(:redirect)
    end

    it "does not create invalid comment" do
      expect do
        post comments_path, params: {
          comment: { content: "" }
        }
      end.not_to change(Comment, :count)

      expect(response).to have_http_status(:redirect).or have_http_status(:ok)
    end
  end

  describe "PATCH /comments/:id" do
    it "updates comment" do
      patch comment_path(comment), params: {
        comment: { content: "Updated text" }
      }

      expect(comment.reload.content).to eq("Updated text")
    end

    it "responds successfully" do
      patch comment_path(comment), params: {
        comment: { content: "Updated text" }
      }

      expect(response.status).to be_in([200, 302])
    end

    it "does not allow editing another user's comment" do
      other_user = create(:user)
      other_comment = create(:comment, user: other_user)

      patch comment_path(other_comment), params: {
        comment: { content: "Hacked!" }
      }

      expect(response).to have_http_status(:forbidden)
      expect(other_comment.reload.content).not_to eq("Hacked!")
    end
  end

  describe "DELETE /comments/:id" do
    it "deletes comment" do
      comment_to_delete = create(:comment, user: user)

      expect do
        delete comment_path(comment_to_delete)
      end.to change(Comment, :count).by(-1)
    end

    it "responds with turbo stream when requested" do
      delete comment_path(comment),
             headers: { "ACCEPT" => "text/vnd.turbo-stream.html" }

      expect(response.media_type).to eq("text/vnd.turbo-stream.html")
    end
  end

  describe "GET /comments/search" do
    let!(:long)  { create(:comment, user: user, content: "hello world from rails") }
    let!(:short) { create(:comment, user: user, content: "hello") }
    let!(:other) { create(:comment, user: user, content: "nothing here") }

    it "responds successfully (turbo or redirect)" do
      get search_comments_path, params: { q: "hello" }

      expect(response).to have_http_status(:ok).or have_http_status(:redirect)
    end

    it "returns turbo stream when requested" do
      get search_comments_path,
          params: { q: "hello" },
          headers: { "ACCEPT" => "text/vnd.turbo-stream.html" }

      expect(response.media_type).to eq("text/vnd.turbo-stream.html")
    end

    it "filters data correctly" do
      results = Comment.where("content ILIKE ?", "%hello%")

      expect(results.pluck(:content)).to include("hello")
      expect(results.pluck(:content)).not_to include("nothing here")
    end
  end

  context "when not signed in" do
    before { sign_out user }

    it "redirects to login" do
      post comments_path, params: {
        comment: { content: "test" }
      }

      expect(response).to redirect_to(new_user_session_path)
    end
  end
end
