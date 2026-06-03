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
class Comment < ApplicationRecord
  include Meilisearch::Rails

  belongs_to :user
  has_many :notifications

  validates :content, presence: true

  scope :ordered, -> { order(updated_at: :desc) }
  scope :search, lambda { |q|
    where("content ILIKE ?", "%#{q}%")
      .order(Arel.sql("LENGTH(content) ASC"))
  }

  unless Rails.env.test?
    include Meilisearch::Rails

    meilisearch do
      attribute :content
      searchable_attributes [:content]
    end
  end
end
