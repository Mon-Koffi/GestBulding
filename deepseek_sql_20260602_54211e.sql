-- Documents
CREATE TABLE documents (
    id SERIAL PRIMARY KEY,
    chantier_id INTEGER REFERENCES chantiers(id),
    type VARCHAR(20),
    fichier_url TEXT,
    signature TEXT,
    version INTEGER DEFAULT 1,
    uploaded_by UUID REFERENCES users(id),
    created_at TIMESTAMP DEFAULT NOW()
);

-- Factures
CREATE TABLE invoices (
    id SERIAL PRIMARY KEY,
    chantier_id INTEGER REFERENCES chantiers(id),
    numero VARCHAR(50) UNIQUE,
    montant INTEGER,
    statut VARCHAR(20) DEFAULT 'en_attente',
    stripe_payment_intent_id TEXT,
    pdf_url TEXT,
    paid_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Abonnements
CREATE TABLE subscriptions (
    id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    stripe_subscription_id TEXT,
    statut VARCHAR(20),
    formule VARCHAR(20),
    current_period_end TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Préférences dashboard
CREATE TABLE dashboard_preferences (
    user_id UUID PRIMARY KEY REFERENCES users(id),
    widgets JSONB DEFAULT '[]',
    theme TEXT DEFAULT 'light',
    last_modified TIMESTAMP DEFAULT NOW()
);