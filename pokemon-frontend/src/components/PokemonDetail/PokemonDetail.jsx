import { useState, useEffect } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { pokemonService } from '../../services/api';
import styles from './PokemonDetail.module.css';

const typeToClass = {
  normal: 'Normal', fire: 'Fire', water: 'Water', electric: 'Electric',
  grass: 'Grass', ice: 'Ice', fighting: 'Fighting', poison: 'Poison',
  ground: 'Ground', flying: 'Flying', psychic: 'Psychic', bug: 'Bug',
  rock: 'Rock', ghost: 'Ghost', dragon: 'Dragon', dark: 'Dark',
  steel: 'Steel', fairy: 'Fairy',
};

const statColors = {
  hp: '#FF5959',
  attack: '#F5AC78',
  defense: '#FAE078',
  'special-attack': '#9DB7F5',
  'special-defense': '#A7DB8D',
  speed: '#FA92B2',
};

export default function PokemonDetail() {
  const { id } = useParams();
  const navigate = useNavigate();
  const [pokemon, setPokemon] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    const fetchPokemon = async () => {
      try {
        const response = await pokemonService.getById(id);
        setPokemon(response.data);
      } catch (err) {
        setError('Error loading Pokemon');
      } finally {
        setLoading(false);
      }
    };

    fetchPokemon();
  }, [id]);

  const formatNumber = (num) => `#${String(num).padStart(3, '0')}`;

  const formatStatName = (name) => {
    const names = {
      hp: 'HP',
      attack: 'Attack',
      defense: 'Defense',
      'special-attack': 'Sp. Attack',
      'special-defense': 'Sp. Defense',
      speed: 'Speed',
    };
    return names[name] || name;
  };

  if (loading) {
    return (
      <div className={styles.loading}>
        <div className={styles.spinner} />
        <p>Loading Pokemon...</p>
      </div>
    );
  }

  if (error || !pokemon) {
    return (
      <div className={styles.error}>
        <p className={styles.errorText}>{error || 'Pokemon not found'}</p>
        <button onClick={() => navigate('/')}>Back to home</button>
      </div>
    );
  }

  const primaryType = pokemon.types?.[0] || 'normal';
  const bgClass = styles[`bg${typeToClass[primaryType] || 'Normal'}`];

  return (
    <div className={styles.container}>
      <header className={`${styles.header} ${bgClass}`}>
        <nav className={styles.navigation}>
          <button className={styles.backButton} onClick={() => navigate(-1)}>
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
              <path d="M15 18l-6-6 6-6" />
            </svg>
            Back
          </button>
          <span className={styles.pokemonNumber}>{formatNumber(pokemon.id)}</span>
        </nav>

        <div className={styles.pokemonInfo}>
          <h1 className={styles.pokemonName}>{pokemon.name}</h1>
          <div className={styles.types}>
            {pokemon.types?.map((type) => (
              <span key={type} className={styles.type}>{type}</span>
            ))}
          </div>
        </div>

        <div className={styles.imageContainer}>
          <img
            src={pokemon.image}
            alt={pokemon.name}
            className={styles.pokemonImage}
          />
        </div>
      </header>

      <main className={styles.content}>
        <section className={styles.section}>
          <h2 className={styles.sectionTitle}>Physical Info</h2>
          <div className={styles.physicalInfo}>
            <div className={styles.physicalItem}>
              <span className={styles.physicalLabel}>Height</span>
              <span className={styles.physicalValue}>{(pokemon.height / 10).toFixed(1)} m</span>
            </div>
            <div className={styles.physicalItem}>
              <span className={styles.physicalLabel}>Weight</span>
              <span className={styles.physicalValue}>{(pokemon.weight / 10).toFixed(1)} kg</span>
            </div>
          </div>
        </section>

        <section className={styles.section}>
          <h2 className={styles.sectionTitle}>Base Stats</h2>
          <div className={styles.statsContainer}>
            {pokemon.stats?.map((stat) => (
              <div key={stat.name} className={styles.statItem}>
                <span className={styles.statName}>{formatStatName(stat.name)}</span>
                <div className={styles.statBarContainer}>
                  <div
                    className={styles.statBar}
                    style={{
                      width: `${Math.min(100, (stat.value / 255) * 100)}%`,
                      backgroundColor: statColors[stat.name] || '#A8A878',
                    }}
                  />
                </div>
                <span className={styles.statValue}>{stat.value}</span>
              </div>
            ))}
          </div>
        </section>

        <section className={styles.section}>
          <h2 className={styles.sectionTitle}>Abilities</h2>
          <div className={styles.abilitiesList}>
            {pokemon.abilities?.map((ability, index) => (
              <span key={index} className={styles.abilityTag}>{ability}</span>
            ))}
          </div>
        </section>

        <section className={styles.section}>
          <h2 className={styles.sectionTitle}>Moves ({pokemon.moves?.length})</h2>
          <div className={styles.movesList}>
            {pokemon.moves?.slice(0, 30).map((move, index) => (
              <span key={index} className={styles.moveTag}>{move}</span>
            ))}
            {pokemon.moves?.length > 30 && (
              <span className={styles.moveTag}>+{pokemon.moves.length - 30} more</span>
            )}
          </div>
        </section>
      </main>
    </div>
  );
}
