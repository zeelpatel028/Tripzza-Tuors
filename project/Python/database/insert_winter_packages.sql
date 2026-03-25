-- Insert Winter Special Packages
-- Domestic 1: Shimla-Manali
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active)
VALUES (
    258,
    'Shimla-Manali Winter Delights', 
    'Shimla', 
    5, 4, 
    15000.00, 
    'Winter Special', 
    'Domestic', 
    'Experience the magic of the Himalayas in winter. Visit Mall Road, Jakhoo Temple in Shimla, and enjoy snow activities in Solang Valley, Manali. Perfect for budget-conscious travelers seeking a snowy escape.', 
    3, 
    'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=1000&auto=format&fit=crop', 
    TRUE
);

-- Domestic 2: Gulmarg
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active)
VALUES (
    259,
    'Gulmarg Snow Paradise', 
    'Gulmarg', 
    4, 3, 
    45000.00, 
    'Winter Special', 
    'Domestic', 
    'A luxury winter getaway to the heart of Kashmir. Enjoy world-class skiing, the famous Gondola ride, and stay in premium wooden cottages. Ideal for couples and luxury seekers.', 
    5, 
    'https://images.unsplash.com/photo-1548678967-f1fa5d9328da?q=80&w=1000&auto=format&fit=crop', 
    TRUE
);

-- International 1: Swiss Alps
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active)
VALUES (
    260,
    'Swiss Alps Winter Wonderland', 
    'Zermatt', 
    7, 6, 
    180000.00, 
    'Winter Special', 
    'International', 
    'The ultimate winter experience in the Swiss Alps. Stay in Zermatt at the foot of the Matterhorn. Includes luxury train rides, premium mountain resorts, and gourmet dining experiences.', 
    5, 
    'https://images.unsplash.com/photo-1502904550040-7534597429ae?q=80&w=1000&auto=format&fit=crop', 
    TRUE
);

-- International 2: Hokkaido
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active)
VALUES (
    261,
    'Hokkaido Japan Snow Festival', 
    'Sapporo', 
    6, 5, 
    120000.00, 
    'Winter Special', 
    'International', 
    'Witness the world-famous Sapporo Snow Festival. Explore giant ice sculptures, enjoy authentic Japanese ramen in a winter setting, and relax in traditional onsens (hot springs).', 
    4, 
    'https://images.unsplash.com/photo-1549110660-84223f038827?q=80&w=1000&auto=format&fit=crop', 
    TRUE
);

-- =========================================================================
-- WINTER SPECIAL HOTELS
-- =========================================================================
INSERT INTO public.hotel (p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(258, 'Snow Valley Resorts Shimla', 'Shimla', 3, 20, 'Premium Room', 'Breakfast & Meal', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 4500.00),
(259, 'The Khyber Himalayan Resort & Spa', 'Gulmarg', 5, 10, 'Luxury Balcony Room', 'Gourmet Full Board', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 15000.00),
(260, 'Grand Hotel Zermatterhof', 'Zermatt', 5, 8, 'Matterhorn View Suite', 'Luxury Swiss Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 45000.00),
(261, 'The Ritz-Carlton, Nikko (Hokkaido Branch)', 'Sapporo', 5, 12, 'Traditional Tatami Suite', 'Authentic Kaiseki Dining', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 31000.00);

-- =========================================================================
-- WINTER SPECIAL ACTIVITIES
-- =========================================================================
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Gulmarg Gondola Ride', 'Experience one of the highest cable cars in the world with breathtaking snow views.', 'Gulmarg', 'Kongdoori Mountain', '09:00:00', '16:00:00', '2 Hours', 1500.00, 'https://images.unsplash.com/photo-1548678967-f1fa5d9328da?q=80&w=1000&auto=format&fit=crop'),
('Zermatt Skiing Adventure', 'World-class skiing on the slopes of the Matterhorn glacier paradise.', 'Zermatt', 'Klein Matterhorn', '08:00:00', '16:00:00', 'Full Day', 8500.00, 'https://images.unsplash.com/photo-1502904550040-7534597429ae?q=80&w=1000&auto=format&fit=crop'),
('Sapporo Snow Festival Tour', 'Guided walk through the spectacular ice sculptures of Odori Park.', 'Sapporo', 'Odori Park', '10:00:00', '18:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1549110660-84223f038827?q=80&w=1000&auto=format&fit=crop'),
('Solang Valley Snow Tubing', 'Thrill-seeking snow tubing and zorbing in the winter playground of Manali.', 'Manali', 'Solang Valley', '10:30:00', '15:30:00', '2 Hours', 1200.00, 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- WINTER SPECIAL FAMOUS PLACES
-- =========================================================================
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('The Matterhorn', 'Zermatt', 'Iconic pyramid-shaped mountain peak, symbolic of the Swiss Alps.', 'Nature/Mountain', 'Swiss Alps', 'https://images.unsplash.com/photo-1502904550040-7534597429ae?q=80&w=1000&auto=format&fit=crop'),
('Odori Park', 'Sapporo', 'The central park of Sapporo and the main venue for the world-famous Snow Festival.', 'City/Park', 'Sapporo Centre', 'https://images.unsplash.com/photo-1549110660-84223f038827?q=80&w=1000&auto=format&fit=crop'),
('Apharwat Peak', 'Gulmarg', 'A majestic mountain peak accessible by Gondola, offering panoramic views of the Himalayas.', 'Nature/Snow', 'Gulmarg Range', 'https://images.unsplash.com/photo-1548678967-f1fa5d9328da?q=80&w=1000&auto=format&fit=crop'),
('Mall Road Shimla', 'Shimla', 'The beating heart of Shimla, famously bustling with shops, cafes, and winter charm.', 'City/Walkway', 'Shimla Town', 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=1000&auto=format&fit=crop');
