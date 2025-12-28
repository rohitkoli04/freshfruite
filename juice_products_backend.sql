-- Juice Products for Backend Database
-- Run this SQL script to add all juice products to your product table

-- Insert Juice Products (IDs 21-32)
INSERT INTO product (name, description, price, image_url, category, stock) VALUES
-- Featured Juices
('Mango Juice', 'The king of fruits, now in liquid gold', 130.00, 'images/Guava Juice.jpg', 'juice', 80),
('Orange Juice', 'Sunshine in a glass, pure vitamin C', 120.00, 'images/Organic orange juice.jpg', 'juice', 100),
('Kiwi Juice', 'Tropical tang with a zesty kick', 90.00, 'images/Kiwi Juice.jpg', 'juice', 60),
('Apple Juice', 'An apple a day keeps the doctor away', 110.00, 'images/Fresh Apple Juice.jpg', 'juice', 85),
('Strawberry Smoothie', 'Sweet romance in every sip', 140.00, 'images/Strawberry Smoothie.jpg', 'juice', 70),
('Watermelon Juice', 'Summer''s sweetest refreshment', 80.00, 'images/Watermelon Juice.jpg', 'juice', 90),
('Pineapple Juice', 'Tropical paradise in liquid form', 100.00, 'images/Pineapple Juice.jpg', 'juice', 75),
('Grapes Juice', 'Nature''s antioxidant powerhouse', 100.00, 'images/Grapes Juice.jpg', 'juice', 80),
('Blueberry Smoothie', 'Brain-boosting berry brilliance', 160.00, 'images/Blueberry Smoothie.jpg', 'juice', 65),
('Guava Juice', 'Exotic sweetness with health benefits', 60.00, 'images/Guava Juice.jpg', 'juice', 95),
('Lemon Mint', 'When life gives you lemons, drink them!', 70.00, 'images/LEMON MINT.jpg', 'juice', 85),
('Mixed Fruit Juice', 'A symphony of flavors in every drop', 150.00, 'images/Mixed Fruit Juice.jpg', 'juice', 55);

-- Verify the juice products were added
SELECT id, name, price, category FROM product WHERE category = 'juice' ORDER BY id; 