# 📊 Influencer Collaboration Management System

A full-stack project designed to manage collaborations between brands and influencers using a structured SQL database and an interactive dashboard UI.

---

## 🚀 Overview

This system helps manage influencer campaigns efficiently by storing, organizing, and analyzing data related to brands, influencers, collaborations, and payments.

It demonstrates strong understanding of **database design, relationships, and query optimization**, along with a clean and modern frontend interface.

---

## ✨ Features

* 🏢 Manage Brands and their details (industry, location, email)
* 👩‍💻 Manage Influencers (handle, niche, followers)
* 📢 Create and track Campaigns with budget
* 🤝 Map collaborations between brands and influencers
* 💰 Track payments and earnings
* 📊 Dashboard with analytics and visual insights
* 🔐 Login system with role-based access (Admin / Brand / Influencer)
* 🌙 Dark mode UI with modern design

---

## 🧠 Database Design

The system is built using a relational database with proper constraints:

* **BRAND** – Stores brand information
* **INFLUENCER** – Stores influencer profiles
* **CAMPAIGN** – Campaign details and budgets
* **WORKS_ON** – Many-to-many relationship mapping
* **PAYMENT** – Tracks payments for collaborations

✔ Uses:

* Primary Keys
* Foreign Keys
* Constraints (CHECK, NOT NULL)

---

## 🔍 Key SQL Concepts Used

* JOIN queries (INNER JOIN, etc.)
* Aggregate functions (SUM, COUNT, AVG)
* Subqueries
* Filtering and sorting
* Data constraints and relationships

---

## 🖥️ Frontend Features

* Interactive dashboard UI
* Charts using Chart.js
* Campaign and influencer insights
* Responsive layout
* Clean and minimal design

---

## 📁 Project Structure

```
influencer-collab-system/
│
├── sql/
│   └── schema.sql
│
├── frontend/
│   └── InfluencerCollab.html
│
├── README.md
```

---

## 📸 Screenshots

## Login screen
<img width="1016" height="553" alt="image" src="https://github.com/user-attachments/assets/02b1c7ea-43ca-47ac-ab2c-2d0d2fbfe5c9" />

## Admin dashboard
<img width="980" height="425" alt="image" src="https://github.com/user-attachments/assets/697c7266-d2ea-4256-b80d-6d45755e1fcb" />
<img width="958" height="315" alt="image" src="https://github.com/user-attachments/assets/7071e96c-52d0-4501-a6da-1d767df8d1a4" />

## Influencer cards
<img width="1067" height="468" alt="image" src="https://github.com/user-attachments/assets/03d1ae28-9311-471b-99d8-2989e4349556" />

## Payments page
<img width="1080" height="481" alt="image" src="https://github.com/user-attachments/assets/798d3ca5-df01-44fe-9127-d16d38d983dd" />

## Analytics Page
<img width="1089" height="477" alt="image" src="https://github.com/user-attachments/assets/45cfc920-4465-41ac-ac01-a691cef8dd97" />

---

## 🎯 Learning Outcomes

* Hands-on experience with relational database design
* Understanding of real-world system modeling
* Practical use of SQL queries and constraints
* Integration of backend logic with frontend UI

---

## 👩‍💻 Author

**Reyina Jhamnani**

---

## ⭐ Note

This project is created for **learning and portfolio purposes** to demonstrate database and frontend integration skills.
