# 🛒 ShopKaro - Enterprise E-Commerce Web Application

ShopKaro is a full-stack Java-based E-Commerce Web Application developed using the MVC (Model-View-Controller) architecture. The project demonstrates secure server-side rendering, session management, JDBC database connectivity, and dynamic product management using Enterprise Java technologies.

---

## 🚀 Features

### 🔍 Product Search & Filtering

* Dynamic category filtering
* Price range filtering
* Multi-attribute product search
* Persistent filter state

### 🛒 Shopping Cart

* Session-based shopping cart
* Add products to cart
* Update quantities
* Remove items from cart
* Secure session handling

### 📦 Order Management

* Checkout functionality
* Order history tracking
* Purchase timestamp recording

### 🛡️ Security & Reliability

* JDBC Prepared Statements
* SQL Injection Protection
* Input Validation
* Session Management
* Fault-tolerant UI rendering

### 🖼️ Image Error Handling

* Automatic removal of broken product cards
* Prevents UI layout corruption
* Improved user experience

---

## 🏗️ MVC Architecture

### Model Layer

* Product.java
* Order.java

### View Layer

* JSP Pages
* Bootstrap 5
* Custom CSS

### Controller Layer

* Java Servlets
* Request Routing
* Session Management

### Data Access Layer

* JDBC
* DAO Pattern
* MySQL Database

---

## 🛠️ Technology Stack

| Component    | Technology                  |
| ------------ | --------------------------- |
| Language     | Java 17                     |
| Frontend     | JSP, HTML, CSS, Bootstrap 5 |
| Backend      | Java Servlets               |
| Database     | MySQL 8.0                   |
| Connectivity | JDBC                        |
| Server       | Apache Tomcat 10.1          |
| Architecture | MVC                         |

---

## 📂 Project Structure

```plaintext
ShopKaro/
│
├── src/main/java/
│   ├── com.shopkaro.controller/
│   ├── com.shopkaro.dao/
│   ├── com.shopkaro.model/
│   └── com.shopkaro.util/
│
├── src/main/webapp/
│   ├── assets/
│   ├── components/
│   ├── index.jsp
│   ├── cart.jsp
│   ├── orders.jsp
│   └── WEB-INF/
│       └── web.xml
│
├── database/
│   ├── schema.sql
│   └── sample_data.sql
│
└── README.md
```

## ⚙️ Installation & Setup

### 1. Clone Repository

```bash
git clone https://github.com/ParthGupta0110/EcommerceProject.git

```

### 2. Create Database

```sql
CREATE DATABASE shopkaro_db;
USE shopkaro_db;

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DOUBLE NOT NULL,
    image VARCHAR(500)
);
```

### 3. Configure Database Connection

Update your database credentials inside `DBConnect.java`

```java
private static final String URL = "jdbc:mysql://localhost:3306/shopkaro_db";
private static final String USERNAME = "root";
private static final String PASSWORD = "Vansh@140103";
```

### 4. Deploy Application

1. Import project into Eclipse/IntelliJ IDEA.
2. Configure Apache Tomcat 10.1.
3. Run the project on the server.
4. Open:

```text
http://localhost:8080/ShopKaro
```

---

## 📸 Screenshots

### Home Page

<img width="1907" height="960" alt="image" src="https://github.com/user-attachments/assets/a210f487-ab29-4070-8f70-b522a153165b" />


### Shopping Cart

<img width="1906" height="958" alt="image" src="https://github.com/user-attachments/assets/8d066364-274f-4049-84aa-c80f970ae129" />


### Order History

<img width="1907" height="958" alt="image" src="https://github.com/user-attachments/assets/bdaa268e-1186-4484-932a-4696a80d97c3" />


---

## 🔮 Future Enhancements

* User Authentication & Authorization
* Admin Dashboard
* Product Management Panel
* Razorpay Payment Gateway
* Stripe Payment Integration
* Email Notifications
* Docker Deployment
* AWS Cloud Hosting

---

## 🎓 Academic Project Highlights

* MVC Design Pattern Implementation
* Session-Based Cart Management
* DAO Pattern Usage
* JDBC Connectivity
* SQL Injection Prevention
* Dynamic Product Filtering
* Order Tracking System
* Responsive Bootstrap UI

---

## 👨‍💻 Developer

**Parth Gupta**

B.Tech Computer Science Engineering

Galgotias University

---

## ⭐ If you found this project useful, please give it a star.
