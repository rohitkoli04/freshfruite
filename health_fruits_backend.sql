-- Health Section Fruits for Backend Database
-- Run this SQL script to add all health section fruits to your product table

-- Insert Health Section Fruits (IDs 33-41)
INSERT INTO product (name, description, price, image_url, category, stock) VALUES
-- Health Section Specific Fruits
('Kiwi', 'Repairs damaged tissues and boosts collagen production', 150.00, 'images/kiwihe.jpg', 'fruits', 70),
('Watermelon', 'Low-calorie hydration that satisfies sweet cravings', 60.00, 'images/watermelonhe.jpg', 'fruits', 120),
('Grapefruit', 'Boosts metabolism and reduces appetite naturally', 100.00, 'images/grapefruithl.jpg', 'fruits', 65),
('Orange', 'Stimulates white blood cells to fight infections', 70.00, 'images/orangehl.jpg', 'fruits', 110),
('Guava', 'Contains 4x more vitamin C than oranges', 85.00, 'images/Guavahl.jpg', 'fruits', 80),
('Pomegranate', 'Boosts immunity while fighting inflammation', 200.00, 'images/pomegranatefhl.jpg', 'fruits', 45),
('Avocado', 'Nourishes scalp and promotes thick hair growth', 180.00, 'images/avocadohl.jpg', 'fruits', 55),
('Pineapple', 'Breaks down proteins and reduces bloating', 120.00, 'images/pineapplehl.jpg', 'fruits', 75),
('Cherries', 'Regulates sleep cycles naturally', 300.00, 'images/cherrieshl.jpg', 'fruits', 40);

-- Verify the health fruits were added
SELECT id, name, price, category FROM product WHERE id >= 33 AND id <= 41 ORDER BY id; 