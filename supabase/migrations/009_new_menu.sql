-- ============================================================
-- Migration 009: New Chef Cafe Menu
-- Run in Supabase SQL Editor
-- ============================================================

-- 1. Add new enum values to item_category
DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'sandwiches';
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'burgers';
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'maggi';
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'juices';
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'milkshakes';
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'rolls';
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'snacks_refreshers';
EXCEPTION WHEN duplicate_object THEN null; END $$;

DO $$ BEGIN
  ALTER TYPE item_category ADD VALUE IF NOT EXISTS 'fruits';
EXCEPTION WHEN duplicate_object THEN null; END $$;

-- 2. Hide old items so they don't appear on the menu.
--    We cannot DELETE them because order_items rows still reference them (FK constraint).
--    Setting is_available = false keeps history intact.
UPDATE menu_items SET is_available = false, current_stock = 0;

-- 3. Insert new Chef Cafe menu items (prices in paise, stock cap = 100 default)
INSERT INTO menu_items (name, description, price, category, daily_stock_cap, current_stock, is_available) VALUES

-- SANDWICHES
('Veg Sandwich',            NULL, 4000,  'sandwiches', 100, 100, true),
('Veg Corn Sandwich',       NULL, 5000,  'sandwiches', 100, 100, true),
('Veg Paneer Sandwich',     NULL, 6000,  'sandwiches', 100, 100, true),
('Egg Sandwich',            NULL, 5000,  'sandwiches', 100, 100, true),
('Chicken Sandwich',        NULL, 6500,  'sandwiches', 100, 100, true),
('Chicken Cheese',          NULL, 8000,  'sandwiches', 100, 100, true),
('Paneer Cheese',           NULL, 7500,  'sandwiches', 100, 100, true),
('Double Omelette Sand.',   NULL, 7500,  'sandwiches', 100, 100, true),
('Aloo Masala Sandwich',    NULL, 4000,  'sandwiches', 100, 100, true),
('Sweet Corn Sandwich',     NULL, 5000,  'sandwiches', 100, 100, true),
('Egg Cheese Sandwich',     NULL, 6500,  'sandwiches', 100, 100, true),
('Chilli Chicken Sand.',    NULL, 7000,  'sandwiches', 100, 100, true),
('Chilli Cheese',           NULL, 5500,  'sandwiches', 100, 100, true),

-- BURGERS
('Veg Patty Burger',        NULL, 6000,  'burgers', 100, 100, true),
('Veg Patty Cheese',        NULL, 7500,  'burgers', 100, 100, true),
('Chicken Patty Burger',    NULL, 7000,  'burgers', 100, 100, true),
('Chicken Cheese Burger',   NULL, 8500,  'burgers', 100, 100, true),

-- MAGGI
('Veg Maggi',               NULL, 4000,  'maggi', 100, 100, true),
('Egg Cheese Maggi',        NULL, 6500,  'maggi', 100, 100, true),
('Egg Maggi',               NULL, 5000,  'maggi', 100, 100, true),
('Chicken Maggi',           NULL, 6000,  'maggi', 100, 100, true),
('Paneer Cheese Maggi',     NULL, 7500,  'maggi', 100, 100, true),
('Cheese Maggi',            NULL, 5500,  'maggi', 100, 100, true),

-- FRESH JUICE
('Moosambi Juice',          NULL, 5000,  'juices', 100, 100, true),
('Watermelon Juice',        NULL, 5000,  'juices', 100, 100, true),
('Pineapple Juice',         NULL, 5000,  'juices', 100, 100, true),
('Musk Melon Juice',        NULL, 5000,  'juices', 100, 100, true),
('Papaya Juice',            NULL, 5000,  'juices', 100, 100, true),

-- MILKSHAKES
('Banana Milkshake',        NULL, 6000,  'milkshakes', 100, 100, true),
('Oreo Shake',              NULL, 6000,  'milkshakes', 100, 100, true),
('Muskmelon Shake',         NULL, 6000,  'milkshakes', 100, 100, true),
('Cold Coffee',             NULL, 6000,  'milkshakes', 100, 100, true),
('Avocado Shake',           NULL, 8000,  'milkshakes', 100, 100, true),

-- ROLLS
('Veg Roll',                NULL, 5000,  'rolls', 100, 100, true),
('Egg Roll',                NULL, 7000,  'rolls', 100, 100, true),
('Paneer Roll',             NULL, 7000,  'rolls', 100, 100, true),
('Chicken Roll',            NULL, 8000,  'rolls', 100, 100, true),

-- SNACKS & REFRESHERS
('Double Egg Omelette',     NULL, 4000,  'snacks_refreshers', 100, 100, true),
('Bread Omelette',          NULL, 5000,  'snacks_refreshers', 100, 100, true),
('French Fries',            NULL, 7000,  'snacks_refreshers', 100, 100, true),
('Peri Peri Fries',         NULL, 8000,  'snacks_refreshers', 100, 100, true),
('Chicken Nuggets (4 pcs)', NULL, 5000,  'snacks_refreshers', 100, 100, true),

-- FRUITS
('Mixed Fruit Bowl',        NULL, 5000,  'fruits', 100, 100, true),
('Separate Fruit Bowl',     NULL, 6000,  'fruits', 100, 100, true);
