require 'httparty'

class PokeapiService
  BASE_URL = 'https://pokeapi.co/api/v2'

  # Uses cache to get the Pokemon list
  def self.get_pokemons(page: 1, limit: 20, search: nil, sort_by: 'id', sort_order: 'asc')
    PokemonCacheService.fetch_pokemon_list(
      page: page,
      limit: limit,
      search: search,
      sort_by: sort_by,
      sort_order: sort_order
    )
  rescue => e
    Rails.logger.error "Cache service failed, falling back to API: #{e.message}"
    get_pokemons_from_api(page: page, limit: limit, search: search, sort_by: sort_by, sort_order: sort_order)
  end

  # Uses cache to get a specific Pokemon
  def self.get_pokemon(id)
    PokemonCacheService.fetch_pokemon(id)
  rescue => e
    Rails.logger.error "Cache service failed for Pokemon ##{id}, falling back to API: #{e.message}"
    get_pokemon_from_api(id)
  end

  # Fallback method: get list directly from API
  def self.get_pokemons_from_api(page: 1, limit: 20, search: nil, sort_by: 'id', sort_order: 'asc')
    offset = (page - 1) * limit

    response = HTTParty.get("#{BASE_URL}/pokemon", query: { offset: offset, limit: limit }, timeout: 30)
    return { error: 'Error fetching pokemons' } unless response.success?

    data = response.parsed_response
    total_count = data['count']
    total_pages = (total_count.to_f / limit).ceil

    pokemons = data['results'].map do |pokemon|
      pokemon_id = extract_id_from_url(pokemon['url'])
      {
        id: pokemon_id,
        name: pokemon['name'],
        image: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/#{pokemon_id}.png",
        types: []
      }
    end

    if search.present?
      pokemons = pokemons.select { |p| p[:name].include?(search.downcase) }
    end

    pokemons = sort_pokemons(pokemons, sort_by, sort_order)

    {
      pokemons: pokemons,
      total_pages: total_pages,
      current_page: page,
      total_count: total_count
    }
  end

  # Fallback method: get Pokemon directly from API
  def self.get_pokemon_from_api(id)
    response = HTTParty.get("#{BASE_URL}/pokemon/#{id}", timeout: 30)
    return nil unless response.success?

    data = response.parsed_response

    {
      id: data['id'],
      name: data['name'],
      image: data.dig('sprites', 'other', 'official-artwork', 'front_default') ||
             data.dig('sprites', 'front_default') ||
             "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/#{data['id']}.png",
      types: data['types'].map { |t| t.dig('type', 'name') },
      abilities: data['abilities'].map { |a| a.dig('ability', 'name') },
      moves: data['moves'].map { |m| m.dig('move', 'name') },
      forms: data['forms'].map { |f| f['name'] },
      stats: data['stats'].map { |s| { name: s.dig('stat', 'name'), value: s['base_stat'] } },
      height: data['height'],
      weight: data['weight']
    }
  end

  private

  def self.extract_id_from_url(url)
    url.split('/').reject(&:empty?).last.to_i
  end

  def self.sort_pokemons(pokemons, sort_by, sort_order)
    sorted = case sort_by
             when 'name'
               pokemons.sort_by { |p| p[:name] }
             else
               pokemons.sort_by { |p| p[:id] }
             end

    sort_order == 'desc' ? sorted.reverse : sorted
  end
end
