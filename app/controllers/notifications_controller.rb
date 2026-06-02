class NotificationsController < ApplicationController
  before_action :authenticate_user!

  def index
    @notifications = current_user.received_notifications.ordered
  end

  def update
    notification = current_user.received_notifications.find(params[:id])
    notification.update(read_at: Time.current)

    redirect_to notifications_path
  end
end
