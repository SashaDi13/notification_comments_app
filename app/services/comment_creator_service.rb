class CommentCreatorService
  def self.call(user:, params:)
    new(user, params).call
  end

  def initialize(user, params)
    @user = user
    @params = params
  end

  def call
    build_comment

    after_success if @comment.save

    @comment
  end

  private

  def build_comment
    @comment = @user.comments.build(@params)
  end

  def after_success
    NotificationCreatorJob.perform_later(@comment.id)
  end
end
