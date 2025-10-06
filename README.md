# 🎬 Movie Database ERD

This project demonstrates a simple **Movie Database** with relationships between actors, movies, directors, and casting. The ER diagram (shown below) was created using [ChartDB](https://app.chartdb.io/).

![Movie Database ERD](./image/movie.png)

## 📌 Entities and Attributes

1. **Actor**

   * `act_id` (Primary Key)
   * `act_fname` – First Name
   * `act_lname` – Last Name
   * `act_gender` – Gender

2. **Movie**

   * `mov_id` (Primary Key)
   * `mov_title` – Title of the movie
   * `mov_year` – Release year
   * `mov_time` – Duration
   * `mov_lang` – Language
   * `mov_date` – Release date
   * `mov_country` – Country of production

3. **Director**

   * `dir_id` (Primary Key)
   * `dir_fname` – First Name
   * `dir_lname` – Last Name

4. **Movie Cast**

   * `act_id` (Foreign Key → Actor)
   * `mov_id` (Foreign Key → Movie)
   * `role` – Role played by the actor

5. **Movie Direction**

   * `dir_id` (Foreign Key → Director)
   * `mov_id` (Foreign Key → Movie)
   * `act_id` (Optional FK for linked actor)

##  Relationships

* **Actor → Movie Cast**: One actor can act in many movies (1-M).
* **Movie → Movie Cast**: One movie can have many actors (1-M).
* **Director → Movie Direction**: One director can direct many movies (1-M).
* **Movie → Movie Direction**: A movie can have one or more directors (1-M).

## How to Use

1. Open `create_tables.sql` to view SQL scripts for creating the tables.
2. Run the scripts in **SQL Server** or any compatible RDBMS.
3. Use the `insert_data.sql` file to add sample records.
4. Use `queries.sql` to test CRUD operations.


