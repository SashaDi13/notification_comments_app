class NotificationCreatorService
  def self.call(comment)
    new(comment).call
  end

  def initialize(comment)
    @comment = comment
  end

  def call
    users.each do |user|
      Notification.create!(
        recipient: user,
        sender: @comment.user,
        comment: @comment
      )
    end
  rescue StandardError => e
    Rails.logger.error(e.message)
  end

  private

  def usernames
    @comment.content.scan(/@([a-zA-Z0-9_]+)/).flatten.uniq
  end

  def users
    User.where(username: usernames)
  end
end
