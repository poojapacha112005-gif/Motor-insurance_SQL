create database motorr_insurance;
use motorr_insurance;
-- 1. User Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(30) NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP
);
-- 2. Region Table
CREATE TABLE region (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    region_name VARCHAR(50) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

-- 3. Broker Table
CREATE TABLE broker (
    broker_id INT AUTO_INCREMENT PRIMARY KEY,
    broker_name VARCHAR(100) NOT NULL,
    region_id INT NOT NULL,
    prepaid_balance DECIMAL(12,2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    FOREIGN KEY(region_id) REFERENCES region(region_id)
);
-- 4. Customer Table
CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender VARCHAR(10)
        CHECK(gender IN ('Male','Female')),
    dob DATE NOT NULL,
    phone BIGINT UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    created_date DATE DEFAULT (CURRENT_DATE)
);
-- v5. Address Table
CREATE TABLE address (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    door_no VARCHAR(20),
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode INT,
    FOREIGN KEY(customer_id)
    REFERENCES customer(customer_id)
);
-- 6. Vehicle Type Table
CREATE TABLE vehicle_type (
    vehicle_type_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_type_name VARCHAR(50) UNIQUE NOT NULL
);

-- 7. Vehicle Table
CREATE TABLE vehicle (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    vehicle_type_id INT NOT NULL,
    vehicle_number VARCHAR(20) UNIQUE NOT NULL,
    company_name VARCHAR(50) NOT NULL,
    model_name VARCHAR(50),
    manufacture_year INT CHECK(manufacture_year >= 2000),
    engine_number VARCHAR(50) UNIQUE,
    chassis_number VARCHAR(50) UNIQUE,
    FOREIGN KEY(customer_id)
        REFERENCES customer(customer_id),
    FOREIGN KEY(vehicle_type_id)
        REFERENCES vehicle_type(vehicle_type_id)
);

-- 8. Quote Table
CREATE TABLE quote_details (
    quote_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    quote_date DATE DEFAULT (CURRENT_DATE),
    quote_status VARCHAR(20)
        DEFAULT 'PENDING',
    FOREIGN KEY(customer_id)
        REFERENCES customer(customer_id),
    FOREIGN KEY(vehicle_id)
        REFERENCES vehicle(vehicle_id)
);

-- 9. Policy Type Table
CREATE TABLE policy_type (
    policy_type_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_name VARCHAR(50) UNIQUE NOT NULL,
    coverage_amount DECIMAL(12,2)
        CHECK(coverage_amount > 0)
);
-- 10 .policy table
CREATE TABLE policy (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_number VARCHAR(30) UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    broker_id INT,
    policy_type_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    policy_status VARCHAR(20)
        DEFAULT 'ACTIVE',
    FOREIGN KEY(customer_id)
        REFERENCES customer(customer_id),
    FOREIGN KEY(vehicle_id)
        REFERENCES vehicle(vehicle_id),
    FOREIGN KEY(broker_id)
        REFERENCES broker(broker_id),
    FOREIGN KEY(policy_type_id)
        REFERENCES policy_type(policy_type_id)
);
-- 11.premium table

 CREATE TABLE premium (
    premium_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    base_amount DECIMAL(12,2)
        CHECK(base_amount > 0),
    tax_amount DECIMAL(12,2)
        DEFAULT 0,
    total_amount DECIMAL(12,2)
        CHECK(total_amount > 0),
    due_date DATE,
    FOREIGN KEY(policy_id)
        REFERENCES policy(policy_id)
);
-- 12. payment table
CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    payment_date DATE,
    payment_mode VARCHAR(30),
    currency VARCHAR(10)
        DEFAULT 'INR',
    amount DECIMAL(12,2)
        CHECK(amount > 0),
    payment_status VARCHAR(20)
        DEFAULT 'SUCCESS',
    FOREIGN KEY(policy_id)
        REFERENCES policy(policy_id)
);
-- 13. claim_details
CREATE TABLE claim_details (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_date DATE,
    claim_amount DECIMAL(12,2)
        CHECK(claim_amount > 0),
    claim_status VARCHAR(20)
        DEFAULT 'PENDING',
    remarks VARCHAR(200),
    FOREIGN KEY(policy_id)
        REFERENCES policy(policy_id)
);

