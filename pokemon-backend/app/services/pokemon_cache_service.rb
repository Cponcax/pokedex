class PokemonCacheService
  TOTAL_POKEMON = 151 # First generation
  BATCH_SIZE = 20

  def self.fetch_pokemon(pokemon_id)
    cached = PokemonCache.find_valid(pokemon_id)
    return cached.to_detail_format if cached

    fetch_and_cache_pokemon(pokemon_id)
  end

  def self.fetch_pokemon_list(page: 1, limit: 20, search: nil, sort_by: 'id', sort_order: 'asc')
    offset = (page - 1) * limit

    # Try to get from cache first
    if search.blank? && cached_count >= TOTAL_POKEMON
      return fetch_from_cache(offset: offset, limit: limit, sort_by: sort_by, sort_order: sort_order)
    end

    # If cache is not complete, fetch from API and cache
    ensure_cache_populated

    if search.present?
      fetch_with_search(search: search, page: page, limit: limit, sort_by: sort_by, sort_order: sort_order)
    else
      fetch_from_cache(offset: offset, limit: limit, sort_by: sort_by, sort_order: sort_order)
    end
  end

  def self.preload_cache(limit: TOTAL_POKEMON)
    Rails.logger.info "Starting Pokemon cache preload..."

    (1..limit).each_slice(BATCH_SIZE) do |batch|
      batch.each do |pokemon_id|
        next if PokemonCache.find_valid(pokemon_id)

        begin
          fetch_and_cache_pokemon(pokemon_id)
          Rails.logger.info "Cached Pokemon ##{pokemon_id}"
        rescue => e
          Rails.logger.error "Failed to cache Pokemon ##{pokemon_id}: #{e.message}"
        end
      end
      sleep(1) # Rate limiting to avoid overloading the API
    end

    Rails.logger.info "Pokemon cache preload completed. Total cached: #{PokemonCache.count}"
  end

  private

  def self.cached_count
    PokemonCache.valid.count
  end

  def self.ensure_cache_populated
    return if cached_count >= TOTAL_POKEMON

    # Load in background if not complete
    Thread.new { preload_cache } unless @preloading
    @preloading = true
  end

  def self.fetch_from_cache(offset:, limit:, sort_by:, sort_order:)
    query = PokemonCache.valid

    query = case sort_by
            when 'name'
              query.order(name: sort_order.to_sym)
            else
              query.order(pokemon_id: sort_order.to_sym)
            end

    total_count = query.count
    total_pages = (total_count.to_f / limit).ceil
    pokemons = query.offset(offset).limit(limit)

    {
      pokemons: pokemons.map(&:to_list_format),
      total_pages: total_pages,
      current_page: (offset / limit) + 1,
      total_count: total_count
    }
  end

  def self.fetch_with_search(search:, page:, limit:, sort_by:, sort_order:)
    query = PokemonCache.valid.where('name LIKE ?', "%#{search.downcase}%")

    query = case sort_by
            when 'name'
              query.order(name: sort_order.to_sym)
            else
              query.order(pokemon_id: sort_order.to_sym)
            end

    total_count = query.count
    total_pages = [(total_count.to_f / limit).ceil, 1].max
    offset = (page - 1) * limit
    pokemons = query.offset(offset).limit(limit)

    {
      pokemons: pokemons.map(&:to_list_format),
      total_pages: total_pages,
      current_page: page,
      total_count: total_count
    }
  end

  def self.fetch_and_cache_pokemon(pokemon_id)
    response = HTTParty.get("https://pokeapi.co/api/v2/pokemon/#{pokemon_id}")
    return nil unless response.success?

    data = response.parsed_response

    pokemon_data = {
      pokemon_id: data['id'],
      name: data['name'],
      image: data.dig('sprites', 'other', 'official-artwork', 'front_default') ||
             data.dig('sprites', 'front_default') ||
             "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/#{data['id']}.png",
      types: data['types'].map { |t| t.dig('type', 'name') },
      abilities: data['abilities'].map { |a| a.dig('ability', 'name') },
      moves: data['moves'].map { |m| m.dig('move', 'name') },
      forms: data['forms'].map { |f| f['name'] },
      stats: data['stats'].map { |s| { 'name' => s.dig('stat', 'name'), 'value' => s['base_stat'] } },
      height: data['height'],
      weight: data['weight'],
      expires_at: PokemonCache::CACHE_DURATION.from_now
    }

    cache = PokemonCache.find_or_initialize_by(pokemon_id: pokemon_data[:pokemon_id])
    cache.update!(pokemon_data)

    cache.to_detail_format
  rescue => e
    Rails.logger.error "Error caching Pokemon ##{pokemon_id}: #{e.message}"
    nil
  end
end
