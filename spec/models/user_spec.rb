# == Schema Information
#
# Table name: users
#
#  id                     :bigint           not null, primary key
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  username               :string           default(""), not null
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#
# Indexes
#
#  index_users_on_email                 (email) UNIQUE
#  index_users_on_reset_password_token  (reset_password_token) UNIQUE
#  index_users_on_username              (username) UNIQUE
#
require 'rails_helper'

RSpec.describe User, type: :model do
  it "has a valid factory" do
    expect(build(:user)).to be_valid
  end

  describe "associations" do
    it { is_expected.to have_many(:comments).dependent(:destroy) }

    it do
      is_expected.to have_many(:sent_notifications)
        .class_name("Notification")
        .with_foreign_key(:sender_id)
    end

    it do
      is_expected.to have_many(:received_notifications)
        .class_name("Notification")
        .with_foreign_key(:recipient_id)
    end
  end

  describe "validations" do
    subject { create(:user) }

    it { is_expected.to validate_presence_of(:username) }
    it { is_expected.to validate_uniqueness_of(:username).case_insensitive }
  end

  describe "dependent destroy" do
    it "destroys associated comments" do
      user = create(:user)
      create_list(:comment, 2, user: user)

      expect do
        user.destroy
      end.to change(Comment, :count).by(-2)
    end
  end
end
