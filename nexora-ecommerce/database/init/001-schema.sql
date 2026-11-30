CREATE DATABASE IF NOT EXISTS nexora;
USE nexora;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('customer','admin') DEFAULT 'customer',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE,
  slug VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS products (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  category_id BIGINT,
  name VARCHAR(180) NOT NULL,
  slug VARCHAR(200) NOT NULL UNIQUE,
  description TEXT,
  price DECIMAL(14,2) NOT NULL,
  compare_price DECIMAL(14,2),
  image_url TEXT,
  stock INT NOT NULL DEFAULT 0,
  featured BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE IF NOT EXISTS orders (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT NOT NULL,
  order_number VARCHAR(40) NOT NULL UNIQUE,
  total DECIMAL(14,2) NOT NULL,
  status ENUM('pending','paid','processing','shipped','completed','cancelled') DEFAULT 'pending',
  shipping_address JSON,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_items (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  order_id BIGINT NOT NULL,
  product_id BIGINT NOT NULL,
  product_name VARCHAR(180) NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(14,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);

INSERT IGNORE INTO categories(name,slug) VALUES
('Smartphone','smartphone'),('Laptop','laptop'),('Audio','audio'),('Aksesoris','aksesoris');

INSERT IGNORE INTO products(category_id,name,slug,description,price,compare_price,image_url,stock,featured) VALUES
(1,'Nova X Pro 5G','nova-x-pro-5g','Smartphone performa tinggi dengan layar AMOLED 120Hz dan kamera profesional.',8999000,9999000,'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?w=900',24,1),
(2,'AeroBook 14','aerobook-14','Laptop tipis untuk produktivitas, desain minimalis dan baterai tahan lama.',12499000,13999000,'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=900',12,1),
(3,'Sonic Pro Headphone','sonic-pro-headphone','Headphone wireless dengan active noise cancellation dan suara detail.',1899000,2299000,'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=900',40,1),
(4,'Pulse Smartwatch','pulse-smartwatch','Smartwatch dengan pemantauan aktivitas dan desain premium.',2499000,2799000,'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=900',18,0);
