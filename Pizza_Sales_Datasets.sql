Create Database pizza_sales_analysis;
show databases;
use pizza_sales_analysis;
CREATE TABLE `order` (
id INT,
date DATE
);

RENAME TABLE `order` TO orders;
ALTER TABLE orders
ADD PRIMARY KEY (id);
SELECT * FROM orders;
ALTER TABLE orders
ADD COLUMN time TIME AFTER date;
use pizza_sales_analysis;
select * from orders






