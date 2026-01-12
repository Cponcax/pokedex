class CreatePokemonCaches < ActiveRecord::Migration[7.1]
  def change
    create_table :pokemon_caches do |t|
      t.integer :pokemon_id, null: false
      t.string :name, null: false
      t.string :image
      t.json :types, default: []
      t.json :abilities, default: []
      t.json :moves, default: []
      t.json :forms, default: []
      t.json :stats, default: []
      t.integer :height
      t.integer :weight
      t.datetime :expires_at

      t.timestamps
    end

    add_index :pokemon_caches, :pokemon_id, unique: true
    add_index :pokemon_caches, :name
    add_index :pokemon_caches, :expires_at
  end
end
