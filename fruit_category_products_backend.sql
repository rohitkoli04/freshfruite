-- Fruit Category Navigation Products for Backend Database
-- Run this SQL script to add all fruit category products to your product table

-- Insert Fruit Category Products (IDs 42-50)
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

-- Verify the fruit category products were added
SELECT id, name, price, category FROM product WHERE id >= 42 AND id <= 50 ORDER BY id; 