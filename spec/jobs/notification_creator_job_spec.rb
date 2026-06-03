require "rails_helper"

RSpec.describe NotificationCreatorJob, type: :job do
  let(:comment) { create(:comment) }

  describe "#perform" do
    it "calls NotificationCreatorService with comment" do
      expect(NotificationCreatorService).to receive(:call).with(comment)

      described_class.new.perform(comment.id)
    end

    it "finds comment by id" do
      expect(Comment).to receive(:find).with(comment.id).and_return(comment)

      allow(NotificationCreatorService).to receive(:call)

      described_class.new.perform(comment.id)
    end
  end
end
