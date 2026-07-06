-- Schema do banco do Corpore Health Map
-- Rode este script no phpMyAdmin do novo banco criado na Hostinger

CREATE TABLE IF NOT EXISTS leads (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  phone VARCHAR(50),
  email VARCHAR(255),
  neighborhood VARCHAR(255),
  activity_level VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS assessments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  lead_id INT,
  health_score INT,
  health_score_class VARCHAR(50),
  ipm INT,
  ipm_class VARCHAR(50),
  imc DECIMAL(5,2),
  imc_class VARCHAR(50),
  profile_id VARCHAR(50),
  profile_name VARCHAR(255),
  pillar_scores JSON,
  strongest_pillar VARCHAR(50),
  weakest_pillar VARCHAR(50),
  priority_pillar VARCHAR(50),
  age INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (lead_id) REFERENCES leads(id)
);

CREATE TABLE IF NOT EXISTS pillar_answers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  assessment_id INT,
  pillar_name VARCHAR(50),
  pillar_display_name VARCHAR(100),
  question_index INT,
  question_text TEXT,
  option_label VARCHAR(255),
  score INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (assessment_id) REFERENCES assessments(id)
);
