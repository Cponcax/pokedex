import { Link } from 'react-router-dom';
import styles from './PokemonCard.module.css';

const typeToClass = {
  normal: 'Normal',
  fire: 'Fire',
  water: 'Water',
  electric: 'Electric',
  grass: 'Grass',
  ice: 'Ice',
  fighting: 'Fighting',
  poison: 'Poison',
  ground: 'Ground',
  flying: 'Flying',
  psychic: 'Psychic',
  bug: 'Bug',
  rock: 'Rock',
  ghost: 'Ghost',
  dragon: 'Dragon',
  dark: 'Dark',
  steel: 'Steel',
  fairy: 'Fairy',
};

export default function PokemonCard({ pokemon }) {
  const primaryType = pokemon.types?.[0] || 'normal';
  const bgClass = styles[`bg${typeToClass[primaryType] || 'Normal'}`];

  const formatNumber = (num) => {
    return `#${String(num).padStart(3, '0')}`;
  };

  return (
    <Link to={`/pokemon/${pokemon.id}`} className={styles.card}>
      <div className={`${styles.cardInner} ${bgClass}`}>
        <span className={styles.pokemonNumber}>{formatNumber(pokemon.id)}</span>

        <div className={styles.imageContainer}>
          <img
            src={pokemon.image}
            alt={pokemon.name}
            className={styles.image}
            loading="lazy"
          />
        </div>

        <h3 className={styles.name}>{pokemon.name}</h3>

        <div className={styles.types}>
          {pokemon.types?.map((type) => (
            <span
              key={type}
              className={`${styles.type} ${styles[type] || ''}`}
            >
              {type}
            </span>
          ))}
        </div>
      </div>
    </Link>
  );
}
