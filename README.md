# ShopManagementSystem
This application was created as a final project for the Web Technologies subject. The Shop Management System is a web-based application built to help small shop owners easily handle their daily inventory, products, and sales. It offers a single platform to monitor stock levels, add new items and update prices.

## Run the backend locally

You’ll need Java 17 or newer and MySQL 8. Start MySQL on port `3306`, then switch to the `backend` branch and pull the latest changes.

### 1. Create your local database

Connect to MySQL as an administrator and run the SQL below. Replace `choose-your-own-local-password` with a password you choose for your local `shop_app` account.

```sql
CREATE DATABASE shop_management CHARACTER SET utf8mb4;

CREATE USER 'shop_app'@'localhost'
    IDENTIFIED BY 'choose-your-own-local-password';

GRANT ALL PRIVILEGES ON shop_management.* TO 'shop_app'@'localhost';
```

### 2. Import the tables

Open PowerShell in the repository’s `backend` directory and connect to MySQL:

```powershell
mysql -h 127.0.0.1 -u shop_app -p shop_management
```

Enter your `shop_app` password. At the `mysql>` prompt, run:

```sql
SOURCE db/schema.sql;
SHOW TABLES;
```

You should see `categories`, `products`, `orders`, and `order_items`.

### 3. Run the backend

In IntelliJ, open the repository. If the Project panel shows .java files as plain files, or New → Java Class is missing, right-click backend/pom.xml and select Add as Maven Project.

Under **Run → Edit Configurations**, select `BackendApplication` and set `DB_PASSWORD` under **Environment variables** to your `shop_app` password. Leave **Store as project file** unchecked, then click **Run**.

To run from PowerShell instead, use these commands from `backend`:

```powershell
$env:DB_PASSWORD = Read-Host "Enter your shop_app password"
.\mvnw.cmd spring-boot:run
```
Look for `Started BackendApplication` in the console.

### 4. Run the tests

From `backend`, run `./mvnw test` on macOS or Linux, or `.\mvnw.cmd test` in Windows PowerShell. Tests use an in-memory H2 database and can run without MySQL.
