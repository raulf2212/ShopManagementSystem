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

### 4. Run the tests

From `backend`, run `./mvnw test` on macOS or Linux, or `.\mvnw.cmd test` in Windows PowerShell. Tests use an in-memory H2 database and can run without MySQL.

### View the database in MySQL Workbench (optional)
1. Open MySQL Workbench and click **+** next to **Database Connections**.
2. Enter these settings:

   | Field | Value |
      |---|---|
   | Caption | `Shop Management` |
   | Connection method | `mysql` (Standard TCP/IP) |
   | User name | `shop_app` |
   | Host name | `127.0.0.1` |
   | Port | `3306` |
   | Default schema | `shop_management` |

3. Click **Test Connection** and enter your local `shop_app` password. If it succeeds, click **OK** and open the saved connection.