SELECT camp_name, niche, budget FROM CAMPAIGN;
SELECT * FROM campaign;

-- INFLUENCER COLLAB MANAGEMENT SYSTEM

-- 1. CREATE TABLES

-- BRAND
CREATE TABLE BRAND (
BRAND_ID NUMBER PRIMARY KEY,
BRAND_NAME VARCHAR2(100) NOT NULL,
INDUSTRY VARCHAR2(50),
EMAIL VARCHAR2(100),
CITY VARCHAR2(50)
);

-- INFLUENCER
CREATE TABLE INFLUENCER (
INF_ID NUMBER PRIMARY KEY,
INF_NAME VARCHAR2(100) NOT NULL,
HANDLE VARCHAR2(100) NOT NULL,
NICHE VARCHAR2(50),
CITY VARCHAR2(50),
FOLLOWERS NUMBER CHECK (FOLLOWERS >= 0),
ENGAGEMENT_RATE NUMBER CHECK (ENGAGEMENT_RATE >= 0),
EMAIL VARCHAR2(100)
);

-- CAMPAIGN
CREATE TABLE CAMPAIGN (
CAMP_ID NUMBER PRIMARY KEY,
CAMP_NAME VARCHAR2(100) NOT NULL,
BRAND_ID NUMBER,
NICHE VARCHAR2(50),
BUDGET NUMBER DEFAULT 0 CHECK (BUDGET >= 0),
STATUS VARCHAR2(20) CHECK (STATUS IN ('Active','Completed','Pending')),
START_DATE DATE,
END_DATE DATE,
FOREIGN KEY (BRAND_ID) REFERENCES BRAND(BRAND_ID)
);

-- WORKS_ON (FIXED - NO ENGAGEMENT)
CREATE TABLE WORKS_ON (
WORK_ID NUMBER PRIMARY KEY,
INF_ID NUMBER,
CAMP_ID NUMBER,
ROLE VARCHAR2(50),
FOREIGN KEY (INF_ID) REFERENCES INFLUENCER(INF_ID),
FOREIGN KEY (CAMP_ID) REFERENCES CAMPAIGN(CAMP_ID)
);

-- PAYMENT
CREATE TABLE PAYMENT (
PAY_ID NUMBER PRIMARY KEY,
INF_ID NUMBER,
CAMP_ID NUMBER,
BRAND_ID NUMBER,
AMOUNT NUMBER DEFAULT 0 CHECK (AMOUNT >= 0),
PAY_DATE DATE,
STATUS VARCHAR2(20) CHECK (STATUS IN ('Pending','Paid')),
FOREIGN KEY (INF_ID) REFERENCES INFLUENCER(INF_ID),
FOREIGN KEY (CAMP_ID) REFERENCES CAMPAIGN(CAMP_ID),
FOREIGN KEY (BRAND_ID) REFERENCES BRAND(BRAND_ID)
);


-- 2. INSERT DATA


-- BRANDS
INSERT INTO BRAND VALUES (101,'Adidas','Fashion','[adidas@gmail.com](mailto:adidas@gmail.com)','Mumbai');
INSERT INTO BRAND VALUES (102,'Puma','Sports','[puma@gmail.com](mailto:puma@gmail.com)','Delhi');
INSERT INTO BRAND VALUES (103,'Nykaa','Beauty','[nykaa@gmail.com](mailto:nykaa@gmail.com)','Mumbai');
INSERT INTO BRAND VALUES (104,'NikeIndia','Sportswear','[nike@gmail.com](mailto:nike@gmail.com)','Bangalore');
INSERT INTO BRAND VALUES (105,'Classmate','Stationery','[classmate@gmail.com](mailto:classmate@gmail.com)','Delhi');

-- INFLUENCERS
INSERT INTO INFLUENCER VALUES (201,'Riya Sharma','@riya','Fashion','Mumbai',500000,7.5,'[riya@gmail.com](mailto:riya@gmail.com)');
INSERT INTO INFLUENCER VALUES (202,'Aman Verma','@aman','Fitness','Delhi',300000,6.2,'[aman@gmail.com](mailto:aman@gmail.com)');
INSERT INTO INFLUENCER VALUES (203,'Neha Jain','@neha','Food','Pune',200000,5.8,'[neha@gmail.com](mailto:neha@gmail.com)');
INSERT INTO INFLUENCER VALUES (204,'Kabir Mehta','@kabir','Travel','Goa',150000,6.5,'[kabir@gmail.com](mailto:kabir@gmail.com)');
INSERT INTO INFLUENCER VALUES (205,'Sneha Kapoor','@sneha','Lifestyle','Mumbai',250000,6.9,'[sneha@gmail.com](mailto:sneha@gmail.com)');