-- 14. Renewal Table
CREATE TABLE renewal (
    renewal_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    renewal_date DATE,
    renewal_amount DECIMAL(12,2)
        CHECK(renewal_amount > 0),
    status VARCHAR(20)
        DEFAULT 'PENDING',
    FOREIGN KEY(policy_id)
        REFERENCES policy(policy_id)
);

-- 15. eport Table
CREATE TABLE report_details (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    report_name VARCHAR(100),
    generated_date DATETIME
        DEFAULT CURRENT_TIMESTAMP,
    report_type VARCHAR(50),
    FOREIGN KEY(user_id)
        REFERENCES users(user_id)
);

-- USERS TABLE
INSERT INTO users(username,password,role,status) VALUES
('admin1','admin123','ADMIN','ACTIVE'),
('manager1','manager123','MANAGER','ACTIVE'),
('brokeruser1','broker123','BROKER','ACTIVE'),
('staff1','staff123','STAFF','ACTIVE'),
('staff2','staff123','STAFF','ACTIVE'),
('claims1','claim123','CLAIM_OFFICER','ACTIVE'),
('renewal1','renew123','RENEWAL_OFFICER','ACTIVE'),
('finance1','finance123','FINANCE','ACTIVE'),
('support1','support123','SUPPORT','ACTIVE'),
('viewer1','viewer123','VIEWER','ACTIVE');

-- 2.REGION TABLE
INSERT INTO region(region_name,status) VALUES
('Chennai','ACTIVE'),
('Coimbatore','ACTIVE'),
('Madurai','ACTIVE'),
('Salem','ACTIVE'),
('Trichy','ACTIVE'),
('Tirunelveli','ACTIVE'),
('Erode','ACTIVE'),
('Vellore','ACTIVE'),
('Thanjavur','ACTIVE'),
('Kanchipuram','ACTIVE');

-- 3. BROKER TABLE
INSERT INTO broker(broker_name,region_id,prepaid_balance,status) VALUES
('ABC Insurance',1,50000,'ACTIVE'),
('Star Brokers',2,30000,'ACTIVE'),
('Secure Policy',3,45000,'ACTIVE'),
('SafeLife Brokers',4,25000,'ACTIVE'),
('Prime Insurance',5,35000,'ACTIVE'),
('Trust Brokers',6,40000,'ACTIVE'),
('Elite Insurance',7,28000,'ACTIVE'),
('Royal Brokers',8,50000,'ACTIVE'),
('Max Insurance',9,42000,'ACTIVE'),
('City Brokers',10,32000,'ACTIVE');

-- 4.CUSTOMER TABLE
INSERT INTO customer(first_name,last_name,gender,dob,phone,email) VALUES
('Pooja','R','Female','2002-05-10',9876543210,'pooja@gmail.com'),
('Arun','K','Male','1998-02-14',9876543211,'arun@gmail.com'),
('Karthik','S','Male','1997-08-25',9876543212,'karthik@gmail.com'),
('Divya','M','Female','2001-12-18',9876543213,'divya@gmail.com'),
('Priya','R','Female','1999-06-15',9876543214,'priya@gmail.com'),
('Vijay','P','Male','1995-03-20',9876543215,'vijay@gmail.com'),
('Suresh','K','Male','1994-07-11',9876543216,'suresh@gmail.com'),
('Meena','L','Female','2000-09-09',9876543217,'meena@gmail.com'),
('Rahul','T','Male','1998-11-01',9876543218,'rahul@gmail.com'),
('Keerthi','N','Female','2003-01-30',9876543219,'keerthi@gmail.com');

-- ADDRESS TABLE
INSERT INTO address(customer_id,door_no,street,city,state,pincode) VALUES
(1,'12A','Anna Nagar','Chennai','Tamil Nadu',600040),
(2,'45','Gandhi Street','Coimbatore','Tamil Nadu',641001),
(3,'18','Nehru Road','Madurai','Tamil Nadu',625001),
(4,'20','Market Street','Salem','Tamil Nadu',636001),
(5,'9','Temple Road','Trichy','Tamil Nadu',620001),
(6,'56','Lake View','Erode','Tamil Nadu',638001),
(7,'78','Main Road','Vellore','Tamil Nadu',632001),
(8,'11','North Street','Thanjavur','Tamil Nadu',613001),
(9,'15','South Road','Chennai','Tamil Nadu',600020),
(10,'101','MG Road','Kanchipuram','Tamil Nadu',631501);
-- 6.vehicle_type

