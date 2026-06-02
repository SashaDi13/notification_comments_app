require "rails_helper"

RSpec.describe "Home", type: :request do
  describe "GET /" do
    context "when user is not signed in" do
      it "returns success" do
        get root_path

        expect(response).to have_http_status(:ok)
      end

      it "does not show comments" do
        get root_path

        expect(response.body).not_to include("comments-container")
      end
    end

    context "when user is signed in" do
      let(:user) { create(:user) }

      before { sign_in user }

      it "returns success" do
        get root_path

        expect(response).to have_http_status(:ok)
      end

      it "loads comments" do
        sign_in user
        create(:comment, user: user, content: "Hello")

        get root_path

        expect(response.body).to include("Hello")
      end
    end
  end
end
