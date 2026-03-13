class ApplicationController < ActionController::Base
  # Adicione esta linha se ela não estiver lá:
  before_action :authenticate_user!

  allow_browser versions: :modern
  stale_when_importmap_changes

  protected

  def after_sign_in_path_for(resource)
    chats_path
  end
end