INSERT INTO vehicle_type(vehicle_type_name) VALUES
('Bike'),
('Car'),
('SUV'),
('Truck'),
('Bus'),
('Van'),
('Auto'),
('Electric Bike'),
('Electric Car'),
('Mini Truck');
 -- 7. VEHICLE TABLE
INSERT INTO vehicle(customer_id,vehicle_type_id,vehicle_number,
company_name,model_name,manufacture_year,engine_number,chassis_number)
VALUES
(1,2,'TN01AB1234','Hyundai','i20',2022,'ENG001','CH001'),
(2,1,'TN02CD2345','Honda','Shine',2021,'ENG002','CH002'),
(3,3,'TN03EF3456','Mahindra','XUV700',2023,'ENG003','CH003'),
(4,2,'TN04GH4567','Maruti','Swift',2020,'ENG004','CH004'),
(5,2,'TN05IJ5678','Tata','Punch',2022,'ENG005','CH005'),
(6,1,'TN06KL6789','TVS','Apache',2021,'ENG006','CH006'),
(7,6,'TN07MN7890','Maruti','Eeco',2020,'ENG007','CH007'),
(8,5,'TN08OP8901','Ashok Leyland','Bus',2021,'ENG008','CH008'),
(9,9,'TN09QR9012','Tata','Nexon EV',2023,'ENG009','CH009'),
(10,4,'TN10ST0123','Tata','Truck',2022,'ENG010','CH010');

-- 
-- 8. QUOTE TABLE
INSERT INTO quote_details(customer_id,vehicle_id,quote_status) VALUES
(1,1,'APPROVED'),
(2,2,'PENDING'),
(3,3,'APPROVED'),
(4,4,'REJECTED'),
(5,5,'PENDING'),
(6,6,'APPROVED'),
(7,7,'APPROVED'),
(8,8,'PENDING'),
(9,9,'APPROVED'),
(10,10,'PENDING');
 
 
 --  POLICY TYPE TABLE
INSERT INTO policy_type(policy_name,coverage_amount) VALUES
('Third Party',100000),
('Comprehensive',300000),
('Premium',500000),
('Gold',700000),
('Silver',200000),
('Platinum',1000000),
('Basic Bike',50000),
('Basic Car',150000),
('Commercial',800000),
('Corporate',1200000);

-- 10.policy table
INSERT INTO policy(policy_number,customer_id,vehicle_id,broker_id,
policy_type_id,start_date,end_date,policy_status)
VALUES
('POL1001',1,1,1,2,'2026-01-01','2027-01-01','ACTIVE'),
('POL1002',2,2,2,1,'2026-01-10','2027-01-10','ACTIVE'),
('POL1003',3,3,3,3,'2026-02-01','2027-02-01','ACTIVE'),
('POL1004',4,4,4,4,'2026-02-15','2027-02-15','ACTIVE'),
('POL1005',5,5,5,5,'2026-03-01','2027-03-01','ACTIVE'),
('POL1006',6,6,6,7,'2026-03-10','2027-03-10','ACTIVE'),
('POL1007',7,7,7,8,'2026-04-01','2027-04-01','ACTIVE'),
('POL1008',8,8,8,9,'2026-04-20','2027-04-20','ACTIVE'),
('POL1009',9,9,9,6,'2026-05-01','2027-05-01','ACTIVE'),
('POL1010',10,10,10,10,'2026-05-15','2027-05-15','ACTIVE');
-- -- 11. PREMIUM TABLE
INSERT INTO premium(policy_id,base_amount,tax_amount,total_amount,due_date)
VALUES
(1,10000,1800,11800,'2026-01-05'),
(2,8000,1440,9440,'2026-01-15'),
(3,15000,2700,17700,'2026-02-05'),
(4,12000,2160,14160,'2026-02-20'),
(5,9000,1620,10620,'2026-03-05'),
(6,6000,1080,7080,'2026-03-15'),
(7,7000,1260,8260,'2026-04-05'),
(8,20000,3600,23600,'2026-04-25'),
(9,18000,3240,21240,'2026-05-05'),
(10,25000,4500,29500,'2026-05-20');


