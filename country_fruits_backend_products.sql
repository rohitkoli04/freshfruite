-- Country Fruits Products for Backend Database
-- Run this SQL script to add all country fruits products to your product table

-- First, delete existing products if you want to start fresh
-- DELETE FROM cart_item;
-- DELETE FROM product;
-- ALTER TABLE product AUTO_INCREMENT = 1;

-- Insert Country Fruits Products
INSERT INTO product (name, description, price, image_url, category, stock) VALUES
-- India Fruits
('Mango', 'The king of fruits, sweet and juicy.', 80.00, 'images/mango.jpg', 'fruits', 100),
('Banana', 'A great source of potassium.', 40.00, 'images/Banana.jpg', 'fruits', 150),

-- USA Fruits  
('Apple', 'Crisp and refreshing, a classic favorite.', 120.00, 'images/apple.jpg', 'fruits', 80),
('Blueberry', 'Small, sweet, and packed with antioxidants.', 250.00, 'images/Blueberrym.jpg', 'fruits', 60),

-- UK Fruits
('Strawberry', 'A sweet and juicy summer berry.', 300.00, 'images/Strawberrym.jpg', 'fruits', 70),
('Pear', 'Sweet, mild, and buttery.', 150.00, 'images/Pear.jpg', 'fruits', 90),

-- Japan Fruits
('Yuzu', 'A tart and fragrant citrus fruit.', 400.00, 'images/Yuzum.jpg', 'fruits', 40),
('Fuji Apple', 'A large, crisp, and sweet apple.', 180.00, 'images/Fuji Apple.jpg', 'fruits', 75),

-- Brazil Fruits
('Açaí', 'A superfood berry from the Amazon.', 350.00, 'images/Açaí.jpg', 'fruits', 50),
('Papaya', 'A tropical fruit with a sweet taste.', 90.00, 'images/Papaya.jpg', 'fruits', 85),

-- Australia Fruits
('Kakadu Plum', 'Has 100x more Vitamin C than oranges.', 220.00, 'images/Kakadu Plum.jpg', 'fruits', 45),
('Finger Lime', 'A citrus fruit with caviar-like pearls.', 280.00, 'images/Finger Lime.jpg', 'fruits', 35),

-- Canada Fruits
('Saskatoon Berry', 'A sweet and nutty berry.', 320.00, 'images/Saskatoon Berry.jpg', 'fruits', 55),
('Sea Buckthorn Berries', 'Tangy orange berries found in Alberta and Quebec.', 500.00, 'images/Sea Buckthorn Berries.jpg', 'fruits', 30),

-- France Fruits
('Mirabelle Plum', 'A small, sweet, and fragrant plum.', 200.00, 'images/Mirabelle Plum.jpg', 'fruits', 65),
('Cavaillon Melon', 'A sweet and juicy melon.', 180.00, 'images/Cavaillon Melon.jpg', 'fruits', 70),

-- Germany Fruits
('Zwetschge', 'A type of plum, great for baking.', 160.00, 'images/Zwetschge.jpg', 'fruits', 60),
('Quince', 'A fragrant and tart fruit.', 190.00, 'images/Quince.jpg', 'fruits', 55),

-- China Fruits
('Lychee', 'A sweet and fragrant tropical fruit.', 250.00, 'images/Lychee.jpg', 'fruits', 80),
('Dragon Fruit', 'A vibrant and exotic cactus fruit.', 280.00, 'images/Dragon Fruitm.jpg', 'fruits', 45);

-- Verify the products were added
SELECT id, name, price, category FROM product WHERE category = 'fruits' ORDER BY id; 