/* =====================================================
    TABLES MULTI-LOGS
===================================================== */

-- SSH
CREATE TABLE IF NOT EXISTS log_ssh (
    id SERIAL PRIMARY KEY,
    username TEXT,
    ip TEXT,
    status TEXT, -- success / failed
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- FIREWALL
CREATE TABLE IF NOT EXISTS log_firewall (
    id SERIAL PRIMARY KEY,
    ip TEXT,
    action TEXT, -- allowed / blocked
    port INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- DATABASE
CREATE TABLE IF NOT EXISTS log_db (
    id SERIAL PRIMARY KEY,
    username TEXT,
    ip TEXT,
    query TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
