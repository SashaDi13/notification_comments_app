require "rails_helper"

RSpec.describe CommentCreatorService do
  include ActiveJob::TestHelper

  let!(:user) { create(:user) }

  describe ".call" do
    context "with valid params" do
      let(:params) { { content: "Hello world" } }

      it "creates a comment" do
        expect do
          described_class.call(user: user, params: params)
        end.to change(Comment, :count).by(1)
      end

      it "returns the created comment" do
        comment = described_class.call(user: user, params: params)

        expect(comment).to be_persisted
        expect(comment.content).to eq("Hello world")
        expect(comment.user).to eq(user)
      end

      it "enqueues notification job" do
        expect do
          described_class.call(user: user, params: params)
        end.to have_enqueued_job(NotificationCreatorJob)
      end
    end

    context "with invalid params" do
      let(:params) { { content: "" } }

      it "does not create a comment" do
        expect do
          described_class.call(user: user, params: params)
        end.not_to change(Comment, :count)
      end

      it "returns an unsaved comment" do
        comment = described_class.call(user: user, params: params)

        expect(comment).not_to be_persisted
        expect(comment.errors[:content]).to be_present
      end

      it "does not enqueue notification job" do
        expect do
          described_class.call(user: user, params: params)
        end.not_to have_enqueued_job(NotificationCreatorJob)
      end
    end
  end
end
