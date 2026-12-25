create table If not exists Authors (
id INT Primary key Auto_increment,
name varchar(100) Not Null,
mail varchar(100),
country varchar(50) Default 'unknown',
birthdate Date);
create table categories (
id INT primary key Auto_increment, 
name varchar(100) unique, description text ,
shelf_location Varchar(50)
);
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    author_id INT NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2),
    quantity INT,
    published_year YEAR,

    FOREIGN KEY (author_id) REFERENCES authors(id),
    FOREIGN KEY (category_id) REFERENCES categories(id));
Create Table borrowers (borrower_id INT Primary key Auto_increment,
name varchar(100) Not Null,
phone varchar(20), Address varchar(200), membership_date Date,
status varchar(30), age INt);
create table borrowals (
 id INt primary key Auto_increment,
 book_id iNT Not Null, borrower_id INt Not Null,
 borrow_date date Not Null, due_date date Not Null,
 return_date date Null, fine_amount Decimal(10,2) default 0,
 foreign key (book_id) References books(book_id),
 foreign key (borrower_id) References borrowers(borrower_id));
 Insert into authors(name,mail,country,birthdate) values 
 ('Ernest Hemingway', 'ernest@gmail.com', 'USA', '1899-07-21'),
('George Orwell', 'george@gmail.com', 'UK', '1903-06-25');
DELETE FROM borrowals
WHERE borrower_id IN (
    SELECT borrower_id
    FROM borrowers
    WHERE status = 'suspended'
);
DELETE FROM borrowers
WHERE status = 'suspended';
UPDATE books
SET price = 180
WHERE title = 'A Farewell to Arms';
DELIMITER //
CREATE PROCEDURE UpdateNullAges()
BEGIN
    UPDATE borrowers
    SET age =( SELECT ROUND(AVG(age))
        FROM borrowers
        WHERE age IS NOT NULL
    )
    WHERE age IS NULL;
END //

DELIMITER ;
CALL UpdateNullAges();

ALTER TABLE borrowers
ADD COLUMN mail VARCHAR(100);
DELIMITER //

CREATE PROCEDURE UpdateNullMails()
BEGIN

    UPDATE borrowers
    SET mail = 'Unknown@gmail.com'
    WHERE mail IS NULL;

END //
DELIMITER ;
CALL UpdateNullMails();
ALTER TABLE books
ADD CONSTRAINT chk_price
CHECK (price > 0);
ALTER TABLE books
ADD CONSTRAINT chk_quantity
CHECK (quantity >= 0);
ALTER TABLE borrowals
ADD CONSTRAINT chk_due_date
CHECK (due_date > borrow_date);
ALTER TABLE borrowers
MODIFY COLUMN name VARCHAR(100) NOT NULL;