-- 12. PAYMENT TABLE
INSERT INTO payment(policy_id,payment_date,payment_mode,amount,payment_status)
VALUES
(1,'2026-01-03','UPI',11800,'SUCCESS'),
(2,'2026-01-12','CARD',9440,'SUCCESS'),
(3,'2026-02-03','NET BANKING',17700,'SUCCESS'),
(4,'2026-02-18','UPI',14160,'SUCCESS'),
(5,'2026-03-03','CARD',10620,'SUCCESS'),
(6,'2026-03-12','UPI',7080,'SUCCESS'),
(7,'2026-04-03','CASH',8260,'SUCCESS'),
(8,'2026-04-23','CARD',23600,'SUCCESS'),
(9,'2026-05-03','UPI',21240,'SUCCESS'),
(10,'2026-05-18','NET BANKING',29500,'SUCCESS');

-- 13.-- 13. CLAIM TABLE
INSERT INTO claim_details(policy_id,claim_date,claim_amount,claim_status,remarks)
VALUES
(1,'2026-06-01',50000,'APPROVED','Accident Claim'),
(2,'2026-06-02',10000,'PENDING','Minor Damage'),
(3,'2026-06-03',70000,'APPROVED','Engine Damage'),
(4,'2026-06-04',12000,'REJECTED','Document Missing'),
(5,'2026-06-05',25000,'PENDING','Glass Damage'),
(6,'2026-06-06',15000,'APPROVED','Bike Accident'),
(7,'2026-06-07',30000,'APPROVED','Flood Damage'),
(8,'2026-06-08',90000,'PENDING','Bus Accident'),
(9,'2026-06-09',45000,'APPROVED','Battery Damage'),
(10,'2026-06-10',80000,'PENDING','Truck Accident');

-- 14.RENEWAL TABLE
INSERT INTO renewal(policy_id,renewal_date,renewal_amount,status)
VALUES
(1,'2027-01-01',12000,'PENDING'),
(2,'2027-01-10',9500,'PENDING'),
(3,'2027-02-01',18000,'PENDING'),
(4,'2027-02-15',14500,'PENDING'),
(5,'2027-03-01',11000,'PENDING'),
(6,'2027-03-10',7500,'PENDING'),
(7,'2027-04-01',8500,'PENDING'),
(8,'2027-04-20',24000,'PENDING'),
(9,'2027-05-01',21500,'PENDING'),
(10,'2027-05-15',30000,'PENDING');

-- 15. 
-- 15. REPORT TABLE
INSERT INTO report_details(user_id,report_name,report_type)
VALUES
(1,'Customer Report','PDF'),
(2,'Policy Report','PDF'),
(3,'Premium Report','EXCEL'),
(4,'Claim Report','PDF'),
(5,'Payment Report','EXCEL'),
(6,'Broker Report','PDF'),
(7,'Renewal Report','EXCEL'),
(8,'Vehicle Report','PDF'),
(9,'Region Report','PDF'),
(10,'Annual Report','EXCEL');

-- using the select query in dml

select * from users;
select * from region ;
select * from broker;
select * from customer;
select * from address;
select * from vehicle_type;
select * from vehicle;
select * from quote_details;
select * from policy_type;
select * from premium;
select * from payment;
select * from claim_details;
select * from renewal;
select * from report_details;

SELECT
    c.customer_id,
    c.first_name,
    a.city,
    v.vehicle_number,
    p.policy_number,
    pr.total_amount,
    COUNT(p.policy_id) AS total_policies,
    AVG(pr.total_amount) AS avg_premium,
    MAX(pr.total_amount) AS highest_premium,
    MIN(pr.total_amount) AS lowest_premium,
    SUM(pr.total_amount) AS total_premium,
    CASE
        WHEN pr.total_amount >= 20000 THEN 'HIGH PREMIUM'
        WHEN pr.total_amount >= 10000 THEN 'MEDIUM PREMIUM'
        ELSE 'LOW PREMIUM'
    END AS premium_category
