-- Complete Fresh Fruit Store Database Setup
-- Run this script to set up your entire product database

-- ===========================================
-- STEP 1: Clean Database (Optional)
-- ===========================================
-- Uncomment these lines if you want to start fresh
-- DELETE FROM cart_item;
-- DELETE FROM product;
-- ALTER TABLE product AUTO_INCREMENT = 1;

-- ===========================================
-- STEP 2: Insert All Products
-- ===========================================

-- Country Fruits (IDs 1-20)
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

-- Juice Products (IDs 21-32)
INSERT INTO product (name, description, price, image_url, category, stock) VALUES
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

-- Health Section Fruits (IDs 33-41)
INSERT INTO product (name, description, price, image_url, category, stock) VALUES
('Kiwi', 'Repairs damaged tissues and boosts collagen production', 150.00, 'images/kiwihe.jpg', 'fruits', 70),
('Watermelon', 'Low-calorie hydration that satisfies sweet cravings', 60.00, 'images/watermelonhe.jpg', 'fruits', 120),
('Grapefruit', 'Boosts metabolism and reduces appetite naturally', 100.00, 'images/grapefruithl.jpg', 'fruits', 65),
('Orange', 'Stimulates white blood cells to fight infections', 70.00, 'images/orangehl.jpg', 'fruits', 110),
('Guava', 'Contains 4x more vitamin C than oranges', 85.00, 'images/Guavahl.jpg', 'fruits', 80),
('Pomegranate', 'Boosts immunity while fighting inflammation', 200.00, 'images/pomegranatefhl.jpg', 'fruits', 45),
('Avocado', 'Nourishes scalp and promotes thick hair growth', 180.00, 'images/avocadohl.jpg', 'fruits', 55),
('Pineapple', 'Breaks down proteins and reduces bloating', 120.00, 'images/pineapplehl.jpg', 'fruits', 75),
('Cherries', 'Regulates sleep cycles naturally', 300.00, 'images/cherrieshl.jpg', 'fruits', 40);

-- Fruit Category Navigation Products (IDs 42-50)
INSERT INTO product (name, description, price, image_url, category, stock) VALUES
-- Fruit & Nut Clusters
('Almond-Cranberry Crunch', 'Crunchy almonds mixed with sweet-tart cranberries and honey', 280.00, 'images/CASTLE101 ⚜️ Nuts Dry Fruits 🌰🥜.jpg', 'dry-fruits', 60),
('Fig-Walnut Power Clusters', 'Energy-packed clusters with figs, walnuts, and natural sweeteners', 320.00, 'images/Fig-Walnut .jpg', 'dry-fruits', 45),
('Cashew-Date Delight', 'Buttery cashews paired with sticky-sweet dates and cinnamon', 350.00, 'images/Nutritious Cashew Delight With Bowl.jpg', 'dry-fruits', 50),

-- Fruit-Filled Chocolates
('Orange Peel Truffle', 'Dark chocolate truffles filled with candied orange peel', 450.00, 'images/Zesty Orange Creamsicle Truffles!.jpg', 'candy', 40),
('Strawberry Lava Bombs', 'White chocolate shells with strawberry jelly center', 520.00, 'images/Strawberries and Cream Cocoa Bomb Recipe.jpg', 'candy', 35),
('Blueberry Bonbons', 'Milk chocolate bonbons with dried blueberry filling', 480.00, 'images/Blueberry Bonbons.jpg', 'candy', 42),

-- Tropical Trail Mix
('Mango-Coconut Trail', 'Dried mango pieces with coconut flakes and pumpkin seeds', 380.00, 'images/Mango-Coconut Trail.jpg', 'dry-fruits', 55),
('Pineapple Paradise Mix', 'Dried pineapple with granola, sunflower seeds, and coconut', 320.00, 'images/Pineapple Paradise Mix.jpg', 'dry-fruits', 65),
('Tropical Energy Blend', 'Mixed tropical fruits with chia seeds and coconut chips', 420.00, 'images/Tropical Energy Blend.jpg', 'dry-fruits', 48);

-- ===========================================
-- STEP 3: Verify Setup
-- ===========================================

-- Check total products
SELECT 'Total Products' as info, COUNT(*) as count FROM product;

-- Check by category
SELECT category, COUNT(*) as count FROM product GROUP BY category;

-- Check all products with IDs
SELECT id, name, price, category FROM product ORDER BY id;

-- Check fruits only
SELECT id, name, price FROM product WHERE category = 'fruits' ORDER BY id;

-- Check juices only
SELECT id, name, price FROM product WHERE category = 'juice' ORDER BY id;

-- Check dry-fruits only
SELECT id, name, price FROM product WHERE category = 'dry-fruits' ORDER BY id;

-- Check candy only
SELECT id, name, price FROM product WHERE category = 'candy' ORDER BY id; 