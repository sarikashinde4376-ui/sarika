# JPetStore Database Setup Guide

## Overview
Your JPetStore application is configured to use MySQL only.
The backend requires an external MySQL server and will not run with embedded HSQLDB.

## Prerequisites
- MySQL Server installed and running
- MySQL service is started before Tomcat launches
- MySQL Connector/J driver is already included in `WEB-INF/lib/`

## Database Setup Steps

### 1. Start MySQL
On Windows, start the service before accessing the app:
```powershell
net start MySQL80
```
If the service is not started, JPetStore will fail with a JDBC communications error.

### 2. Create MySQL Database
Run the setup script in MySQL:
```sql
mysql -u root -p < WEB-INF/classes/database/setup-mysql.sql
```

Or manually execute:
```sql
CREATE DATABASE IF NOT EXISTS jpetstore CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 2. Database Connection
The current configuration in `applicationContext.xml` uses:
- Host: localhost
- Port: 3307
- Database: jpetstore
- Username: root
- Password: (empty for the current local test instance)

To change these settings, edit the datasource bean in `WEB-INF/applicationContext.xml`:
```xml
<bean id="dataSource" class="org.springframework.jdbc.datasource.DriverManagerDataSource">
    <property name="driverClassName" value="com.mysql.cj.jdbc.Driver"/>
    <property name="url" value="jdbc:mysql://YOUR_HOST:YOUR_PORT/YOUR_DATABASE?useSSL=false&amp;serverTimezone=UTC&amp;allowPublicKeyRetrieval=true"/>
    <property name="username" value="YOUR_USERNAME"/>
    <property name="password" value="YOUR_PASSWORD"/>
</bean>
```

### 3. Start Tomcat
The application will automatically:
1. Connect to the MySQL database
2. Create all tables (if they don't exist)
3. Load sample data

## Troubleshooting

### Connection Issues
- Ensure MySQL server is running
- Verify connection URL, username, and password
- Check MySQL user has permissions on the jpetstore database

### MySQL 8.0+ Issues
If using MySQL 8.0+, you might need to update the connection URL:
```
jdbc:mysql://127.0.0.1:3307/jpetstore?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
```

### Alternative: JNDI Datasource
For production deployments, consider using JNDI datasource in Tomcat's context.xml instead of Spring datasource.

## Files Modified
- `WEB-INF/applicationContext.xml` - Updated datasource configuration
- `WEB-INF/classes/database/jpetstore-mysql-schema.sql` - MySQL-compatible schema
- `WEB-INF/classes/database/jpetstore-mysql-dataload.sql` - MySQL-compatible data
- `WEB-INF/classes/database/setup-mysql.sql` - Database creation script