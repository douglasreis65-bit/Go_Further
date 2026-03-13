class ItinerariesController < ApplicationController
  def index
    # Sintaxe: Usamos 'current_user' para garantir que um usuário
    # não veja os roteiros de outro usuário (privacidade).
    @itineraries = current_user.itineraries.order(created_at: :desc)
  end

  def create
    # Lógica: Ao criar algo, você já "carimba" o ID do usuário logado
    @itinerary = current_user.itineraries.build(itinerary_params)

    if @itinerary.save
    # Sucesso
    end
  end
end
