require "rails_helper"

RSpec.describe NotificationCreatorService do
  describe ".call" do
    let!(:sender) { create(:user, username: "sender") }
    let!(:john) { create(:user, username: "john") }
    let!(:mary) { create(:user, username: "mary") }

    context "when comment contains mentions" do
      let(:comment) do
        create(
          :comment,
          user: sender,
          content: "Hello @john and @mary"
        )
      end

      it "creates notifications for mentioned users" do
        expect do
          described_class.call(comment)
        end.to change(Notification, :count).by(2)
      end

      it "assigns correct attributes" do
        described_class.call(comment)

        notification = Notification.find_by(recipient: john)

        expect(notification.sender).to eq(sender)
        expect(notification.comment).to eq(comment)
      end
    end

    context "when username is mentioned multiple times" do
      let(:comment) do
        create(
          :comment,
          user: sender,
          content: "@john hello @john again"
        )
      end

      it "creates only one notification per user" do
        expect do
          described_class.call(comment)
        end.to change(Notification, :count).by(1)
      end
    end

    context "when mentioned users do not exist" do
      let(:comment) do
        create(
          :comment,
          user: sender,
          content: "Hello @unknown"
        )
      end

      it "does not create notifications" do
        expect do
          described_class.call(comment)
        end.not_to change(Notification, :count)
      end
    end

    context "when comment has no mentions" do
      let(:comment) do
        create(
          :comment,
          user: sender,
          content: "Hello everyone"
        )
      end

      it "does not create notifications" do
        expect do
          described_class.call(comment)
        end.not_to change(Notification, :count)
      end
    end

    context "when an error occurs" do
      let(:comment) { instance_double(Comment, content: "@john", user: sender) }

      it "logs the error" do
        allow(User).to receive(:where).and_raise(StandardError.new("Boom"))
        allow(Rails.logger).to receive(:error)

        described_class.call(comment)

        expect(Rails.logger).to have_received(:error).with("Boom")
      end
    end
  end
end