FROM customer c
INNER JOIN address a
       ON c.customer_id = a.customer_id
INNER JOIN vehicle v
       ON c.customer_id = v.customer_id
INNER JOIN policy p
       ON c.customer_id = p.customer_id
INNER JOIN premium pr
       ON p.policy_id = pr.policy_id
WHERE c.gender = 'Female'
  AND pr.total_amount > 10000
GROUP BY
    c.customer_id,
    c.first_name,
    a.city,
    v.vehicle_number,
    p.policy_number,
    pr.total_amount
HAVING AVG(pr.total_amount) > 10000
ORDER BY pr.total_amount DESC
LIMIT 5;

-- using in function --

DELIMITER //

CREATE FUNCTION get_gst(amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN amount * 0.18;
END //

DELIMITER ;

-- using in procrdure 

Y
DELIMITER //

CREATE PROCEDURE get_customer_policy()
BEGIN
    SELECT c.first_name,
           p.policy_number,
           pr.total_amount
    FROM customer c
    JOIN policy p
    ON c.customer_id = p.customer_id
    JOIN premium pr
    ON p.policy_id = pr.policy_id;
END //

DELIMITER ;

-- using triggers --

DELIMITER //

CREATE TRIGGER before_payment_insert
BEFORE INSERT ON payment
FOR EACH ROW
BEGIN
    SET NEW.payment_date = CURDATE();
END //

DELIMITER ;

SELECT
    c.customer_id,
    c.first_name,
    a.city,
    v.vehicle_number,
    p.policy_number,
    pr.total_amount,
    get_gst(pr.total_amount) AS gst_amount,
    COUNT(*) AS total_policies,
    AVG(pr.total_amount) AS avg_premium,
    MAX(pr.total_amount) AS highest_premium,
    MIN(pr.total_amount) AS lowest_premium,
    SUM(pr.total_amount) AS total_premium,
    CASE
        WHEN pr.total_amount >= 20000 THEN 'HIGH PREMIUM'
        WHEN pr.total_amount >= 10000 THEN 'MEDIUM PREMIUM'
        ELSE 'LOW PREMIUM'
    END AS premium_category
FROM customer c
JOIN address a
ON c.customer_id = a.customer_id
JOIN vehicle v
ON c.customer_id = v.customer_id
JOIN policy p
ON c.customer_id = p.customer_id
JOIN premium pr
ON p.policy_id = pr.policy_id
WHERE pr.total_amount >
(
    SELECT AVG(total_amount)
    FROM premium
)
GROUP BY
    c.customer_id,
    c.first_name,
    a.city,
    v.vehicle_number,
    p.policy_number,
    pr.total_amount
HAVING SUM(pr.total_amount) > 10000
ORDER BY pr.total_amount DESC
LIMIT 5;

-- using index --

CREATE INDEX idx_policy_number
ON policy(policy_number);

SELECT policy_id,
       policy_number,
       customer_id,
       policy_status
FROM policy
WHERE policy_number = 'POL1005';

-- using indexing(join + index)
CREATE INDEX idx_customer_id
ON policy(customer_id);
SELECT c.first_name,
       p.policy_number,
       p.policy_status
FROM customer c
JOIN policy p
ON c.customer_id = p.customer_id
WHERE p.customer_id = 5;

-- using view--
CREATE VIEW customer_policy_view AS
SELECT c.customer_id,
       c.first_name,
       p.policy_number,
       p.policy_status
FROM customer c
JOIN policy p
ON c.customer_id = p.customer_id;

-- start transaction using with rollback --
START TRANSACTION;

UPDATE premium
SET total_amount = total_amount + 5000
WHERE policy_id = 2;

INSERT INTO payment
(policy_id, payment_date, payment_mode, amount, payment_status)
VALUES
(2, CURDATE(), 14440, 'UPI', 'SUCCESS');

ROLLBACK;

-- using in commit--

START TRANSACTION;

UPDATE premium
SET total_amount = total_amount + 1000
WHERE policy_id = 1;

INSERT INTO payment
(policy_id, payment_date, payment_mode, amount, payment_status)
VALUES
(1, CURDATE(), 'UPI', 12800, 'SUCCESS');

COMMIT;



































