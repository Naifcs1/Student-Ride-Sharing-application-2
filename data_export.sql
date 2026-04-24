-- Data Export for Development Database
-- Run this after: npm run db:push

-- Insert Users (Drivers)
INSERT INTO users (id, email, first_name, last_name, is_verified, is_driver, vehicle_make, vehicle_model, vehicle_year, vehicle_color, vehicle_plate, driver_rating, total_rides_as_driver, username, hashed_password, is_admin) VALUES
('driver-001', 'ahmed@imamu.edu.sa', 'Ahmed', 'Al-Rashid', true, true, 'Toyota', 'Camry', '2022', 'White', 'ABC 1234', 4.80, 45, 'ahmed_driver', '$2b$10$gSyV1OgQWWoKNYEwQTcv0eM9onF6vZNrZeFexCBLPH3WcnYPZRRV6', false),
('driver-002', 'mohammad@imamu.edu.sa', 'Mohammad', 'Al-Saud', true, true, 'Honda', 'Accord', '2023', 'Silver', 'XYZ 5678', 4.90, 62, 'mohammad_driver', '$2b$10$gSyV1OgQWWoKNYEwQTcv0eM9onF6vZNrZeFexCBLPH3WcnYPZRRV6', false),
('driver-003', 'khalid@imamu.edu.sa', 'Khalid', 'Al-Nasser', true, true, 'Hyundai', 'Sonata', '2021', 'Black', 'DEF 9012', 4.70, 38, 'khalid_driver', '$2b$10$gSyV1OgQWWoKNYEwQTcv0eM9onF6vZNrZeFexCBLPH3WcnYPZRRV6', false),
('driver-004', 'omar@imamu.edu.sa', 'Omar', 'Al-Farsi', true, true, 'Nissan', 'Altima', '2022', 'Blue', 'GHI 3456', 4.60, 29, 'omar_driver', '$2b$10$gSyV1OgQWWoKNYEwQTcv0eM9onF6vZNrZeFexCBLPH3WcnYPZRRV6', false),
('driver-005', 'yusuf@imamu.edu.sa', 'Yusuf', 'Al-Jabri', true, true, 'Kia', 'K5', '2023', 'Gray', 'JKL 7890', 4.85, 51, 'yusuf_driver', '$2b$10$gSyV1OgQWWoKNYEwQTcv0eM9onF6vZNrZeFexCBLPH3WcnYPZRRV6', false);

-- Insert Your Account (Admin)
INSERT INTO users (id, email, first_name, last_name, is_verified, is_driver, vehicle_make, vehicle_model, vehicle_year, vehicle_color, vehicle_plate, username, hashed_password, is_admin) VALUES
('262153d7-2896-43a6-bb19-3d9f37d1f516', 'whitbeardznb@gmail.com', 'Ahmad', 'A', false, true, 'Toyat', 'camry', '2020', 'silver', 'abc1111', 'Ahmad', '$2b$10$Syz3yaUrA2fdLr5fd2XWm.4y5XVK..zYlKqSa/C2Px2EQ4Ohe7Pam', true);

