# Healthy Habitat

🌱 **Healthy Habitat - CW2 Team Project**

---

## 🚀 Overview

Healthy Habitat is a web-based application developed using PHP, MySQL, JavaScript, HTML, CSS, and Bootstrap.  
This README provides instructions to correctly set up and run the project locally.

---

## 🛠 Tech Stack

- PHP
- JavaScript
- MySQL
- HTML/CSS
- Bootstrap

---

## 📂 Project Structure

- Main file: `index.php`
- Database connection file: `db.php`

---

## 🖥 How to Run Locally

1. **Start XAMPP**  
   - Ensure **Apache** and **MySQL** services are running.

2. **Folder Setup**  
   - Place the project folder inside the XAMPP `htdocs` directory.
   - The folder **must be named** exactly:
     ```
     healthy_habitat
     ```

3. **Database Setup**  
   - Open `http://localhost/phpmyadmin`.
   - Create a **new database** with the name:
     ```
     healthyhabitat
     ```
   - Import the SQL commands from the provided `DataBase.SQL` file.

4. **Images**  
   - All product images should be saved in the:
     ```
     ./assets/products
     ```
     directory.

---

## 📌 Important Notes

- The **folder name** must be `healthy_habitat`.
- The **database name** must be `healthyhabitat`.
- If either name is incorrect, the system will not run properly.
- Always place images for products inside the `assets/products` folder.

---

## ✅ Access the Application

After completing the setup, visit:  
```
http://localhost/healthy_habitat/
```

---
