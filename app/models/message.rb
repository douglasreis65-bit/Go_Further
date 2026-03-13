class Message < ApplicationRecord
  belongs_to :chat

  MAX_USER_MESSAGES = 10

  # Validação: só roda se for uma mensagem do usuário
  validate :user_message_limit, if: -> { role == "user" }

  private

  def user_message_limit
    if chat.messages.where(role: "user").count >= MAX_USER_MESSAGES
      errors.add(:content, "Você atingiu o limite de #{MAX_USER_MESSAGES} mensagens por chat.")
    end
  end
end
