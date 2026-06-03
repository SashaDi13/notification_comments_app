require "rails_helper"

RSpec.describe "Notifications", type: :request do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }

  let(:comment) { create(:comment, user: other_user) }

  let!(:notification) do
    create(
      :notification,
      recipient: user,
      sender: other_user,
      comment: comment,
      read_at: nil
    )
  end

  before do
    sign_in user
  end

  describe "GET /notifications" do
    it "returns success" do
      get notifications_path

      expect(response).to have_http_status(:ok)
    end

    it "shows user's notifications only" do
      get notifications_path

      expect(response.body).to include(other_user.username)
    end
  end

  describe "PATCH /notifications/:id" do
    it "marks notification as read" do
      patch notification_path(notification)

      expect(notification.reload.read_at).not_to be_nil
    end

    it "redirects to notifications index" do
      patch notification_path(notification)

      expect(response).to redirect_to(notifications_path)
    end

    it "does not allow updating other user's notification" do
      another_user = create(:user)

      foreign_notification = create(
        :notification,
        recipient: another_user,
        sender: other_user,
        comment: comment
      )

      patch notification_path(foreign_notification)

      expect(response).to have_http_status(:not_found)
    end
  end

  context "when not signed in" do
    before { sign_out user }

    it "redirects to login" do
      get notifications_path

      expect(response).to redirect_to(new_user_session_path)
    end
  end
end
