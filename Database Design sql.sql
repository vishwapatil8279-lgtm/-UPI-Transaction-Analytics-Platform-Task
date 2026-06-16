CREATE TABLE Transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id VARCHAR(50),
    sender_id INT,
    receiver_id INT,
    merchant_id INT,
    amount DECIMAL(12,2),
    status VARCHAR(20),
    failure_reason VARCHAR(100),
    bank_name VARCHAR(50),
    transaction_type VARCHAR(50),
    transaction_time DATETIME
);
CREATE TABLE Merchants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_name VARCHAR(100),
    category VARCHAR(50),
    created_at DATETIME
);

CREATE TABLE Users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100),
    bank_name VARCHAR(50),
    created_at DATETIME
);


