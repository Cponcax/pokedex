class PokemonsController < ApplicationController
  before_action :authenticate_request

  def index
    result = PokeapiService.get_pokemons(
      page: params[:page]&.to_i || 1,
      limit: params[:limit]&.to_i || 20,
      search: params[:search],
      sort_by: params[:sort_by] || 'id',
      sort_order: params[:sort_order] || 'asc'
    )

    if result[:error]
      render json: { error: result[:error] }, status: :service_unavailable
    else
      render json: result, status: :ok
    end
  end

  def show
    pokemon = PokeapiService.get_pokemon(params[:id])

    if pokemon
      render json: pokemon, status: :ok
    else
      render json: { error: 'Pokemon not found' }, status: :not_found
    end
  end
end
