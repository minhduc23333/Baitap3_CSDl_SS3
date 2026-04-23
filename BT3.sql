
CREATE TABLE customers (
    customersId INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100),
    lastPurchaseDate DATE,
    status VARCHAR(20),
    gender VARCHAR(10),
    dateOfBirth DATE,
    points INT,
    address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO customers(fullname, email, city, lastPurchaseDate, status) VALUES
('Nguyễn Văn A', 'a@gmail.com', 'Hà Nội', '2025-09-01', 'Active'),
('Trần Thị B', 'b@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
('Trần Thị C', NULL, 'Hà Nội', '2025-08-15', 'Active'),
('Trần Thị D', 'd@gmail.com', 'Hà Nội', '2025-07-01', 'Locked'),
('Trần Thị E', 'e@gmail.com', 'TPHCM', '2025-06-01', 'Active');

SELECT fullname, email
FROM customers
WHERE city = 'Hà Nội'
  AND email IS NOT NULL
  AND status = 'Active'
  AND lastPurchaseDate <= DATE_SUB('2026-04-01', INTERVAL 6 MONTH);