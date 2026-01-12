class PokemonCache < ApplicationRecord
  CACHE_DURATION = 24.hours

  validates :pokemon_id, presence: true, uniqueness: true
  validates :name, presence: true

  scope :valid, -> { where('expires_at > ?', Time.current) }
  scope :expired, -> { where('expires_at <= ?', Time.current) }

  def expired?
    expires_at.nil? || expires_at <= Time.current
  end

  def self.find_valid(pokemon_id)
    valid.find_by(pokemon_id: pokemon_id)
  end

  def to_list_format
    {
      id: pokemon_id,
      name: name,
      image: image,
      types: types || []
    }
  end

  def to_detail_format
    {
      id: pokemon_id,
      name: name,
      image: image,
      types: types || [],
      abilities: abilities || [],
      moves: moves || [],
      forms: forms || [],
      stats: stats || [],
      height: height,
      weight: weight
    }
  end
end
