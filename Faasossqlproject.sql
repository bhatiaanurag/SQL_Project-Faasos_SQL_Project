# =========================
# CREATE DATABASE OF FAASOS
# =========================
CREATE DATABASE FAASOS_SQL_PROJECT;


# ======================
# USE OF FAASOS DATABASE
# ======================
USE FAASOS_SQL_PROJECT;


# ======================
# CREATE TABLE OF DRIVER
# ======================
CREATE TABLE DRIVER(
DRIVER_ID INT,
REG_DATE DATE);


# =============================
# INSERT VALUES IN DRIVER TABLE
# =============================
INSERT INTO DRIVER
VALUE
(1, '2021-01-01'),
(2, '2021-01-03'),
(3, '2021-01-08'),
(4, '2021-01-15');

SELECT * FROM DRIVER;


# ===========================
# CREATE TABLE OF INGREDIENTS
# ===========================
CREATE TABLE INGREDIENTS(
INGREDIENTS_ID INT,
INGREDIENTS_NAME VARCHAR(60));


# ==================================
# INSERT VALUES IN INGREDIENTS TABLE
# ==================================
INSERT INTO INGREDIENTS
VALUE
(1,'BBQ Chicken'),
(2,'Chilli Sauce'),
(3,'Chicken'),
(4,'Cheese'),
(5,'Kebab'),
(6,'Mushrooms'),
(7,'Onions'),
(8,'Egg'),
(9,'Peppers'),
(10,'schezwan sauce'),
(11,'Tomatoes'),
(12,'Tomato Sauce');

SELECT * FROM INGREDIENTS;


# =====================
# CREATE TABLE OF ROLLS
# =====================
CREATE TABLE ROLLS(
ROLL_ID INT,
ROLL_NAME VARCHAR(30));


# ===========================
# INSERT VALUE IN ROLLS TABLE
# ===========================
INSERT INTO ROLLS
VALUE
(1, 'Non Veg Roll'),
(2, 'Veg Roll');

SELECT * FROM ROLLS;


# =============================
# CREATE TABLE OF ROLLS_RECIPES
# =============================
CREATE TABLE ROLLS_RECIPES(
ROLL_ID INT,
IINGREDIENTS VARCHAR(24));


# =============================
# INSERT VALUE IN ROLLS_RECIPES
# =============================
INSERT INTO ROLLS_RECIPES
VALUE
(1,'1,2,3,4,5,6,8,10'),
(2,'4,6,7,9,11,12');

SELECT * FROM ROLLS_RECIPES;


# ============================
# CREATE TABLE OF DRIVER_ORDER
# ============================
CREATE TABLE DRIVER_ORDER(
ORDER_ID INT,
DRIVER_ID INT,
PICKUP_TIME DATETIME,
DISTANCE VARCHAR(7),
DURATION VARCHAR(10),
CANCELLATION VARCHAR(23));


# ==============================
# INSERT INTO DRIVER_ORDER TABLE
# ==============================
INSERT INTO DRIVER_ORDER
VALUE
(1,1,'2021-01-01 18:15:34','20km','32 minutes',''),
(2,1,'2021-01-01 19:10:54','20km','27 minutes',''),
(3,1,'2021-01-03 00:12:37','13.4km','20 mins','NaN'),
(4,2,'2021-01-04 13:53:03','23.4','40','NaN'),
(5,3,'2021-01-08 21:10:57','10','15','NaN'),
(6,3,NULL,NULL,NULL,'Cancellation'),
(7,2,'2020-01-08 21:30:45','25km','25mins',NULL),
(8,2,'2020-01-10 00:15:02','23.4 km','15 minute',NULL),
(9,2,NULL,NULL,NULL,'Customer Cancellation'),
(10,1,'2020-01-11 18:50:20','10km','10minutes',NULL);

SELECT * FROM DRIVER_ORDER;


# ===============================
# CREATE TABLE OF CUSTOMER_ORDERS
# ===============================
CREATE TABLE CUSTOMER_ORDERS(
ORDER_ID INT,
CUSTOMER_ID INT,
ROLL_ID INT,
NOT_INCLUDE_ITEMS VARCHAR(4),
EXTRA_ITEMS_INCLUDED VARCHAR(4),
ORDER_DATE DATETIME);


# ================================
# INSERT VALUES IN CUSTOMER_ORDERS
# ================================
INSERT INTO CUSTOMER_ORDERS
VALUE
(1,101,1,'','','2021-01-01  18:05:02'),
(2,101,1,'','','2021-01-01 19:00:52'),
(3,102,1,'','','2021-01-02 23:51:23'),
(3,102,2,'','NaN','2021-01-02 23:51:23'),
(4,103,1,'4','','2021-01-04 13:23:46'),
(4,103,1,'4','','2021-01-04 13:23:46'),
(4,103,2,'4','','2021-01-04 13:23:46'),
(5,104,1,NULL,'1','2021-01-08 21:00:29'),
(6,101,2,NULL,NULL,'2021-01-08 21:03:13'),
(7,105,2,NULL,'1','2021-01-08 21:20:29'),
(8,102,1,NULL,NULL,'2021-01-09 23:54:33'),
(9,103,1,'4','1,5','2021-01-10 11:22:59'),
(10,104,1,NULL,NULL,'2021-01-11 18:34:49'),
(10,104,1,'2,6','1,4','2021-01-11 18:34:49');

