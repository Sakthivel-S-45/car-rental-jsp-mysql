# Car Rental - JSP, Servlet and MySQL

A car rental web app built with JSP, Java, JDBC and MySQL, running on Apache Tomcat 9.
It has a rental form, a list of rentals, and a styled dark-glass interface.

## Features
- Add a rental (car model, days, rate per day, driver)
- View all rentals in a table
- Delete a rental (if added)

## Setup
1. Start MySQL and run this SQL:

   ```sql
   CREATE DATABASE IF NOT EXISTS carrental;
   USE carrental;

   CREATE TABLE rental (
       id        INT AUTO_INCREMENT PRIMARY KEY,
       car_model VARCHAR(100) NOT NULL,
       days      INT NOT NULL,
       rate      DOUBLE NOT NULL,
       driver    VARCHAR(100) NOT NULL
   );
   ```

2. The MySQL Connector/J JAR is in `WebContent/WEB-INF/lib`. If it's missing, download
   `mysql-connector-j` 8.x and copy it there.
3. Open `src/in/kce/wad/util/DBUtil.java` and set your MySQL password in `PASSWORD`.
4. In Eclipse, right-click the project and choose **Run As → Run on Server** (Tomcat 9).
5. Open `http://localhost:8080/2e3/add.html`.

## Project structure
```
src/in/kce/wad/
    model/Rental.java      - one rental record
    dao/RentalDAO.java     - all SQL statements
    util/DBUtil.java      - database connection
WebContent/
    add.html, add.jsp      - form and save
    list.jsp               - list of rentals
    styles.css             - theme
```