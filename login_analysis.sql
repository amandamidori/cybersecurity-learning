-- Create a table to store login attempts

CREATE TABLE login_attempts (
    id INTEGER PRIMARY KEY,
    username TEXT,
    ip_address TEXT,
    login_status TEXT
);

-- Insert some sample data

INSERT INTO login_attempts
(username, ip_address, login_status)
VALUES
('alice', '192.168.1.10', 'success'),
('bob', '192.168.1.20', 'failed'),
('alice', '192.168.1.10', 'failed'),
('charlie', '192.168.1.30', 'failed');

-- Analyze failed login attempts

SELECT
    username,
    COUNT(*) AS failed_attempts
FROM login_attempts
WHERE login_status = 'failed'
GROUP BY username;