SELECT * FROM CUSTOMER_ORDERS;
SELECT * FROM DRIVER_ORDER;
SELECT * FROM INGREDIENTS;
SELECT * FROM DRIVER;
SELECT * FROM ROLLS;
SELECT * FROM ROLLS_RECIPES;


# =========================================== #
# --------- FAASOS PROJECT PART - 1 --------- #
# =========================================== #

# ===============================
# 1. HOW MANY ROLLS WERE ORDERED?
# ===============================
SELECT
	COUNT(ROLL_ID) AS 'NO OF ROLLS'
FROM CUSTOMER_ORDERS;


# =============================================
# 2. HOW MANY UNIQUE CUSTOMER ORDERS WERE MADE?
# =============================================
SELECT
	COUNT(DISTINCT CUSTOMER_ID) AS 'NO OF CUSOMER_ORDERS'
FROM CUSTOMER_ORDERS;


# ===========================================================
# 3. HOW MANY SUCCESFUL ORDERS WERE DELIVERED BY EACH DRIVER?
# ===========================================================
SELECT
	DRIVER_ID,
    COUNT(DISTINCT ORDER_ID)
FROM DRIVER_ORDER
WHERE
	CANCELLATION
	NOT IN
	('CANCELLATION','CUSTOMER CANCELLATION')
GROUP BY
	DRIVER_ID;
    

# ==============================================================
# 4. HOW MANY VEG & NON VEG ROLLS WERE ORDERED BY EACH CUSTOMER?
# ==============================================================
SELECT
	CUSTOMER_ORDERS.CUSTOMER_ID,
    ROLLS.ROLL_ID,
    COUNT(ROLLS.ROLL_ID) AS Ordered_Rolls
FROM ROLLS
JOIN CUSTOMER_ORDERS
ON CUSTOMER_ORDERS.ROLL_ID = ROLLS.ROLL_ID
WHERE CUSTOMER_ID = 102
GROUP BY
	CUSTOMER_ORDERS.CUSTOMER_ID,
    ROLLS.ROLL_ID
ORDER BY
	ORDERED_ROLLS;
    

# ===============================================
# 5. HOW MANY OF EACH TYPE OF ROLL WAS DELIVERED?
# ===============================================
SELECT *,
	CASE
		WHEN CANCELLATION IN ('CANCELLATION','CUSTOMER CANCELLATION') THEN 'C'
        ELSE 'NC'
        END AS ORDER_CANCEL_DETAILS
FROM DRIVER_ORDER;

# AS YOU CAN SEE IN THE BELOW TABLE ORDERS WERE CANCELLED & REST OF WERE NOT CANCELLED, WE WENT TO SEE THOSE ORDER WHICH WERE NOT CANCELLED

SELECT *
FROM (SELECT *,
		CASE
			WHEN CANCELLATION IN ('CANCELLATION','CUSTOEMR CANCELLATION') THEN 'C'
            ELSE 'NC'
            END AS ORDER_CANCEL_DETAILS
		FROM DRIVER_ORDER) A
WHERE
	ORDER_CANCEL_DETAILS = 'NC';

# WE ONLY GET THOSE DATA FOR THE PRDERS WHICH ARE NOT CANCELLED, THEY WERE SUCCESSFULLY DELIVERED

SELECT
	ROLL_ID,
    COUNT(ROLL_ID)
FROM CUSTOMER_ORDERS
WHERE
	ORDER_ID IN
    (SELECT
		ORDER_ID
	FROM (SELECT *,
			CASE
				WHEN CANCELLATION IN ('CANCELLATION','CUSTOMER CANCELLATION') THEN 'C'
                ELSE 'NC'
                END AS ORDER_CANCEL_DETAILS
			FROM DRIVER_ORDER) A
	WHERE
		ORDER_CANCEL_DETAILS='NC')
GROUP BY
	ROLL_ID;
    
# USING THIS QUERY WE GET TO KNOW ALL THE TYPES OF ROLLS BASED ON THEIR ID DELIVERED AS WE CAN SEE BELOW TABLE ROLL_ID 1 WAS DELIVERED 9 TIMES & ROLL_ID 2 HAS DELIVERED 3 TIMES


# ====================================================================
# 6. WHAT WAS THE MAXIMUM NUMBER OF ROLLS DELIVERED IN A SINGLE ORDER?
# ====================================================================
SELECT *
FROM CUSTOMER_ORDERS
WHERE
	ORDER_ID IN
    (SELECT
		ORDER_ID
	FROM (SELECT *,
			CASE
				WHEN CANCELLATION IN ('CANCELLATION','CUSTOMER CANCELLATION') THEN 'C'
                ELSE 'NC'
                END AS ORDER_CANCEL_DETAILS
			FROM DRIVER_ORDER) A
	WHERE
		ORDER_CANCEL_DETAILS='NC');

SELECT
	ORDER_ID,
    COUNT(ROLL_ID)
FROM (SELECT *
	  FROM CUSTOMER_ORDERS
			WHERE ORDER_ID IN
					(SELECT ORDER_ID
                     FROM (SELECT *,
							CASE
								WHEN CANCELLATION IN ('CANCELLATION','CUSTOMER CANCELLATION') THEN 'C'
                                ELSE 'NC'
                                END AS ORDER_CANCEL_DETAILS
                                FROM DRIVER_ORDER) A
							WHERE
								ORDER_CANCEL_DETAILS = 'NC'))B
GROUP BY
	ORDER_ID;
