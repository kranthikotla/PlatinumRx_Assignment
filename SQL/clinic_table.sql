CREATE TABLE clinics (
    cid VARCHAR(50),
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50),
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50),
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount FLOAT,
    datetime DATETIME,
    sales_channel VARCHAR(50)
);

CREATE TABLE expenses (
    eid VARCHAR(50),
    cid VARCHAR(50),
    description VARCHAR(100),
    amount FLOAT,
    datetime DATETIME
);

INSERT INTO clinics VALUES
('c1', 'City Clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'Health Plus', 'Hyderabad', 'Telangana', 'India'),
('c3', 'Care Hospital', 'Bangalore', 'Karnataka', 'India');

INSERT INTO customer VALUES
('u1', 'John Doe', '9876543210'),
('u2', 'Alice Smith', '9123456780'),
('u3', 'Bob Lee', '9988776655');

INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 5000, '2021-10-10 10:00:00', 'online'),
('o2', 'u2', 'c1', 7000, '2021-10-15 12:00:00', 'offline'),
('o3', 'u3', 'c2', 3000, '2021-11-05 14:00:00', 'online'),
('o4', 'u1', 'c3', 8000, '2021-11-10 16:00:00', 'offline');

INSERT INTO expenses VALUES
('e1', 'c1', 'Medicines', 2000, '2021-10-10 09:00:00'),
('e2', 'c1', 'Staff Salary', 3000, '2021-10-15 09:00:00'),
('e3', 'c2', 'Equipment', 1500, '2021-11-05 10:00:00'),
('e4', 'c3', 'Maintenance', 4000, '2021-11-10 11:00:00');

