
CREATE TABLE IF NOT EXISTS Accounts (
    AccountID INTEGER PRIMARY KEY AUTO_INCREMENT,
    CustomerName TEXT NOT NULL
    Balance REAL NOT NULL
);

INSERT INTO Accounts (CustomerName, Balance) VALUES
('Ali', 60000),
('Sara', 45000),
('Ahmed', 50000),
('Zara', 70000),
('Bilal', 30000);

SELECT CustomerName, Balance
FROM Accounts
WHERE Balance > (
    SELECT AVG(Balance) FROM Accounts
);