-- CAMPAIGNS
INSERT INTO CAMPAIGN VALUES (301,'Run India Run',101,'Fitness',120000,'Active',NULL,NULL);
INSERT INTO CAMPAIGN VALUES (302,'Glow Up Campaign',103,'Beauty',80000,'Active',NULL,NULL);
INSERT INTO CAMPAIGN VALUES (303,'Street Style',102,'Fashion',60000,'Completed',NULL,NULL);
INSERT INTO CAMPAIGN VALUES (304,'Travel Diaries',104,'Travel',90000,'Pending',NULL,NULL);
INSERT INTO CAMPAIGN VALUES (305,'Study Smart',105,'Lifestyle',50000,'Active',NULL,NULL);

-- WORKS_ON
INSERT INTO WORKS_ON VALUES (401,201,301,'Promoter');
INSERT INTO WORKS_ON VALUES (402,202,303,'Reviewer');
INSERT INTO WORKS_ON VALUES (403,203,302,'Creator');
INSERT INTO WORKS_ON VALUES (404,204,304,'Vlogger');
INSERT INTO WORKS_ON VALUES (405,205,305,'Ambassador');

-- PAYMENTS
INSERT INTO PAYMENT VALUES (501,201,301,101,25000,NULL,'Pending');
INSERT INTO PAYMENT VALUES (502,202,303,102,20000,NULL,'Paid');
INSERT INTO PAYMENT VALUES (503,203,302,103,15000,NULL,'Pending');
INSERT INTO PAYMENT VALUES (504,204,304,104,30000,NULL,'Paid');
INSERT INTO PAYMENT VALUES (505,205,305,105,18000,NULL,'Pending');


-- 3. BASIC QUERIES


SELECT * FROM BRAND;
SELECT * FROM INFLUENCER;
SELECT * FROM CAMPAIGN;
SELECT * FROM WORKS_ON;
SELECT * FROM PAYMENT;

-- 4. JOIN QUERIES 

-- Campaign + Brand
SELECT c.camp_name, b.brand_name, c.niche, c.budget, c.status
FROM campaign c
JOIN brand b ON c.brand_id = b.brand_id;

-- Payment full details
SELECT i.inf_name, c.camp_name, b.brand_name, p.amount, p.status
FROM payment p
JOIN influencer i ON p.inf_id = i.inf_id
JOIN campaign c ON p.camp_id = c.camp_id
JOIN brand b ON p.brand_id = b.brand_id;

-- Works_on mapping
SELECT i.inf_name, c.camp_name, w.role
FROM works_on w
JOIN influencer i ON w.inf_id = i.inf_id
JOIN campaign c ON w.camp_id = c.camp_id;

-- 5. AGGREGATE QUERIES

-- Total earnings per influencer
SELECT i.inf_name, SUM(p.amount) AS total_earnings
FROM payment p
JOIN influencer i ON p.inf_id = i.inf_id
GROUP BY i.inf_name;

-- Count campaigns per brand
SELECT b.brand_name, COUNT(c.camp_id) AS total_campaigns
FROM campaign c
JOIN brand b ON c.brand_id = b.brand_id
GROUP BY b.brand_name;

-- 6. SUBQUERIES

-- Influencer with highest followers
SELECT inf_name, followers
FROM influencer
WHERE followers = (SELECT MAX(followers) FROM influencer);

-- Campaigns with above average budget
SELECT camp_name, budget
FROM campaign
WHERE budget > (SELECT AVG(budget) FROM campaign);


-- 7. UPDATE EXAMPLE

UPDATE payment
SET status = 'Paid'
WHERE pay_id = 501;


-- 8. DELETE EXAMPLE

DELETE FROM works_on
WHERE work_id = 405;


