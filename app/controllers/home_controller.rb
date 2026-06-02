class HomeController < ApplicationController
  skip_before_action :authenticate_user!, only: [:index]

  def index
    set_comments if user_signed_in?
  end
end
