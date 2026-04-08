CREATE TABLE users (
    user_id VARCHAR(50),
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address VARCHAR(200)
);

CREATE TABLE bookings (
    booking_id VARCHAR(50),
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50),
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity FLOAT
);

CREATE TABLE items (
    item_id VARCHAR(50),
    item_name VARCHAR(100),
    item_rate FLOAT
);

INSERT INTO users VALUES
('u1', 'John Doe', '9876543210', 'john@example.com', 'Street 1'),
('u2', 'Alice Smith', '9123456780', 'alice@example.com', 'Street 2'),
('u3', 'Bob Lee', '9988776655', 'bob@example.com', 'Street 3');

INSERT INTO bookings VALUES
('b1', '2021-10-10 10:00:00', 'r101', 'u1'),
('b2', '2021-11-15 12:00:00', 'r102', 'u1'),
('b3', '2021-11-20 14:00:00', 'r201', 'u2'),
('b4', '2021-09-25 09:30:00', 'r105', 'u3');

INSERT INTO items VALUES
('i1', 'Tawa Paratha', 20),
('i2', 'Mix Veg', 100),
('i3', 'Paneer Butter Masala', 200);

INSERT INTO booking_commercials VALUES
('c1', 'b2', 'bill1', '2021-11-15 13:00:00', 'i1', 5),
('c2', 'b2', 'bill1', '2021-11-15 13:00:00', 'i2', 2),
('c3', 'b3', 'bill2', '2021-11-20 15:00:00', 'i3', 3),
('c4', 'b1', 'bill3', '2021-10-10 11:00:00', 'i2', 15),
('c5', 'b1', 'bill3', '2021-10-10 11:00:00', 'i3', 5);