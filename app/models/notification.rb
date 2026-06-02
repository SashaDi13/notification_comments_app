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
class Notification < ApplicationRecord
  belongs_to :recipient, class_name: "User"
  belongs_to :sender, class_name: "User"
  belongs_to :comment

  scope :unreaded, -> { where(read_at: nil) }
  scope :ordered, -> { order(updated_at: :desc) }

  def read?
    read_at.presence
  end
end
