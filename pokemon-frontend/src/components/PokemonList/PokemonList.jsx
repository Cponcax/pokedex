import { useState, useEffect } from 'react';
import { pokemonService } from '../../services/api';
import { useAuth } from '../../context/AuthContext';
import { PokemonCard } from '../PokemonCard';
import styles from './PokemonList.module.css';

export default function PokemonList() {
  const [pokemons, setPokemons] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [page, setPage] = useState(1);
  const [totalPages, setTotalPages] = useState(1);
  const [search, setSearch] = useState('');
  const [sortBy, setSortBy] = useState('id');
  const [sortOrder, setSortOrder] = useState('asc');
  const { logout } = useAuth();

  useEffect(() => {
    const fetchPokemons = async () => {
      setLoading(true);
      try {
        const response = await pokemonService.getAll({
          page,
          search,
          sort_by: sortBy,
          sort_order: sortOrder,
        });
        setPokemons(response.data.pokemons);
        setTotalPages(response.data.total_pages);
      } catch (err) {
        setError('Error loading Pokemon');
      } finally {
        setLoading(false);
      }
    };

    fetchPokemons();
  }, [page, search, sortBy, sortOrder]);

  const handleSort = (field) => {
    if (sortBy === field) {
      setSortOrder(sortOrder === 'asc' ? 'desc' : 'asc');
    } else {
      setSortBy(field);
      setSortOrder('asc');
    }
  };

  return (
    <div className={styles.container}>
      <header className={styles.header}>
        <div className={styles.logo}>
          <div className={styles.pokeball} />
          <h1 className={styles.title}>Pokédex</h1>
        </div>
        <button className={styles.logoutButton} onClick={logout}>
          Logout
        </button>
      </header>

      <div className={styles.controls}>
        <div className={styles.searchContainer}>
          <svg className={styles.searchIcon} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
            <circle cx="11" cy="11" r="8" />
            <path d="M21 21l-4.35-4.35" />
          </svg>
          <input
            type="text"
            className={styles.searchInput}
            placeholder="Search Pokemon..."
            value={search}
            onChange={(e) => {
              setSearch(e.target.value);
              setPage(1);
            }}
          />
        </div>

        <div className={styles.sortButtons}>
          <button
            className={`${styles.sortButton} ${sortBy === 'id' ? styles.sortButtonActive : ''}`}
            onClick={() => handleSort('id')}
          >
            # Number {sortBy === 'id' && (sortOrder === 'asc' ? '↑' : '↓')}
          </button>
          <button
            className={`${styles.sortButton} ${sortBy === 'name' ? styles.sortButtonActive : ''}`}
            onClick={() => handleSort('name')}
          >
            A-Z Name {sortBy === 'name' && (sortOrder === 'asc' ? '↑' : '↓')}
          </button>
        </div>
      </div>

      {loading ? (
        <div className={styles.loading}>
          <div className={styles.spinner} />
          <p>Loading Pokemon...</p>
        </div>
      ) : error ? (
        <div className={styles.error}>{error}</div>
      ) : (
        <>
          <div className={styles.grid}>
            {pokemons.map((pokemon) => (
              <PokemonCard key={pokemon.id} pokemon={pokemon} />
            ))}
          </div>

          <div className={styles.pagination}>
            <button
              className={styles.pageButton}
              onClick={() => setPage((p) => Math.max(1, p - 1))}
              disabled={page === 1}
            >
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                <path d="M15 18l-6-6 6-6" />
              </svg>
            </button>

            <span className={styles.pageInfo}>
              Page <span className={styles.pageNumber}>{page}</span> of {totalPages}
            </span>

            <button
              className={styles.pageButton}
              onClick={() => setPage((p) => Math.min(totalPages, p + 1))}
              disabled={page === totalPages}
            >
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                <path d="M9 18l6-6-6-6" />
              </svg>
            </button>
          </div>
        </>
      )}
    </div>
  );
}
