# Netflix JDBC Project

A simple Java JDBC project connected with MySQL database that performs CRUD (Create, Read, Update, Delete) operations on Netflix series records.

## Features
- Display all records
- Search records by ID
- Add new records
- Delete records
- Update existing records

## Technologies Used
- Java
- JDBC
- MySQL

## Database Name
netflixDB

## Table Name
series

## Table Structure

| Column Name | Data Type |
|-------------|-----------|
| NID | INT |
| Series_n | VARCHAR |
| DOR | DATE |
| NOE | INT |
| season | INT |
| Director_n | VARCHAR |
| Actor | VARCHAR |
| Actress | VARCHAR |
| category | VARCHAR |
| Rating | INT |

## How to Run the Project

1. Install MySQL and Java
2. Create the database using `netflixDB.sql`
3. Open the project in any Java IDE
4. Update MySQL username and password if needed
5. Compile and run:

```bash
javac NetflixProject.java
java NetflixProject
```

## Sample Operations
- Add Netflix series details
- Search series by ID
- Update series information
- Delete series records
- View all series data

## Author
Arpita Shukla