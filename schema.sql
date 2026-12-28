-- Nejmenší sada tabulek, se kterou aplikace funguje (MySQL 8 / MariaDB).

CREATE TABLE oris_events (
    oris_id INT PRIMARY KEY,
    name VARCHAR(255),
    event_date DATE,
    sport_id VARCHAR(10),
    sport_name VARCHAR(50),
    discipline_name VARCHAR(100),
    level_code VARCHAR(50),
    level_name VARCHAR(100),
    region VARCHAR(100),
    clubs VARCHAR(255),
    entries_count INT DEFAULT 0,
    is_cancelled TINYINT DEFAULT 0,
    has_ranking TINYINT DEFAULT 0,
    ranking_type VARCHAR(10) NULL,
    ranking_decision_date DATE NULL,
    detail_synced_at DATETIME NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE ranking_snapshots (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ranking_type VARCHAR(10) NOT NULL,
    gender CHAR(1) NOT NULL,
    decision_date DATE NOT NULL,
    source_url VARCHAR(500),
    imported_at DATETIME,
    UNIQUE KEY snapshot (ranking_type, gender, decision_date)
) DEFAULT CHARSET = utf8mb4;

CREATE TABLE ranking_entries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    snapshot_id INT NOT NULL,
    reg_no VARCHAR(10),
    last_name VARCHAR(100),
    first_name VARCHAR(100),
    rank_position INT,
    points INT,
    ranking_coef DECIMAL(10,2),
    KEY snapshot_id (snapshot_id)
) DEFAULT CHARSET = utf8mb4;
