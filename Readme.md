# Hyderabad Restaurant Intelligence & Customer Review Analytics Using MySQL

## 📌 Project Overview

This project focuses on analyzing Hyderabad's restaurant ecosystem using SQL and real-world restaurant datasets. The analysis combines restaurant metadata, customer reviews, delivery information, menu-item details, and location-based information to generate meaningful business insights.

The goal of this project is to transform raw restaurant data into actionable business intelligence that helps understand customer preferences, restaurant performance, cuisine trends, and food market behavior.

---

## 🎯 Objectives

- Analyze Hyderabad restaurant performance using SQL.
- Identify top-rated restaurants.
- Discover popular cuisines and dishes.
- Analyze customer engagement and review patterns.
- Compare dining and delivery performance.
- Identify value-for-money restaurants.
- Perform location-wise restaurant analysis.
- Generate business intelligence insights using advanced SQL techniques.

---

## 🛠️ Technologies Used

- MySQL
- SQL
- MySQL Workbench
- Git
- GitHub
- Microsoft PowerPoint

---

## 🗄️ Database Name

```sql
hyd_rest_analytics
```

---

## 📂 Tables Used

### 1. restaurant

Stores restaurant metadata.

Columns:
- restaurant_id
- name
- links
- cost
- restaurant_collections
- cuisines
- timings

### 2. reviews

Stores customer reviews.

Columns:
- review_id
- restaurant_name
- reviewer
- review_text
- rating
- metadata
- review_time
- picture

### 3. swiggy_restaurants

Stores Swiggy restaurant information.

Columns:
- swiggy_id
- restaurant_name
- cuisine_type
- delivery_details

### 4. zomato_restaurants

Stores Zomato restaurant details.

Columns:
- restaurant_id
- restaurant_name
- dining_rating
- delivery_rating
- dining_votes
- delivery_votes
- cuisine
- place_name
- city

### 5. menu_items

Stores restaurant menu information.

Columns:
- item_id
- restaurant_name
- item_name
- best_seller
- votes
- price

### 6. locations

Stores locality information.

Columns:
- location_id
- place_name
- city

---

## 🔗 Entity Relationships

- Restaurant → Reviews (1 : Many)
- Restaurant → Swiggy Restaurants (1 : 1)
- Locations → Zomato Restaurants (1 : Many)
- Zomato Restaurants → Menu Items (1 : Many)

---

## 📊 Business Questions

### Basic Analytics

1. Which restaurants have the highest average customer ratings?
2. Which localities have the highest concentration of restaurants?
3. Which cuisines dominate Hyderabad's restaurant market?
4. Which restaurants have the strongest customer engagement?
5. Which restaurants offer the best value for money?

### Advanced Analytics

6. Which restaurants achieve the highest composite performance score when ratings and customer votes are evaluated together?
7. Which restaurants exhibit the largest gap between dining and delivery performance?
8. Which cuisines generate the highest customer engagement relative to their ratings?

---

## 🚀 SQL Concepts Used

### Aggregate Functions

```sql
AVG()
SUM()
COUNT()
MAX()
MIN()
```

### Clauses

```sql
GROUP BY
ORDER BY
HAVING
```

### Advanced SQL

```sql
CTE (WITH)
Window Functions
RANK()
PARTITION BY
```

### Mathematical Functions

```sql
ROUND()
ABS()
LOG()
```

---

## 📈 Key Findings

- AB's - Absolute Barbecues emerged among the highest-rated restaurants.
- Charminar and Malakpet emerged as major food hubs.
- Beverages and Desserts dominate customer engagement.
- Bawarchi generated the highest customer engagement.
- Chicken Biryani emerged as Hyderabad's most popular dish.
- Govind Dosa and Cafe Niloufer demonstrated strong customer trust.
- Several restaurants showed significant differences between dining and delivery performance.

---

## 📁 Project Files

- SQL Queries
- PowerPoint Presentation
- EER Diagram
- Datasets
- Project Documentation

---

## 🎤 Conclusion

This project demonstrates how SQL can be used to solve real-world business problems by analyzing restaurant, review, menu, delivery, and locality data. Through advanced analytics and business intelligence techniques, meaningful insights were extracted from multiple datasets to better understand Hyderabad's restaurant ecosystem.

---

## 👨‍💻 Author

**Shiva Charan**

GitHub: https://github.com/SHIVACHARANPODILA