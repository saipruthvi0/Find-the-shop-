-- Seed data for local development
-- Bengaluru hyperlocal market simulation

-- Users
INSERT OR IGNORE INTO users (id, phone, name, email, user_type) VALUES
  (1, '+919876543210', 'Priya Sharma', 'priya@example.com', 'buyer'),
  (2, '+919876543211', 'Rajan Kumar', 'rajan@example.com', 'seller'),
  (3, '+919876543212', 'Suresh Nair', 'suresh@example.com', 'seller'),
  (4, '+919876543213', 'Meena Patel', 'meena@example.com', 'both'),
  (5, '+919876543214', 'Arjun Reddy', 'arjun@example.com', 'buyer'),
  (6, '+919876543215', 'Lakshmi Devi', 'lakshmi@example.com', 'seller'),
  (7, '+919876543216', 'Demo User', 'demo@example.com', 'both');

-- Seller profiles
INSERT OR IGNORE INTO seller_profiles (id, user_id, shop_name, seller_type, description, category, address, area, lat, lng, shop_photo_url, operating_hours, is_verified, avg_rating, total_reviews) VALUES
  (1, 2, 'Rajan Stationery', 'shop', 'Premium stationery shop with wide range of pens, notebooks and art supplies', 'stationery', 'No. 45, 4th Cross, Indiranagar', 'Indiranagar', 12.9716, 77.6412, NULL, '{"mon":"9-21","tue":"9-21","wed":"9-21","thu":"9-21","fri":"9-21","sat":"9-21","sun":"10-18"}', 1, 4.3, 47),
  (2, 3, 'Suresh Home Store', 'home_seller', 'Bulk stationery and office supplies at wholesale prices', 'stationery', NULL, 'Koramangala', 12.9352, 77.6245, NULL, NULL, 1, 4.7, 23),
  (3, 4, 'Meena General Store', 'shop', 'Your neighbourhood grocery and daily needs store', 'grocery', '12, 1st Main, Jayanagar', 'Jayanagar', 12.9250, 77.5938, NULL, '{"mon":"8-22","tue":"8-22","wed":"8-22","thu":"8-22","fri":"8-22","sat":"8-22","sun":"9-21"}', 1, 4.5, 89),
  (4, 6, 'Lakshmi Medical & Pharmacy', 'shop', 'All medicines and health products available 24/7', 'pharmacy', 'Ground Floor, MG Road Metro Complex', 'MG Road', 12.9747, 77.6076, NULL, '{"mon":"0-24","tue":"0-24","wed":"0-24","thu":"0-24","fri":"0-24","sat":"0-24","sun":"0-24"}', 1, 4.6, 156),
  (5, 7, 'Demo Seller Shop', 'shop', 'Demo seller for testing all features', 'stationery', 'Demo Street, Koramangala', 'Koramangala', 12.9352, 77.6250, NULL, '{"mon":"9-21","tue":"9-21","wed":"9-21","thu":"9-21","fri":"9-21","sat":"9-21","sun":"10-18"}', 1, 4.8, 12);

