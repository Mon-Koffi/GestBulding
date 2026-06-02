-- Nouvelle table dans schema.sql
CREATE TABLE documents (
    id SERIAL PRIMARY KEY,
    chantier_id INTEGER REFERENCES chantiers(id),
    type VARCHAR(20) CHECK (type IN ('devis', 'facture', 'plan', 'cr')),
    fichier_url TEXT,
    signature TEXT,
    version INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT NOW()
);