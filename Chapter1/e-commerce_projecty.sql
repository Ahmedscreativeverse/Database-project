
CREATE TABLE clients (
client_id INT PRIMARY KEY AUTO_INCREMENT,

clients_name	 VARCHAR(100) NOT NULL,
email		 VARCHAR(150) UNIQUE NOT NULL,
password	 VARCHAR(255) NOT NULL,
phone_number VARCHAR(11) 
);

CREATE TABLE products (
product_id 						INT PRIMARY KEY AUTO_INCREMENT,
product_name 					VARCHAR(200) NOT NULL,
product_description 			TEXT, 
price 							DECIMAL(10, 2) NOT NULL,
quantity						INT DEFAULT 0
);

CREATE TABLE orders (
order_id 						INT PRIMARY KEY AUTO_INCREMENT,
clients_id					INT NOT NULL,
order_date 						DATETIME DEFAULT CURRENT_TIMESTAMP,	
amount 							DECIMAL(10,2) NOT NULL,	
status							ENUM('pending','shipped', 'delivered', 'cancelled')
);

	