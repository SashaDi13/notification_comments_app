# == Schema Information
#
# Table name: comments
#
#  id         :bigint           not null, primary key
#  content    :text             not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :bigint           not null
#
# Indexes
#
#  index_comments_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#
require 'rails_helper'

RSpec.describe Comment, type: :model do
  it "has a valid factory" do
    expect(build(:comment)).to be_valid
  end

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:notifications) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:content) }
  end

  describe ".ordered" do
    it "returns comments ordered by updated_at desc" do
      older = create(:comment, updated_at: 2.days.ago)
      newer = create(:comment, updated_at: 1.day.ago)

      result = Comment.ordered.to_a

      expect(result.first).to eq(newer)
      expect(result.last).to eq(older)
    end
  end

  describe ".search" do
    let!(:long)  { create(:comment, content: "hello world from rails") }
    let!(:short) { create(:comment, content: "hello") }
    let!(:other) { create(:comment, content: "nothing here") }

    it "filters by query" do
      results = Comment.search("hello")

      expect(results).to include(short)
      expect(results).to include(long)
      expect(results).not_to include(other)
    end

    it "orders by content length ASC" do
      results = Comment.search("hello").to_a

      expect(results.first).to eq(short)
      expect(results.last).to eq(long)
    end
  end
end
