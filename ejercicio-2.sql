DROP VIEW IF v_pokemon EXISTS;

CREATE VIEW v_pokemon AS
SELECT
pokemon.id AS pokedex ORDER BY id ASC,
pokemon.nombre AS pokemon,
paletas.nombre AS paleta,
tipos.nombre AS tipo,
generacion.nombre AS nombre
FROM pokedex
JOIN
pokedex ON pokemon_tipo.pokemon_id = pokedex.id
JOIN
pokemon ON pokedex.id = pokemon.id
JOIN
tipos ON tipos.id = pokemon_tipo.tipo_id
JOIN
pokemon ON pokemons.generacion_id = pokemon.generacion;