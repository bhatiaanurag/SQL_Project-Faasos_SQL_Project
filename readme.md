# Faasos SQL Project

## 1. Project Overview

The Faasos SQL Project is a database design and analytical project developed using SQL, based on a food delivery business model. The dataset represents a real-world scenario involving customer orders, delivery partners, menu items, and order execution.

This project demonstrates how SQL can be used to structure, manage, and analyze operational data in a food delivery system, enabling insights into customer behavior, delivery efficiency, and product demand.

---

## 2. Business Objective

The key objectives of this project are:

* To analyze customer ordering patterns and preferences
* To evaluate delivery partner performance and efficiency
* To track order success, cancellations, and delays
* To understand product-level demand and customization trends
* To enable data-driven decision-making for operational improvements

---

## 3. Database Schema

The project is structured around multiple interrelated tables representing different components of the business.

### 3.1 Customers

Stores customer-related information.

| Column Name | Description                         |
| ----------- | ----------------------------------- |
| customer_id | Unique identifier for each customer |
| reg_date    | Date of customer registration       |

---

### 3.2 Drivers

Contains details of delivery partners.

| Column Name | Description                       |
| ----------- | --------------------------------- |
| driver_id   | Unique identifier for each driver |
| reg_date    | Date of driver registration       |

---

### 3.3 Rolls (Menu Items)

Represents the food items offered.

| Column Name | Description                     |
| ----------- | ------------------------------- |
| roll_id     | Unique identifier for each roll |
| roll_name   | Name of the roll                |

---

### 3.4 Ingredients

Stores ingredient details used in rolls.

| Column Name     | Description                           |
| --------------- | ------------------------------------- |
| ingredient_id   | Unique identifier for each ingredient |
| ingredient_name | Name of the ingredient                |

---

### 3.5 Roll Recipes

Defines the composition of each roll.

| Column Name | Description                 |
| ----------- | --------------------------- |
| roll_id     | Identifier for the roll     |
| ingredients | List of ingredient IDs used |

---

### 3.6 Driver Orders

Captures delivery execution details.

| Column Name  | Description                  |
| ------------ | ---------------------------- |
| order_id     | Unique order identifier      |
| driver_id    | Assigned delivery partner    |
| pickup_time  | Time of order pickup         |
| distance     | Delivery distance            |
| duration     | Delivery time                |
| cancellation | Cancellation status (if any) |

---

### 3.7 Customer Orders

Represents orders placed by customers.

| Column Name          | Description                |
| -------------------- | -------------------------- |
| order_id             | Unique order identifier    |
| customer_id          | Identifier of the customer |
| roll_id              | Ordered roll               |
| not_include_items    | Ingredients excluded       |
| extra_items_included | Additional ingredients     |
| order_date           | Date and time of order     |

---

## 4. Relationships Between Tables

* Customer Orders are linked to Customers via `customer_id`
* Customer Orders are linked to Rolls via `roll_id`
* Driver Orders are linked to Customer Orders via `order_id`
* Driver Orders are linked to Drivers via `driver_id`
* Roll Recipes are linked to Rolls via `roll_id`
* Ingredients are referenced within Roll Recipes

This relational structure enables comprehensive analysis using JOIN operations.

---

## 5. Key Features

* Well-structured relational database design
* Use of multiple tables to simulate real-world operations
* Handling of order customization (extras and exclusions)
* Inclusion of delivery metrics such as time and distance
* Ability to analyze both operational and customer-level data

---

## 6. How to Use

1. Clone the repository:

   ```bash
   git clone https://github.com/your-username/faasos-sql-project.git
   ```

2. Open your SQL environment (MySQL, PostgreSQL, etc.)

3. Execute the SQL script:

   ```sql
   SOURCE Faasossqlproject.sql;
   ```

4. Ensure all tables and data are created successfully.

5. Start performing queries for analysis.

---

## 7. Analytical Use Cases

This dataset enables a wide range of business analyses, including:

* Total number of orders placed by each customer
* Most popular rolls and menu items
* Order customization trends (extras and exclusions)
* Successful vs cancelled deliveries
* Average delivery time and distance
* Driver performance evaluation
* Peak order times and customer activity patterns

---

## 8. Skills Demonstrated

* SQL Database Design and Implementation
* Data Cleaning and Transformation
* Complex Query Writing
* Joins and Relational Data Handling
* Business Data Analysis
* Problem Solving using SQL

---

## 9. Project Structure

```id="qk92ms"
Faasos-SQL-Project/
│
├── Faasossqlproject.sql
└── README.md
```

---

## 10. Guidance

This project was developed under the guidance of:

Yash Jain
Future Vision Computer

---

## 11. Acknowledgements

This project is inspired by real-world food delivery systems and is designed for learning and practicing SQL concepts in a practical environment.

---

## 12. Contact

For feedback, suggestions, or collaboration opportunities, feel free to connect.

---

## 13. Support

If you find this project useful, consider giving it a star on GitHub to support the work.
