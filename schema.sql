
-- FarmSense PostgreSQL schema
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(150) UNIQUE NOT NULL,
    email VARCHAR(254),
    phone VARCHAR(20),
    password VARCHAR(128) NOT NULL,
    role VARCHAR(20) DEFAULT 'farmer'
);

CREATE TABLE crops (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    scientific_name VARCHAR(200)
);

CREATE TABLE diseases (
    id SERIAL PRIMARY KEY,
    crop_id INTEGER REFERENCES crops(id),
    name VARCHAR(200),
    symptoms TEXT,
    treatment TEXT,
    severity VARCHAR(50)
);

CREATE TABLE image_reports (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    farm_name VARCHAR(200),
    crop_id INTEGER REFERENCES crops(id),
    image_url TEXT,
    predicted_label VARCHAR(200),
    confidence REAL,
    confirmed_label VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE market_prices (
    id SERIAL PRIMARY KEY,
    market_name VARCHAR(200),
    crop_id INTEGER REFERENCES crops(id),
    price NUMERIC,
    unit VARCHAR(50),
    date DATE,
    source VARCHAR(200)
);