-- Insert Rides from Main Campus
INSERT INTO rides (id, driver_id, origin, destination, departure_time, available_seats, price_per_seat, status, notes, origin_lat, origin_lng, destination_lat, destination_lng) VALUES
('ride-001', 'driver-001', 'Main Campus', 'North Campus', '2025-12-10 10:00:00', 3, 5.00, 'active', 'Morning class run, AC available', 24.8108, 46.7002, 24.8250, 46.7100),
('ride-002', 'driver-002', 'Main Campus', 'North Campus', '2025-12-10 12:00:00', 4, 4.50, 'active', 'Comfortable ride', 24.8108, 46.7002, 24.8250, 46.7100),
('ride-003', 'driver-003', 'Main Campus', 'North Campus', '2025-12-11 11:00:00', 2, 5.50, 'active', 'Direct route', 24.8108, 46.7002, 24.8250, 46.7100),
('ride-004', 'driver-004', 'Main Campus', 'Library', '2025-12-10 09:00:00', 4, 3.00, 'active', 'Quick trip', 24.8108, 46.7002, 24.8080, 46.7020),
('ride-005', 'driver-005', 'Main Campus', 'Library', '2025-12-10 16:00:00', 3, 3.50, 'active', 'Afternoon study session', 24.8108, 46.7002, 24.8080, 46.7020),
('ride-006', 'driver-001', 'Main Campus', 'Library', '2025-12-12 13:00:00', 4, 3.00, 'active', 'Daily commute', 24.8108, 46.7002, 24.8080, 46.7020),
('ride-007', 'driver-002', 'Main Campus', 'Student Union', '2025-12-10 14:00:00', 4, 3.50, 'active', 'Lunch break ride', 24.8108, 46.7002, 24.8095, 46.7015),
('ride-008', 'driver-003', 'Main Campus', 'Student Union', '2025-12-11 15:00:00', 3, 4.00, 'active', 'Event pickup', 24.8108, 46.7002, 24.8095, 46.7015),
('ride-009', 'driver-004', 'Main Campus', 'Sports Complex', '2025-12-10 18:00:00', 2, 5.00, 'active', 'Evening game', 24.8108, 46.7002, 24.8150, 46.7080),
('ride-010', 'driver-005', 'Main Campus', 'Sports Complex', '2025-12-11 19:00:00', 3, 5.50, 'active', 'Football practice', 24.8108, 46.7002, 24.8150, 46.7080),
('ride-011', 'driver-001', 'Main Campus', 'Sports Complex', '2025-12-12 20:00:00', 2, 6.50, 'active', 'Late workout', 24.8108, 46.7002, 24.8150, 46.7080),
('ride-012', 'driver-002', 'Main Campus', 'Engineering Building', '2025-12-10 10:00:00', 4, 4.00, 'active', 'Lab session', 24.8108, 46.7002, 24.8120, 46.7030),
('ride-013', 'driver-003', 'Main Campus', 'Engineering Building', '2025-12-11 11:00:00', 3, 4.50, 'active', 'Project meeting', 24.8108, 46.7002, 24.8120, 46.7030),
('ride-014', 'driver-004', 'Main Campus', 'Science Hall', '2025-12-10 12:00:00', 4, 4.00, 'active', 'Chemistry class', 24.8108, 46.7002, 24.8100, 46.7040),
('ride-015', 'driver-005', 'Main Campus', 'Science Hall', '2025-12-11 13:00:00', 3, 4.50, 'active', 'Biology lab', 24.8108, 46.7002, 24.8100, 46.7040),
('ride-016', 'driver-001', 'Main Campus', 'Downtown', '2025-12-10 17:00:00', 4, 15.00, 'active', 'Shopping trip', 24.8108, 46.7002, 24.7500, 46.6800),
('ride-017', 'driver-002', 'Main Campus', 'Downtown', '2025-12-11 16:00:00', 3, 14.00, 'active', 'Weekend outing', 24.8108, 46.7002, 24.7500, 46.6800),
('ride-018', 'driver-003', 'Main Campus', 'Downtown', '2025-12-12 18:00:00', 4, 15.50, 'active', 'Dinner plans', 24.8108, 46.7002, 24.7500, 46.6800),
('ride-019', 'driver-004', 'Main Campus', 'Airport', '2025-12-10 07:00:00', 3, 45.00, 'active', 'Early flight pickup', 24.8108, 46.7002, 24.9600, 46.6988),
('ride-020', 'driver-005', 'Main Campus', 'Airport', '2025-12-11 08:00:00', 4, 40.00, 'active', 'Airport shuttle', 24.8108, 46.7002, 24.9600, 46.6988),
('ride-021', 'driver-001', 'Main Campus', 'Airport', '2025-12-12 06:00:00', 2, 50.00, 'active', 'Premium airport service', 24.8108, 46.7002, 24.9600, 46.6988),
('ride-022', 'driver-002', 'Main Campus', 'Shopping Mall', '2025-12-10 19:00:00', 4, 12.00, 'active', 'Mall trip', 24.8108, 46.7002, 24.7800, 46.7200),
('ride-023', 'driver-003', 'Main Campus', 'Shopping Mall', '2025-12-11 20:00:00', 3, 11.00, 'active', 'Evening shopping', 24.8108, 46.7002, 24.7800, 46.7200),
('ride-024', 'driver-004', 'Main Campus', 'Train Station', '2025-12-10 08:00:00', 4, 18.00, 'active', 'Morning train', 24.8108, 46.7002, 24.6800, 46.6850),
('ride-025', 'driver-005', 'Main Campus', 'Train Station', '2025-12-11 09:00:00', 3, 20.00, 'active', 'Station pickup', 24.8108, 46.7002, 24.6800, 46.6850),
('ride-026', 'driver-001', 'Main Campus', 'Arts Center', '2025-12-10 14:00:00', 4, 6.00, 'active', 'Art exhibition', 24.8108, 46.7002, 24.8000, 46.7080),
('ride-027', 'driver-002', 'Main Campus', 'Arts Center', '2025-12-11 15:00:00', 3, 6.50, 'active', 'Music event', 24.8108, 46.7002, 24.8000, 46.7080),
('ride-028', 'driver-003', 'Main Campus', 'North Campus', '2025-12-12 10:00:00', 4, 5.00, 'active', 'Class commute', 24.8108, 46.7002, 24.8250, 46.7100),
('ride-029', 'driver-004', 'Main Campus', 'Library', '2025-12-12 11:00:00', 3, 3.50, 'active', 'Study group', 24.8108, 46.7002, 24.8080, 46.7020),
('ride-030', 'driver-005', 'Main Campus', 'Student Union', '2025-12-12 12:00:00', 4, 4.00, 'active', 'Lunch meeting', 24.8108, 46.7002, 24.8095, 46.7015);

-- Insert Support Tickets
INSERT INTO support_tickets (id, user_id, subject, category, description, status, priority) VALUES
('ticket-001', '262153d7-2896-43a6-bb19-3d9f37d1f516', 'Payment Issue', 'payment', 'My payment did not go through but I was charged', 'open', 'high'),
('ticket-002', '262153d7-2896-43a6-bb19-3d9f37d1f516', 'Driver Not Showing', 'booking', 'The driver did not arrive at the pickup location', 'open', 'medium'),
('ticket-003', '262153d7-2896-43a6-bb19-3d9f37d1f516', 'App Question', 'general', 'How do I become a verified driver?', 'open', 'low');

-- Insert FAQs
INSERT INTO faqs (id, question, answer, category, "order", is_published) VALUES
('faq-001', 'How do I book a ride?', 'Go to Find Rides, select a ride that matches your destination, and click Book. You can pay via the app using Stripe.', 'booking', 1, true),
('faq-002', 'How do I become a driver?', 'Go to your Profile page, enable Driver Mode, and fill in your vehicle information. Your profile will be reviewed before you can offer rides.', 'driver', 2, true),
('faq-003', 'What payment methods are accepted?', 'We accept all major credit/debit cards through Stripe. Payments are processed securely.', 'payment', 3, true),
('faq-004', 'How do I cancel a booking?', 'Go to My Rides, find your booking, and click Cancel. Cancellation policies may apply depending on how close to departure time.', 'booking', 4, true),
('faq-005', 'Is my data secure?', 'Yes, we use industry-standard encryption and never share your personal data with third parties.', 'general', 5, true);
