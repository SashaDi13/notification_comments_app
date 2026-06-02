# == Schema Information
#
# Table name: notifications
#
#  id           :bigint           not null, primary key
#  read_at      :datetime
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  comment_id   :bigint           not null
#  recipient_id :bigint           not null
#  sender_id    :bigint           not null
#
# Indexes
#
#  index_notifications_on_comment_id    (comment_id)
#  index_notifications_on_recipient_id  (recipient_id)
#  index_notifications_on_sender_id     (sender_id)
#
# Foreign Keys
#
#  fk_rails_...  (comment_id => comments.id)
#  fk_rails_...  (recipient_id => users.id)
#  fk_rails_...  (sender_id => users.id)
#
require 'rails_helper'

RSpec.describe Notification, type: :model do
  it "has a valid factory" do
    expect(build(:user)).to be_valid
  end

  describe "associations" do
    it { is_expected.to belong_to(:recipient).class_name("User") }
    it { is_expected.to belong_to(:sender).class_name("User") }
    it { is_expected.to belong_to(:comment) }
  end

  describe ".unreaded" do
    it "returns only unread notifications" do
      unread = create(:notification, read_at: nil)
      create(:notification, read_at: 1.hour.ago)

      expect(described_class.unreaded).to contain_exactly(unread)
    end
  end

  describe ".ordered" do
    it "returns notifications ordered by updated_at desc" do
      older = create(:notification, updated_at: 2.days.ago)
      newer = create(:notification, updated_at: 1.day.ago)

      expect(described_class.ordered).to eq([newer, older])
    end
  end

  describe "#read?" do
    context "when notification is unread" do
      subject(:notification) { create(:notification, read_at: nil) }

      it "returns nil" do
        expect(notification.read?).to be_nil
      end
    end

    context "when notification is read" do
      subject(:notification) { create(:notification, read_at: Time.current) }

      it "returns read_at value" do
        expect(notification.read?).to eq(notification.read_at)
      end
    end
  end
end
