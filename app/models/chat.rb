class Chat < ApplicationRecord
  # Sintaxe: Isso cria um campo temporário que o formulário consegue ler/escrever
  attr_accessor :category

  belongs_to :user
  has_many :messages, dependent: :destroy
  attr_accessor :category
  has_one :itinerary, dependent: :destroy
end

