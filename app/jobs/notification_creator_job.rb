class NotificationCreatorJob < ApplicationJob
  def perform(comment_id)
    comment = Comment.find(comment_id)
    NotificationCreatorService.call(comment)
  end
end
