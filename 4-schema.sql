CREATE TABLE customers (customer_id INTEGER PRIMARY KEY, name TEXT, city TEXT);
CREATE TABLE orders (order_id INTEGER PRIMARY KEY, customer_id INTEGER, order_date DATE, amount REAL,
                     FOREIGN KEY (customer_id) REFERENCES customers(customer_id));
INSERT INTO customers VALUES (1,'Ahmed','Cairo'),(2,'Mona','Giza'),(3,'Omar','Aswan'),(4,'Sara','Cairo'),(5,'Youssef','Giza');
INSERT INTO orders VALUES (1,1,'2025-01-10',250),(2,1,'2025-02-03',480),(3,2,'2025-02-14',120),
 (4,4,'2025-03-01',900),(5,4,'2025-03-20',150),(6,2,'2025-04-05',300),(7,1,'2025-04-18',75);
