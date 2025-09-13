-- MUN Attendance Tracker Database Schema

-- Drop tables if they exist (for fresh start)
DROP TABLE IF EXISTS attendance CASCADE;
DROP TABLE IF EXISTS delegates CASCADE;
DROP TABLE IF EXISTS committees CASCADE;

-- Create committees table
CREATE TABLE committees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create delegates table
CREATE TABLE delegates (
    id SERIAL PRIMARY KEY,
    committee_id INTEGER NOT NULL REFERENCES committees(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create attendance table
CREATE TABLE attendance (
    id SERIAL PRIMARY KEY,
    delegate_id INTEGER NOT NULL REFERENCES delegates(id) ON DELETE CASCADE,
    day1_present BOOLEAN DEFAULT FALSE,
    day2_present BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(delegate_id)
);

-- Insert committees
INSERT INTO committees (name) VALUES 
('G8'),
('G14'), 
('G20'),
('GSO'),
('GMC');

-- Insert sample delegates for each committee
-- G8 Committee (8 major developed countries)
INSERT INTO delegates (committee_id, name, country) VALUES 
((SELECT id FROM committees WHERE name = 'G8'), 'Sarah Johnson', 'United States'),
((SELECT id FROM committees WHERE name = 'G8'), 'Jean-Pierre Dubois', 'France'),
((SELECT id FROM committees WHERE name = 'G8'), 'Hiroshi Tanaka', 'Japan'),
((SELECT id FROM committees WHERE name = 'G8'), 'Emma Schmidt', 'Germany'),
((SELECT id FROM committees WHERE name = 'G8'), 'Alessandro Rossi', 'Italy'),
((SELECT id FROM committees WHERE name = 'G8'), 'Oliver Smith', 'United Kingdom'),
((SELECT id FROM committees WHERE name = 'G8'), 'Dmitri Volkov', 'Russia'),
((SELECT id FROM committees WHERE name = 'G8'), 'Sophie Martin', 'Canada');

-- G14 Committee (Group of 14 developing nations)
INSERT INTO delegates (committee_id, name, country) VALUES 
((SELECT id FROM committees WHERE name = 'G14'), 'Rajesh Patel', 'India'),
((SELECT id FROM committees WHERE name = 'G14'), 'Carlos Mendoza', 'Mexico'),
((SELECT id FROM committees WHERE name = 'G14'), 'Fatima Al-Zahra', 'Egypt'),
((SELECT id FROM committees WHERE name = 'G14'), 'João Silva', 'Brazil'),
((SELECT id FROM committees WHERE name = 'G14'), 'Amara Okafor', 'Nigeria'),
((SELECT id FROM committees WHERE name = 'G14'), 'María García', 'Argentina'),
((SELECT id FROM committees WHERE name = 'G14'), 'Kwame Asante', 'Ghana'),
((SELECT id FROM committees WHERE name = 'G14'), 'Priya Sharma', 'Bangladesh'),
((SELECT id FROM committees WHERE name = 'G14'), 'Hassan Ibrahim', 'Morocco'),
((SELECT id FROM committees WHERE name = 'G14'), 'Ana López', 'Chile'),
((SELECT id FROM committees WHERE name = 'G14'), 'Thandiwe Mthembu', 'South Africa'),
((SELECT id FROM committees WHERE name = 'G14'), 'Miguel Santos', 'Peru'),
((SELECT id FROM committees WHERE name = 'G14'), 'Aisha Kone', 'Senegal'),
((SELECT id FROM committees WHERE name = 'G14'), 'David Kim', 'South Korea');

-- G20 Committee (20 major economies)
INSERT INTO delegates (committee_id, name, country) VALUES 
((SELECT id FROM committees WHERE name = 'G20'), 'Li Wei', 'China'),
((SELECT id FROM committees WHERE name = 'G20'), 'Isabella Brown', 'Australia'),
((SELECT id FROM committees WHERE name = 'G20'), 'Ahmed Hassan', 'Saudi Arabia'),
((SELECT id FROM committees WHERE name = 'G20'), 'Olga Petrov', 'Russia'),
((SELECT id FROM committees WHERE name = 'G20'), 'Marco Bianchi', 'Italy'),
((SELECT id FROM committees WHERE name = 'G20'), 'Ravi Kumar', 'India'),
((SELECT id FROM committees WHERE name = 'G20'), 'Elena Rodriguez', 'Spain'),
((SELECT id FROM committees WHERE name = 'G20'), 'James Wilson', 'United Kingdom'),
((SELECT id FROM committees WHERE name = 'G20'), 'Yuki Sato', 'Japan'),
((SELECT id FROM committees WHERE name = 'G20'), 'Pierre Dupont', 'France'),
((SELECT id FROM committees WHERE name = 'G20'), 'Anna Mueller', 'Germany'),
((SELECT id FROM committees WHERE name = 'G20'), 'Lucas Anderson', 'Canada'),
((SELECT id FROM committees WHERE name = 'G20'), 'Diego Fernandez', 'Mexico'),
((SELECT id FROM committees WHERE name = 'G20'), 'Fatma Özkan', 'Turkey'),
((SELECT id FROM committees WHERE name = 'G20'), 'Chen Ming', 'Singapore'),
((SELECT id FROM committees WHERE name = 'G20'), 'Roberto Santos', 'Brazil'),
((SELECT id FROM committees WHERE name = 'G20'), 'Nadia Petrov', 'South Africa'),
((SELECT id FROM committees WHERE name = 'G20'), 'Michael Thompson', 'United States'),
((SELECT id FROM committees WHERE name = 'G20'), 'Park Min-jun', 'South Korea'),
((SELECT id FROM committees WHERE name = 'G20'), 'Giulia Romano', 'Argentina');

-- GSO Committee (General Security Organization)
INSERT INTO delegates (committee_id, name, country) VALUES 
((SELECT id FROM committees WHERE name = 'GSO'), 'Alexander Petrov', 'Russia'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Maya Patel', 'India'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Thomas Anderson', 'United States'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Liu Xiang', 'China'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Fatou Diallo', 'Senegal'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Carlos Vega', 'Colombia'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Ingrid Larsson', 'Sweden'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Jamal Al-Rashid', 'Jordan'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Emma Davies', 'United Kingdom'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Hans Müller', 'Germany'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Aisha Nakamura', 'Kenya'),
((SELECT id FROM committees WHERE name = 'GSO'), 'Victor Popov', 'Ukraine');

-- GMC Committee (Global Medical Council)
INSERT INTO delegates (committee_id, name, country) VALUES 
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Sarah Chen', 'Taiwan'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Ahmed El-Masry', 'Egypt'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Sofia Andersson', 'Norway'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Raj Krishnan', 'India'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Maria Gonzalez', 'Spain'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Jean-Luc Dubois', 'Belgium'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Kenji Yamamoto', 'Japan'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Elena Volkov', 'Russia'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Isaac Osei', 'Ghana'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Ana Silva', 'Portugal'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Michael Roberts', 'Australia'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Fatima Al-Kindi', 'Oman'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Lars Hansen', 'Denmark'),
((SELECT id FROM committees WHERE name = 'GMC'), 'Dr. Carmen Rodriguez', 'Mexico');

-- Create indexes for better performance
CREATE INDEX idx_delegates_committee ON delegates(committee_id);
CREATE INDEX idx_attendance_delegate ON attendance(delegate_id);

-- Sample attendance data (some delegates already marked as present for testing)
INSERT INTO attendance (delegate_id, day1_present, day2_present) VALUES 
-- G8 - some sample attendance
((SELECT id FROM delegates WHERE name = 'Sarah Johnson'), TRUE, FALSE),
((SELECT id FROM delegates WHERE name = 'Jean-Pierre Dubois'), TRUE, TRUE),
((SELECT id FROM delegates WHERE name = 'Hiroshi Tanaka'), FALSE, TRUE),

-- G20 - some sample attendance  
((SELECT id FROM delegates WHERE name = 'Li Wei'), TRUE, TRUE),
((SELECT id FROM delegates WHERE name = 'Isabella Brown'), TRUE, FALSE),
((SELECT id FROM delegates WHERE name = 'Ahmed Hassan'), FALSE, FALSE),

-- GSO - some sample attendance
((SELECT id FROM delegates WHERE name = 'Alexander Petrov'), TRUE, TRUE),
((SELECT id FROM delegates WHERE name = 'Maya Patel'), FALSE, TRUE),

-- GMC - some sample attendance
((SELECT id FROM delegates WHERE name = 'Dr. Sarah Chen'), TRUE, TRUE),
((SELECT id FROM delegates WHERE name = 'Dr. Ahmed El-Masry'), TRUE, FALSE);

-- Verify the setup
SELECT 
    c.name as committee,
    COUNT(d.id) as delegate_count,
    COUNT(a.id) as attendance_records
FROM committees c
LEFT JOIN delegates d ON c.id = d.committee_id
LEFT JOIN attendance a ON d.id = a.delegate_id
GROUP BY c.id, c.name
ORDER BY c.name;