-- Products
INSERT OR IGNORE INTO products (id, seller_id, name, description, category, price, quantity, unit, is_available, delivery_available, delivery_charge, delivery_time_mins) VALUES
  -- Rajan Stationery
  (1,  1, 'Parker Vector Ballpoint Pen', 'Classic Parker Vector pen, blue ink, medium nib. Smooth writing experience.', 'stationery', 85.00, 24, 'piece', 1, 1, 20.00, 30),
  (2,  1, 'Parker Jotter Gel Pen', 'Parker Jotter with premium gel ink, black, smear-resistant.', 'stationery', 120.00, 12, 'piece', 1, 1, 20.00, 30),
  (3,  1, 'Classmate A4 Notebook 200 Pages', 'Single line, premium quality paper, stiff cover.', 'stationery', 65.00, 50, 'piece', 1, 1, 15.00, 45),
  (4,  1, 'Camlin Geometry Box', 'Full set compass box with all tools for school and college.', 'stationery', 95.00, 18, 'piece', 1, 1, 20.00, 30),
  (5,  1, 'Sticky Notes Set 5 Colors', 'Post-it style sticky notes, 400 sheets, assorted colors.', 'stationery', 55.00, 30, 'piece', 1, 0, 0, 0),
  -- Suresh Home Store
  (6,  2, 'Parker Vector Ballpoint Pen', 'Genuine Parker Vector pen, blue ink. Bought in bulk directly from distributor.', 'stationery', 75.00, 48, 'piece', 1, 1, 10.00, 45),
  (7,  2, 'Reynolds 045 Pen Box of 20', 'Bulk pack of 20 Reynolds pens, blue and black mixed.', 'stationery', 180.00, 10, 'pack', 1, 1, 15.00, 60),
  (8,  2, 'Faber-Castell Drawing Pencils Set', 'HB, 2B, 4B, 6B set in tin box. Perfect for artists.', 'stationery', 220.00, 8, 'piece', 1, 0, 0, 0),
  (9,  2, 'Parker Quink Ink Refill Blue', 'Original Parker Quink ink refill bottle 57ml, washable blue.', 'stationery', 145.00, 15, 'piece', 1, 1, 10.00, 60),
  -- Meena General Store
  (10, 3, 'Parle-G Biscuits 800g', 'Family pack Parle-G glucose biscuits', 'grocery', 45.00, 100, 'pack', 1, 1, 10.00, 20),
  (11, 3, 'Tata Salt 1kg', 'Tata iodised salt', 'grocery', 28.00, 60, 'kg', 1, 1, 10.00, 20),
  (12, 3, 'Amul Butter 500g', 'Amul pasteurized butter', 'grocery', 260.00, 20, 'piece', 1, 1, 15.00, 25),
  (13, 3, 'Dettol Handwash 250ml', 'Dettol original liquid handwash', 'grocery', 95.00, 35, 'piece', 1, 1, 10.00, 20),
  -- Lakshmi Pharmacy
  (14, 4, 'Dolo 650 Tablet Strip', 'Paracetamol 650mg, strip of 15 tablets', 'pharmacy', 30.00, 200, 'strip', 1, 1, 20.00, 15),
  (15, 4, 'Crocin Advance 500mg', 'Fast relief paracetamol tablets strip of 15', 'pharmacy', 26.00, 150, 'strip', 1, 1, 20.00, 15),
  (16, 4, 'Glucon-D Original 200g', 'Instant energy glucose drink powder', 'pharmacy', 85.00, 40, 'piece', 1, 1, 20.00, 20),
  -- Demo Seller
  (17, 5, 'Parker Vector Ballpoint Pen', 'Demo product — Parker Vector pen blue ink', 'stationery', 80.00, 30, 'piece', 1, 1, 15.00, 30),
  (18, 5, 'Classmate Notebook 100 Pages', 'Demo product — lined notebook A5 size', 'stationery', 40.00, 50, 'piece', 1, 1, 10.00, 30);

-- Sample orders
INSERT OR IGNORE INTO orders (id, buyer_id, seller_id, product_id, quantity, total_amount, delivery_charge, order_type, status, payment_method, payment_status, delivery_address) VALUES
  (1, 1, 1, 1, 1, 105.00, 20.00, 'delivery', 'delivered', 'upi', 'paid', '42, 5th Cross, Indiranagar, Bengaluru'),
  (2, 1, 2, 6, 2, 160.00, 10.00, 'delivery', 'completed', 'upi', 'paid', '42, 5th Cross, Indiranagar, Bengaluru'),
  (3, 5, 1, 3, 1, 80.00, 15.00, 'delivery', 'dispatched', 'cod', 'pending', '14, 2nd Block, Koramangala, Bengaluru');

-- Sample reviews
INSERT OR IGNORE INTO reviews (order_id, buyer_id, seller_id, rating, comment) VALUES
  (1, 1, 1, 5, 'Excellent service! Pen delivered in 25 mins. Genuine product.'),
  (2, 1, 2, 4, 'Good price, delivery took a bit longer than expected but product was fine.');

-- Sample product request
INSERT OR IGNORE INTO product_requests (id, buyer_id, product_name, description, buyer_lat, buyer_lng, buyer_area, status) VALUES
  (1, 1, 'Parker Quink Ink Refill Red', 'Looking for red ink refill for Parker pen, need it urgently for art project', 12.9716, 77.6412, 'Indiranagar', 'open');

-- Sample notifications
INSERT OR IGNORE INTO notifications (user_id, title, body, type, ref_id, is_read) VALUES
  (1, 'Order Delivered!', 'Your Parker pen has been delivered. Tap to rate your experience.', 'order', 1, 0),
  (2, 'New Order Received', 'Priya Sharma ordered 1x Parker Vector Pen. Tap to accept.', 'order', 3, 0),
  (7, 'Welcome to NearBuy!', 'Your account is all set. Start listing products or search for items nearby.', 'system', NULL, 0);
