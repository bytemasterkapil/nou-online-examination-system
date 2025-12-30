# 🎓 NOU Online Examination System  
### (JSP | Servlets | JDBC | MySQL | XAMPP)

The **Online Examination System** is a web-based application developed using **Java (JSP & Servlets)** with **JDBC** for database connectivity and **MySQL (XAMPP)** as the backend database.  
This system automates the complete examination process including exam creation, online test conduction, automatic evaluation, and result generation.

This project is developed as a **final-year academic project** following standard **MVC architecture**.

---

## 🛠️ Technology Stack

| Category | Technology |
|--------|-----------|
| Frontend | JSP, HTML, CSS, JavaScript |
| Backend | Java (Servlets, JDBC) |
| Database | MySQL (XAMPP) |
| Server | Apache Tomcat |
| IDE | Eclipse / NetBeans |
| OS | Windows |

---

## 📌 Key Features

- Secure user authentication (Admin / Student)
- Role-based access control
- Online MCQ-based examination
- Timer-based exam submission
- Automatic result calculation
- Session management
- JDBC-based database operations
- Simple and user-friendly interface

---

## 👥 Modules

### 👨‍🎓 Student Module
- Register and login
- View available exams
- Attempt exams within a fixed time
- Auto-submit on time expiration
- View results immediately

### 🛡️ Admin Module
- Admin login
- Create and manage exams
- Add / update questions
- Manage students
- View and generate results

---

## 🗄️ Database Overview

The system uses **MySQL** with the following major tables:
- `users`
- `exams`
- `questions`
- `answers`
- `results`

Database file is available inside the `database/` folder.

---

## ⚙️ Project Setup Instructions

### 1️⃣ Prerequisites
- Java JDK 8 or above
- Apache Tomcat 8/9
- XAMPP (Apache + MySQL)
- Eclipse / NetBeans IDE

---

### 2️⃣ Database Configuration
1. Start **Apache** and **MySQL** from XAMPP  
2. Open **phpMyAdmin**
3. Create a database:
```sql
CREATE DATABASE online_exam;
