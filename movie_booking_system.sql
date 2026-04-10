-- ============================================================
--   DINESH'S MOVIE BOOKING SYSTEM — SQL MINI PROJECT
-- ============================================================

USE movie_booking_system;


-- ============================================================
--  TABLE CREATION
-- ============================================================

CREATE TABLE Movies (
    movie_id      INT           PRIMARY KEY AUTO_INCREMENT,
    title         VARCHAR(150)  NOT NULL,
    genre         VARCHAR(30)   NOT NULL,
    duration_mins INT           NOT NULL CHECK (duration_mins > 0),
    language      VARCHAR(30)   DEFAULT 'Tamil',
    is_active     TINYINT(1)    DEFAULT 1
);

CREATE TABLE Screens (
    screen_id    INT          PRIMARY KEY AUTO_INCREMENT,
    screen_name  VARCHAR(30)  NOT NULL
);

CREATE TABLE Shows (
    show_id     INT          PRIMARY KEY AUTO_INCREMENT,
    movie_id    INT          NOT NULL,
    screen_id   INT          NOT NULL,
    show_date   DATE         NOT NULL,
    show_time   VARCHAR(15)  NOT NULL,
    status      VARCHAR(20)  DEFAULT 'Scheduled',
    FOREIGN KEY (movie_id)  REFERENCES Movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Users (
    user_id    INT           PRIMARY KEY AUTO_INCREMENT,
    username   VARCHAR(80)   NOT NULL UNIQUE,
    password   VARCHAR(100)  NOT NULL,
    phone      VARCHAR(15)   NOT NULL,
    created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Seats (
    seat_id    INT    PRIMARY KEY AUTO_INCREMENT,
    screen_id  INT    NOT NULL,
    row_label  CHAR(1) NOT NULL,
    col_number INT    NOT NULL,
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id),
    UNIQUE (screen_id, row_label, col_number)
);

CREATE TABLE Bookings (
    booking_id   INT           PRIMARY KEY AUTO_INCREMENT,
    user_id      INT           NOT NULL,
    show_id      INT           NOT NULL,
    seat_id      INT           NOT NULL,
    amount_paid  DECIMAL(8,2)  NOT NULL,
    payment_mode VARCHAR(20)   DEFAULT 'Cash',
    status       VARCHAR(20)   DEFAULT 'Confirmed',
    booked_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);


-- ============================================================
--  SAMPLE DATA
-- ============================================================

INSERT INTO Movies (title, genre, duration_mins, language) VALUES
    ('Avengers',        'ACTION',    180, 'English'),
    ('Interstellar',    'SCIFI',     170, 'English'),
    ('Frozen',          'ANIMATION', 120, 'English'),
    ('Inception',       'SCIFI',     150, 'English'),
    ('Titanic',         'DRAMA',     180, 'English'),
    ('Leo',             'ACTION',    167, 'Tamil'),
    ('Jailer',          'ACTION',    168, 'Tamil'),
    ('Vikram',          'ACTION',    174, 'Tamil'),
    ('Kaithi',          'ACTION',    145, 'Tamil'),
    ('Master',          'ACTION',    179, 'Tamil'),
    ('96',              'DRAMA',     158, 'Tamil'),
    ('Soorarai Pottru', 'DRAMA',     153, 'Tamil'),
    ('Mersal',          'ACTION',    170, 'Tamil'),
    ('Bigil',           'ACTION',    179, 'Tamil'),
    ('Ponniyin Selvan', 'DRAMA',     167, 'Tamil');

INSERT INTO Screens (screen_name) VALUES
    ('Screen 1'),
    ('Screen 2'),
    ('Screen 3');

INSERT INTO Shows (movie_id, screen_id, show_date, show_time, status) VALUES
    (1,  1, '2024-06-01', '10:00 AM', 'Completed'),
    (2,  2, '2024-06-01', '01:30 PM', 'Completed'),
    (3,  1, '2024-06-01', '04:00 PM', 'Completed'),
    (4,  2, '2024-06-01', '06:30 PM', 'Completed'),
    (5,  1, '2024-06-01', '09:00 PM', 'Completed'),
    (6,  3, '2024-06-02', '10:00 AM', 'Completed'),
    (7,  1, '2024-06-02', '01:00 PM', 'Completed'),
    (8,  2, '2024-06-02', '04:30 PM', 'Completed'),
    (9,  3, '2024-06-02', '07:00 PM', 'Completed'),
    (10, 1, '2024-06-03', '10:00 AM', 'Completed'),
    (11, 2, '2024-06-03', '01:30 PM', 'Completed'),
    (12, 3, '2024-06-03', '04:00 PM', 'Completed'),
    (13, 1, '2024-06-03', '07:00 PM', 'Completed'),
    (14, 2, '2024-06-04', '10:00 AM', 'Completed'),
    (15, 3, '2024-06-04', '01:30 PM', 'Completed'),
    (6,  1, '2024-06-04', '04:00 PM', 'Scheduled'),
    (7,  2, '2024-06-04', '07:00 PM', 'Scheduled'),
    (1,  3, '2024-06-05', '10:00 AM', 'Scheduled'),
    (4,  1, '2024-06-05', '01:30 PM', 'Scheduled'),
    (10, 2, '2024-06-05', '04:30 PM', 'Scheduled');

-- Seats for all 3 screens (rows A/B/C, cols 1-5)
INSERT INTO Seats (screen_id, row_label, col_number) VALUES
    (1,'A',1),(1,'A',2),(1,'A',3),(1,'A',4),(1,'A',5),
    (1,'B',1),(1,'B',2),(1,'B',3),(1,'B',4),(1,'B',5),
    (1,'C',1),(1,'C',2),(1,'C',3),(1,'C',4),(1,'C',5),
    (2,'A',1),(2,'A',2),(2,'A',3),(2,'A',4),(2,'A',5),
    (2,'B',1),(2,'B',2),(2,'B',3),(2,'B',4),(2,'B',5),
    (2,'C',1),(2,'C',2),(2,'C',3),(2,'C',4),(2,'C',5),
    (3,'A',1),(3,'A',2),(3,'A',3),(3,'A',4),(3,'A',5),
    (3,'B',1),(3,'B',2),(3,'B',3),(3,'B',4),(3,'B',5),
    (3,'C',1),(3,'C',2),(3,'C',3),(3,'C',4),(3,'C',5);

INSERT INTO Users (username, password, phone) VALUES
    ('karthick', 'pass1', '9000000001'),
    ('asir',     'pass2', '9000000002'),
    ('mithun',   'pass3', '9000000003'),
    ('kevin',    'pass4', '9000000004'),
    ('dinesh',   'pass5', '9000000005'),
    ('priya',    'pass6', '9000000006'),
    ('sankar',   'pass7', '9000000007'),
    ('ravi',     'pass8', '9000000008');

INSERT INTO Bookings (user_id, show_id, seat_id, amount_paid, payment_mode, status) VALUES
    (1,  1,  1,  200, 'UPI',  'Confirmed'),
    (2,  1,  2,  200, 'Card', 'Confirmed'),
    (3,  1,  6,  250, 'Cash', 'Confirmed'),
    (4,  2,  16, 200, 'UPI',  'Confirmed'),
    (5,  2,  17, 200, 'UPI',  'Confirmed'),
    (1,  2,  21, 300, 'Card', 'Confirmed'),
    (6,  3,  3,  200, 'Cash', 'Confirmed'),
    (7,  4,  17, 200, 'UPI',  'Confirmed'),
    (8,  4,  18, 200, 'Card', 'Confirmed'),
    (5,  5,  11, 300, 'Card', 'Confirmed'),
    (3,  5,  12, 300, 'Cash', 'Confirmed'),
    (2,  6,  31, 200, 'UPI',  'Confirmed'),
    (1,  6,  32, 250, 'UPI',  'Confirmed'),
    (4,  7,  4,  200, 'Card', 'Confirmed'),
    (6,  7,  5,  200, 'Cash', 'Cancelled'),
    (7,  8,  19, 250, 'UPI',  'Confirmed'),
    (8,  8,  20, 250, 'Card', 'Confirmed'),
    (5,  9,  33, 200, 'Cash', 'Confirmed'),
    (3,  9,  34, 200, 'UPI',  'Confirmed'),
    (2,  10, 7,  200, 'Card', 'Confirmed'),
    (1,  10, 8,  200, 'UPI',  'Confirmed'),
    (4,  11, 22, 250, 'Cash', 'Confirmed'),
    (6,  11, 23, 250, 'Card', 'Confirmed'),
    (7,  12, 36, 200, 'UPI',  'Confirmed'),
    (8,  12, 37, 200, 'UPI',  'Confirmed'),
    (5,  13, 13, 300, 'Card', 'Confirmed'),
    (3,  13, 14, 300, 'Cash', 'Confirmed'),
    (2,  14, 24, 200, 'UPI',  'Confirmed'),
    (1,  14, 25, 200, 'Card', 'Cancelled'),
    (4,  15, 38, 250, 'UPI',  'Confirmed'),
    (6,  15, 39, 250, 'Cash', 'Confirmed'),
    (7,  1,  9,  250, 'UPI',  'Confirmed'),
    (8,  2,  26, 250, 'Card', 'Confirmed'),
    (5,  3,  10, 250, 'Cash', 'Confirmed'),
    (3,  6,  40, 300, 'UPI',  'Confirmed'),
    (2,  7,  15, 300, 'Card', 'Confirmed');


-- ============================================================
--  INDEXES
-- ============================================================

CREATE INDEX idx_show_movie   ON Shows(movie_id);
CREATE INDEX idx_show_date    ON Shows(show_date);
CREATE INDEX idx_booking_user ON Bookings(user_id);
CREATE INDEX idx_booking_show ON Bookings(show_id);


-- ============================================================
--  VIEWS
-- ============================================================

-- Show seat availability
CREATE VIEW show_availability AS
SELECT
    sh.show_id,
    m.title,
    m.language,
    sc.screen_name,
    sh.show_date,
    sh.show_time,
    sh.status,
    15 AS total_seats,
    15 - COUNT(b.booking_id) AS available_seats
FROM Shows sh
JOIN Movies  m  ON m.movie_id   = sh.movie_id
JOIN Screens sc ON sc.screen_id = sh.screen_id
LEFT JOIN Bookings b ON b.show_id = sh.show_id AND b.status = 'Confirmed'
GROUP BY sh.show_id, m.title, m.language, sc.screen_name, sh.show_date, sh.show_time, sh.status;

SELECT * FROM show_availability;


-- User booking history
CREATE VIEW user_booking_history AS
SELECT
    u.username,
    m.title        AS movie,
    m.language,
    sc.screen_name,
    sh.show_date,
    sh.show_time,
    CONCAT(s.row_label, s.col_number) AS seat,
    b.amount_paid,
    b.payment_mode,
    b.status,
    b.booked_at
FROM Bookings b
JOIN Users   u  ON u.user_id    = b.user_id
JOIN Shows   sh ON sh.show_id   = b.show_id
JOIN Movies  m  ON m.movie_id   = sh.movie_id
JOIN Screens sc ON sc.screen_id = sh.screen_id
JOIN Seats   s  ON s.seat_id    = b.seat_id;

SELECT * FROM user_booking_history;


-- Movie revenue summary
CREATE VIEW movie_revenue_summary AS
SELECT
    m.title,
    m.genre,
    m.language,
    COUNT(b.booking_id) AS total_bookings,
    SUM(b.amount_paid)  AS total_revenue
FROM Movies m
LEFT JOIN Shows    sh ON sh.movie_id = m.movie_id
LEFT JOIN Bookings b  ON b.show_id  = sh.show_id AND b.status = 'Confirmed'
GROUP BY m.movie_id, m.title, m.genre, m.language;

SELECT * FROM movie_revenue_summary;


-- ============================================================
--  QUERIES
-- ============================================================

-- Query 1: Most Booked Movies
SELECT
    m.title,
    m.language,
    m.genre,
    COUNT(b.booking_id) AS total_bookings
FROM Movies m
JOIN Shows    sh ON sh.movie_id = m.movie_id
JOIN Bookings b  ON b.show_id  = sh.show_id AND b.status = 'Confirmed'
GROUP BY m.movie_id, m.title, m.language, m.genre
ORDER BY total_bookings DESC;


-- Query 2: Total Revenue Per Movie
SELECT
    m.title,
    m.language,
    SUM(b.amount_paid) AS total_revenue
FROM Movies m
JOIN Shows    sh ON sh.movie_id = m.movie_id
JOIN Bookings b  ON b.show_id  = sh.show_id AND b.status = 'Confirmed'
GROUP BY m.movie_id, m.title, m.language
ORDER BY total_revenue DESC;


-- Query 3: Revenue Per Month
SELECT
    DATE_FORMAT(b.booked_at, '%Y-%m') AS month,
    COUNT(b.booking_id)               AS tickets_sold,
    SUM(b.amount_paid)                AS revenue
FROM Bookings b
WHERE b.status = 'Confirmed'
GROUP BY month
ORDER BY month;


-- Query 4: Most Active Users
SELECT
    u.username,
    u.phone,
    COUNT(b.booking_id) AS total_bookings,
    SUM(b.amount_paid)  AS total_spent
FROM Users u
LEFT JOIN Bookings b ON b.user_id = u.user_id AND b.status = 'Confirmed'
GROUP BY u.user_id, u.username, u.phone
ORDER BY total_bookings DESC;


-- Query 5: Show Occupancy Rate
SELECT
    m.title,
    sc.screen_name,
    sh.show_date,
    sh.show_time,
    COUNT(b.booking_id)                         AS booked_seats,
    ROUND(COUNT(b.booking_id) * 100.0 / 15, 2) AS occupancy_pct
FROM Shows sh
JOIN Movies   m  ON m.movie_id   = sh.movie_id
JOIN Screens  sc ON sc.screen_id = sh.screen_id
LEFT JOIN Bookings b ON b.show_id = sh.show_id AND b.status = 'Confirmed'
GROUP BY sh.show_id, m.title, sc.screen_name, sh.show_date, sh.show_time
ORDER BY occupancy_pct DESC;


-- Query 6: Cancellation Rate Per Movie
SELECT
    m.title,
    COUNT(b.booking_id)                                                      AS total_bookings,
    SUM(CASE WHEN b.status = 'Cancelled' THEN 1 ELSE 0 END)                 AS cancellations,
    ROUND(SUM(CASE WHEN b.status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0
          / COUNT(b.booking_id), 2)                                          AS cancel_rate_pct
FROM Movies m
JOIN Shows    sh ON sh.movie_id = m.movie_id
JOIN Bookings b  ON b.show_id  = sh.show_id
GROUP BY m.movie_id, m.title
ORDER BY cancel_rate_pct DESC;


-- Query 7: Revenue by Language (Tamil vs English)
SELECT
    m.language,
    COUNT(b.booking_id) AS tickets_sold,
    SUM(b.amount_paid)  AS total_revenue
FROM Bookings b
JOIN Shows  sh ON sh.show_id  = b.show_id
JOIN Movies m  ON m.movie_id  = sh.movie_id
WHERE b.status = 'Confirmed'
GROUP BY m.language
ORDER BY total_revenue DESC;


-- Query 8: Revenue by Genre
SELECT
    m.genre,
    COUNT(b.booking_id) AS tickets_sold,
    SUM(b.amount_paid)  AS total_revenue
FROM Bookings b
JOIN Shows  sh ON sh.show_id = b.show_id
JOIN Movies m  ON m.movie_id = sh.movie_id
WHERE b.status = 'Confirmed'
GROUP BY m.genre
ORDER BY total_revenue DESC;


-- Query 9: Users Who Booked More Than 3 Times
SELECT
    u.username,
    u.phone,
    COUNT(b.booking_id) AS booking_count
FROM Users u
JOIN Bookings b ON b.user_id = u.user_id AND b.status = 'Confirmed'
GROUP BY u.user_id, u.username, u.phone
HAVING booking_count > 3
ORDER BY booking_count DESC;


-- Query 10: Movies With No Bookings
SELECT
    m.title,
    m.genre,
    m.language
FROM Movies m
LEFT JOIN Shows    sh ON sh.movie_id = m.movie_id
LEFT JOIN Bookings b  ON b.show_id  = sh.show_id AND b.status = 'Confirmed'
WHERE b.booking_id IS NULL;


-- Query 11: Revenue by Payment Mode
SELECT
    payment_mode,
    COUNT(booking_id)  AS total_transactions,
    SUM(amount_paid)   AS total_collected
FROM Bookings
WHERE status = 'Confirmed'
GROUP BY payment_mode
ORDER BY total_collected DESC;


-- Query 12: Shows Happening on a Specific Date
SELECT
    m.title,
    m.language,
    sc.screen_name,
    sh.show_time,
    sh.status
FROM Shows sh
JOIN Movies  m  ON m.movie_id   = sh.movie_id
JOIN Screens sc ON sc.screen_id = sh.screen_id
WHERE sh.show_date = '2024-06-02'
ORDER BY sh.show_time;


-- Query 13: Most Popular Screen by Bookings
SELECT
    sc.screen_name,
    COUNT(b.booking_id) AS total_bookings,
    SUM(b.amount_paid)  AS total_revenue
FROM Bookings b
JOIN Shows   sh ON sh.show_id   = b.show_id
JOIN Screens sc ON sc.screen_id = sh.screen_id
WHERE b.status = 'Confirmed'
GROUP BY sc.screen_id, sc.screen_name
ORDER BY total_bookings DESC;


-- Query 14: Users Who Spent More Than Average
SELECT
    u.username,
    SUM(b.amount_paid) AS total_spent
FROM Users u
JOIN Bookings b ON b.user_id = u.user_id AND b.status = 'Confirmed'
GROUP BY u.user_id, u.username
HAVING total_spent > (
    SELECT AVG(sub.total)
    FROM (
        SELECT SUM(amount_paid) AS total
        FROM Bookings
        WHERE status = 'Confirmed'
        GROUP BY user_id
    ) sub
)
ORDER BY total_spent DESC;


-- Query 15: Tamil Movies With Most Shows Scheduled
SELECT
    m.title,
    COUNT(sh.show_id) AS total_shows
FROM Movies m
JOIN Shows sh ON sh.movie_id = m.movie_id
WHERE m.language = 'Tamil'
GROUP BY m.movie_id, m.title
ORDER BY total_shows DESC;


-- ============================================================
--  STORED PROCEDURES
-- ============================================================

DELIMITER //

CREATE PROCEDURE GetUserBookings(IN p_username VARCHAR(80))
BEGIN
    SELECT
        b.booking_id,
        m.title      AS movie,
        sh.show_date,
        sh.show_time,
        CONCAT(s.row_label, s.col_number) AS seat,
        b.amount_paid,
        b.payment_mode,
        b.status
    FROM Bookings b
    JOIN Users   u  ON u.user_id   = b.user_id
    JOIN Shows   sh ON sh.show_id  = b.show_id
    JOIN Movies  m  ON m.movie_id  = sh.movie_id
    JOIN Seats   s  ON s.seat_id   = b.seat_id
    WHERE u.username = p_username
    ORDER BY b.booked_at DESC;
END //



CALL GetUserBookings('karthick');


-- ============================================================
--  TRIGGERS
-- ============================================================

DELIMITER //

CREATE TRIGGER prevent_double_booking
BEFORE INSERT ON Bookings
FOR EACH ROW
BEGIN
    DECLARE cnt INT;
    SELECT COUNT(*) INTO cnt
    FROM Bookings
    WHERE show_id = NEW.show_id
      AND seat_id = NEW.seat_id
      AND status  = 'Confirmed';
    IF cnt > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat already booked for this show!';
    END IF;
END //

DELIMITER ;


-- ============================================================
--  WINDOW FUNCTIONS
-- ============================================================

-- Movie rank by revenue within each genre
SELECT
    m.genre,
    m.title,
    m.language,
    IFNULL(SUM(b.amount_paid), 0) AS revenue,
    RANK() OVER (PARTITION BY m.genre ORDER BY IFNULL(SUM(b.amount_paid), 0) DESC) AS rank_in_genre
FROM Movies m
LEFT JOIN Shows    sh ON sh.movie_id = m.movie_id
LEFT JOIN Bookings b  ON b.show_id  = sh.show_id AND b.status = 'Confirmed'
GROUP BY m.genre, m.movie_id, m.title, m.language
ORDER BY m.genre, rank_in_genre;


-- Running total revenue over time
SELECT
    DATE(b.booked_at)            AS booking_date,
    SUM(b.amount_paid)           AS daily_revenue,
    SUM(SUM(b.amount_paid)) OVER (ORDER BY DATE(b.booked_at)) AS running_total
FROM Bookings b
WHERE b.status = 'Confirmed'
GROUP BY DATE(b.booked_at)
ORDER BY booking_date;


-- ============================================================
--  ROLE-BASED ACCESS CONTROL (RBAC)
-- ============================================================
 
-- -----------------------------------------------
-- ROLE 1: ADMIN
-- Full access to everything
-- -----------------------------------------------
 
CREATE USER IF NOT EXISTS 'booking_admin'@'localhost'
    IDENTIFIED BY 'Admin@2024';
 
GRANT ALL PRIVILEGES ON movie_booking_system.*
    TO 'booking_admin'@'localhost'
    WITH GRANT OPTION;
 
-- Revoke ability to grant privileges to others (keep full data access)
-- REVOKE GRANT OPTION ON movie_booking_system.*
--     FROM 'booking_admin'@'localhost';
 
-- Revoke everything and remove access entirely
-- REVOKE ALL PRIVILEGES ON movie_booking_system.*
--     FROM 'booking_admin'@'localhost';
 
 
-- -----------------------------------------------
-- ROLE 2: CASHIER
-- Can view shows/seats, manage bookings
-- -----------------------------------------------
 
CREATE USER IF NOT EXISTS 'cashier_user'@'localhost'
    IDENTIFIED BY 'Cashier@2024';
 
GRANT SELECT ON movie_booking_system.Movies            TO 'cashier_user'@'localhost';
GRANT SELECT ON movie_booking_system.Shows             TO 'cashier_user'@'localhost';
GRANT SELECT ON movie_booking_system.Seats             TO 'cashier_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON movie_booking_system.Bookings TO 'cashier_user'@'localhost';
GRANT SELECT ON movie_booking_system.show_availability TO 'cashier_user'@'localhost';
 
-- Revoke INSERT on Bookings (view-only mode during off hours)
-- REVOKE INSERT ON movie_booking_system.Bookings
--     FROM 'cashier_user'@'localhost';
 
-- Revoke UPDATE on Bookings (prevent cancellation edits)
-- REVOKE UPDATE ON movie_booking_system.Bookings
--     FROM 'cashier_user'@'localhost';
 
-- Revoke all Bookings access
-- REVOKE ALL PRIVILEGES ON movie_booking_system.Bookings
--     FROM 'cashier_user'@'localhost';
 
 
-- -----------------------------------------------
-- ROLE 3: CUSTOMER
-- Can browse shows and view own bookings via procedures
-- -----------------------------------------------
 
CREATE USER IF NOT EXISTS 'customer_user'@'localhost'
    IDENTIFIED BY 'Customer@2024';
 
GRANT SELECT ON movie_booking_system.Movies            TO 'customer_user'@'localhost';
GRANT SELECT ON movie_booking_system.Shows             TO 'customer_user'@'localhost';
GRANT SELECT ON movie_booking_system.show_availability TO 'customer_user'@'localhost';
GRANT EXECUTE ON PROCEDURE movie_booking_system.GetUserBookings   TO 'customer_user'@'localhost';
 
-- Revoke procedure access (if customer account is suspended)
-- REVOKE EXECUTE ON PROCEDURE movie_booking_system.GetUserBookings
--     FROM 'customer_user'@'localhost';
 
-- Revoke EXECUTE on GetAvailableSeats
-- REVOKE EXECUTE ON PROCEDURE movie_booking_system.GetAvailableSeats
--     FROM 'customer_user'@'localhost';
 
-- Revoke all access (account deletion / ban)
-- REVOKE ALL PRIVILEGES ON movie_booking_system.*
--     FROM 'customer_user'@'localhost';
 
 
-- -----------------------------------------------
-- Verify
-- -----------------------------------------------
 
SELECT user, host FROM mysql.user
WHERE user IN ('booking_admin', 'cashier_user', 'customer_user');
 
SHOW GRANTS FOR 'booking_admin'@'localhost';
SHOW GRANTS FOR 'cashier_user'@'localhost';
SHOW GRANTS FOR 'customer_user'@'localhost';