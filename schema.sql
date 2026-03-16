-- =========================
-- Regions
-- =========================
CREATE TABLE regions (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  climate VARCHAR(50),
  population INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Locations
-- =========================
CREATE TABLE locations (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  region_id INTEGER REFERENCES regions(id),
  location_type VARCHAR(50),
  difficulty_level INTEGER,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Trainers
-- =========================
CREATE TABLE trainers (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  age INTEGER,
  gender VARCHAR(10),
  hometown VARCHAR(100),
  region_id INTEGER REFERENCES regions(id),
  badges_count INTEGER DEFAULT 0,
  money INTEGER DEFAULT 0,
  play_time INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Pokemon
-- =========================
CREATE TABLE pokemon (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  species VARCHAR(100),
  generation INTEGER,
  height DECIMAL(4,2),
  weight DECIMAL(5,2),
  base_hp INTEGER,
  base_attack INTEGER,
  base_defense INTEGER,
  base_sp_attack INTEGER,
  base_sp_defense INTEGER,
  base_speed INTEGER,
  is_legendary BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Types
-- =========================
CREATE TABLE types (
  id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Pokemon Types
-- =========================
CREATE TABLE pokemon_types (
  id SERIAL PRIMARY KEY,
  pokemon_id INTEGER REFERENCES pokemon(id),
  type_id INTEGER REFERENCES types(id),
  slot INTEGER
);

-- =========================
-- Moves
-- =========================
CREATE TABLE moves (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  type_id INTEGER REFERENCES types(id),
  power INTEGER,
  accuracy INTEGER,
  pp INTEGER,
  category VARCHAR(50),
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Pokemon Moves
-- =========================
CREATE TABLE pokemon_moves (
  id SERIAL PRIMARY KEY,
  pokemon_id INTEGER REFERENCES pokemon(id),
  move_id INTEGER REFERENCES moves(id),
  learn_level INTEGER,
  learn_method VARCHAR(50)
);

-- =========================
-- Trainer Pokemon
-- =========================
CREATE TABLE trainer_pokemon (
  id SERIAL PRIMARY KEY,
  trainer_id INTEGER REFERENCES trainers(id),
  pokemon_id INTEGER REFERENCES pokemon(id),
  nickname VARCHAR(100),
  level INTEGER,
  current_hp INTEGER,
  experience INTEGER,
  nature VARCHAR(50),
  ability VARCHAR(100),
  captured_location_id INTEGER REFERENCES locations(id),
  captured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Items
-- =========================
CREATE TABLE items (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  item_type VARCHAR(50),
  effect TEXT,
  price INTEGER,
  sell_price INTEGER,
  is_consumable BOOLEAN,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Trainer Items
-- =========================
CREATE TABLE trainer_items (
  id SERIAL PRIMARY KEY,
  trainer_id INTEGER REFERENCES trainers(id),
  item_id INTEGER REFERENCES items(id),
  quantity INTEGER,
  obtained_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Gyms
-- =========================
CREATE TABLE gyms (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  location_id INTEGER REFERENCES locations(id),
  type_specialty INTEGER REFERENCES types(id),
  difficulty_level INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Gym Leaders
-- =========================
CREATE TABLE gym_leaders (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  gym_id INTEGER REFERENCES gyms(id),
  age INTEGER,
  gender VARCHAR(10),
  experience_years INTEGER
);

-- =========================
-- Badges
-- =========================
CREATE TABLE badges (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  gym_id INTEGER REFERENCES gyms(id),
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Trainer Badges
-- =========================
CREATE TABLE trainer_badges (
  id SERIAL PRIMARY KEY,
  trainer_id INTEGER REFERENCES trainers(id),
  badge_id INTEGER REFERENCES badges(id),
  obtained_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Battles
-- =========================
CREATE TABLE battles (
  id SERIAL PRIMARY KEY,
  location_id INTEGER REFERENCES locations(id),
  battle_type VARCHAR(50),
  weather VARCHAR(50),
  battle_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- Battle Participants
-- =========================
CREATE TABLE battle_participants (
  id SERIAL PRIMARY KEY,
  battle_id INTEGER REFERENCES battles(id),
  trainer_id INTEGER REFERENCES trainers(id),
  team_size INTEGER
);

-- =========================
-- Battle Results
-- =========================
CREATE TABLE battle_results (
  id SERIAL PRIMARY KEY,
  battle_id INTEGER REFERENCES battles(id),
  winner_trainer_id INTEGER REFERENCES trainers(id),
  duration_seconds INTEGER
);

-- =========================
-- Pokemon Evolutions
-- =========================
CREATE TABLE pokemon_evolutions (
  id SERIAL PRIMARY KEY,
  from_pokemon_id INTEGER REFERENCES pokemon(id),
  to_pokemon_id INTEGER REFERENCES pokemon(id),
  level_required INTEGER,
  item_required INTEGER REFERENCES items(id)
);

-- =========================
-- Encounters
-- =========================
CREATE TABLE encounters (
  id SERIAL PRIMARY KEY,
  pokemon_id INTEGER REFERENCES pokemon(id),
  location_id INTEGER REFERENCES locations(id),
  min_level INTEGER,
  max_level INTEGER,
  encounter_rate INTEGER
);