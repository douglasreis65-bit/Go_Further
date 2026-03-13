class PagesController < ApplicationController
  # Agora ele vai encontrar o :authenticate_user! para pular
  skip_before_action :authenticate_user!, only: [:home]

  def home
    if user_signed_in?
      redirect_to chats_path
    end
  end
end
