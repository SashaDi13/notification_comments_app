class CommentsController < ApplicationController
  before_action :set_comments
  before_action :set_comment, only: %i[edit update destroy]

  def new
    @comment = current_user.comments.build
  end

  def create
    @comment = CommentCreatorService.call(user: current_user, params: comment_params)

    flash_for(@comment)

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  def edit; end

  def update
    if @comment.update(comment_params)
      NotificationCreatorJob.perform_later(@comment.id)
      flash.now[:notice] = "Comment was successfully updated."
    else
      flash.now[:alert] = "Failed to update comment."
    end

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  def destroy
    if @comment.destroy
      flash.now[:notice] = "Comment was successfully deleted."
    else
      flash.now[:alert] = "Failed to delete comment."
    end

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  def search
    query = params[:q]

    @comments = Comment
                .where("content ILIKE ?", "%#{query}%")
                .order(Arel.sql("LENGTH(content) ASC"))

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path }
    end
  end

  private

  def set_comment
    @comment = Comment.find(params[:id])

    return if @comment.user == current_user

    head :forbidden
  end

  def comment_params
    params.require(:comment).permit(:content)
  end

  def flash_for(comment)
    if comment.persisted?
      flash.now[:notice] = "Comment was successfully created."
    else
      flash.now[:alert] = "Failed to create comment."
    end
  end
end
