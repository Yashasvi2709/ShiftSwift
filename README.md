# 🚀 ShiftSwift – Workforce Management & Shift Scheduling System

![Java](https://img.shields.io/badge/Java-17-orange)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-brightgreen)
![MySQL](https://img.shields.io/badge/MySQL-Database-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## 📌 Overview

**ShiftSwift** is a full-stack workforce management and employee shift scheduling system developed to streamline employee administration, department management, shift allocation, attendance tracking, and leave management.

The application provides a secure, scalable, and user-friendly platform for organizations to efficiently manage their workforce. It uses **Spring Boot** for the backend, **MySQL** for data storage, and **HTML, CSS, JavaScript, and Bootstrap** for the frontend.

---

# ✨ Features

### 🔐 Authentication & Security

* JWT Authentication
* Secure Login & Logout
* Password Encryption
* Role-Based Access Control (RBAC)

### 👥 Employee Management

* Add Employees
* Update Employee Details
* Delete Employees
* View Employee Information
* Employee Search

### 🏢 Department Management

* Create Departments
* Edit Departments
* Delete Departments
* Assign Employees to Departments

### 📅 Shift Management

* Create Shifts
* Assign Shifts to Employees
* Update Shift Timings
* View Assigned Shifts

### 🕒 Attendance Management

* Mark Attendance
* View Attendance Records
* Attendance History

### 📝 Leave Management

* Apply Leave
* Approve/Reject Leave Requests
* Leave History

### 📊 Dashboard

* Employee Statistics
* Department Overview
* Shift Summary
* Attendance Overview

---

# 🛠️ Tech Stack

## Frontend

* HTML5
* CSS3
* JavaScript (ES6)
* Bootstrap 5

## Backend

* Java 17
* Spring Boot
* Spring Security
* Spring Data JPA
* Hibernate
* Maven

## Database

* MySQL

## Development Tools

* IntelliJ IDEA / Eclipse
* Visual Studio Code
* Postman
* Git
* GitHub

---

# 🏗️ Project Architecture

```
Frontend (HTML, CSS, JavaScript)
            │
            ▼
REST API (Spring Boot)
            │
            ▼
Business Logic (Services)
            │
            ▼
JPA/Hibernate
            │
            ▼
MySQL Database
```

---

# 📁 Project Structure

```
ShiftSwift/
│
├── backend/
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/
│   │   │   │   └── com/shiftswift/
│   │   │   │       ├── config/
│   │   │   │       ├── controller/
│   │   │   │       ├── dto/
│   │   │   │       ├── entity/
│   │   │   │       ├── repository/
│   │   │   │       ├── security/
│   │   │   │       ├── service/
│   │   │   │       ├── exception/
│   │   │   │       └── ShiftSwiftApplication.java
│   │   │   └── resources/
│   │   │       ├── application.properties
│   │   │       └── static/
│   │   └── test/
│   └── pom.xml
│
├── frontend/
│   ├── index.html
│   ├── login.html
│   ├── dashboard.html
│   ├── users.html
│   ├── departments.html
│   ├── shifts.html
│   ├── attendance.html
│   ├── leave.html
│   ├── css/
|        |--style.css
│   ├── js/
│        |--api.js
|        |--app.js
|        |--auth.js
|        |--config.js
|        |--utils.js
│
└── README.md
```

---

# 🗄️ Database Modules

* Users
* Roles
* Employees
* Departments
* Shifts
* Attendance
* Leave Requests

---

# 🚀 Getting Started

## Clone the Repository

```bash
git clone https://github.com/your-username/ShiftSwift.git
cd ShiftSwift
```

---

## Backend Setup

### 1. Configure MySQL

Create a database:

```sql
CREATE DATABASE shiftswift;
```

Update the database configuration in `application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/shiftswift
spring.datasource.username=root
spring.datasource.password=your_password

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

### 2. Run the Spring Boot Application

```bash
mvn clean install
mvn spring-boot:run
```

The backend will start at:

```
http://localhost:8080
```

---

## Frontend Setup

Open the frontend using a local server (such as Live Server in VS Code) or integrate it with the Spring Boot application.

---

# 🔑 Authentication

ShiftSwift uses **JWT (JSON Web Token)** for authentication.

Workflow:

```
Login
   ↓
Validate Credentials
   ↓
Generate JWT Token
   ↓
Return Token
   ↓
Access Protected APIs
```

---

# 📡 REST API Modules

* Authentication API
* Employee API
* Department API
* Shift API
* Attendance API
* Leave API

---

# 📷 Screenshots

Add screenshots of the following pages after implementation:

* Login Page
* Dashboard
* Employee Management
* Department Management
* Shift Management
* Attendance Management
* Leave Management

---

# 🔮 Future Enhancements

* Email Notifications
* Payroll Management
* Performance Evaluation
* Mobile Application
* Calendar Integration
* Real-Time Notifications
* Report Generation
* Analytics Dashboard
* Multi-Branch Support

---

# 🤝 Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Push to your branch.
5. Open a Pull Request.

---

# 📄 License

This project is licensed under the **MIT License**.

---




