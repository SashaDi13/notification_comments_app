class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  before_action :authenticate_user!

  def set_comments
    @q = Comment.ordered.ransack(params[:q])
    @comments = @q.result.page(params[:page]).per(10)
  end
end
