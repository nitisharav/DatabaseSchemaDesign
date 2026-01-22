--Practice Example: Online Bookstore database
Problem Statement
Design a databse for online bookstore where:
- Customers can register and place order
- Each order can contain multiple books
- Book have author and categories
- Track Payment and order status

Identify main entities
-Customer
-Book
-Author
-Category
-Order
-OrderItem
-Payment

Database schema(Table & Fields)

1. Customer

Customer (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  phone VARCHAR(20),
  created_at DATETIME
)

2. Book
Book (
  book_id INT PRIMARY KEY,
  title VARCHAR(200),
  price DECIMAL(10,2),
  stock INT,
  category_id INT,
  FOREIGN KEY(category_id) references Category(category_id)
)

3. Author
Author (
  author_id INT PRIMARY KEY,
  name VARCHAR(100)
)
4. BookAuthor (Many to Many)
BookAuthor (
  book_id INT,
  author_id INT,
  PRIMARY KEY(book_id,author_id),
  FOREIGN KEY(book_id) references Book(book_id),
  FOREIGN KEY(author_id) references Author(author_id)
)

5. Category
Category (
  category_id INT PRIMARY KEY,
  category_name VARCHAR(100)
)
6. ORDER 
ORDERS (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATETIME,
  status VARCHAR(50),
  FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
)

7.OrderItem
OrderItem (
  order_item_id INT PRIMARY KEY,
  order_id INT,
  book_id INT,
  quantity INT,
  price DECIMAL(10,2),
  FOREIGN KEY(order_id) REFERENCES Orders(order_id),
  FOREIGN KEY(book_id) REFERENCES Book(book_id)
)
8. Payment
Payment (
  payment_id INT PRIMARY KEY,
  order_id INT,
  payment_date DATETIME,
  amount DECIMAL(10,2),
  payment_method VARCHAR(50),
  FOREIGN KEY(order_id) REFERENCES Orders(order_id)
)

Relationship Overview
-Custormer ->Orders(1 to Many)
-Orders ->OrderItem(1 to Many)
-Book-> OrderItem(1 to Many)
-Book <-> Author(Many to MANY)
-Category-> Book(1 to Many)
-Orders->Payment (1 to 1 or 1 to Many)



