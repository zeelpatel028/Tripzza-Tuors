-- =========================================================================
-- GOA TRAVEL DATA INSERTION SCRIPT
-- =========================================================================

-- 1. PACKAGE DETAILS (8 Packages)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(1, 'Goa Sun & Sand Holiday', 'Goa', 4, 3, 8999.00, 'Holiday', 'Standard', 'A perfect 4-day escape to the vibrant beaches of North Goa. Includes sightseeing and relaxation.', 3, 'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?q=80&w=1000&auto=format&fit=crop', TRUE),
(2, 'Goa Romantic Honeymoon', 'Goa', 5, 4, 34999.00, 'Honeymoon', 'Premium', 'Experience romantic sunsets and candle-lit dinners at South Goas most secluded boutique resorts.', 5, 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?q=80&w=1000&auto=format&fit=crop', TRUE),
(3, 'Goa Adventure Thrills', 'Goa', 3, 2, 12499.00, 'Adventure', 'Standard', 'Dive into excitement with scuba diving, jet skiing, and parasailing across the Arabian Sea.', 3, 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?q=80&w=1000&auto=format&fit=crop', TRUE),
(4, 'Goa Family Heritage Tour', 'Goa', 6, 5, 22999.00, 'Family', 'Standard', 'A cultural journey through Old Goa churches, spice plantations, and the Dudhsagar Falls.', 4, 'https://images.unsplash.com/photo-1614082242765-7c98ca0f3df3?q=80&w=1000&auto=format&fit=crop', TRUE),
(5, 'Goa Ultra Luxury Retreat', 'Goa', 7, 6, 49999.00, 'Luxury', 'Luxury', 'The ultimate opulent stay in a private pool villa with 5-star personalized service and dining.', 5, 'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?q=80&w=1000&auto=format&fit=crop', TRUE),
(6, 'Goa Budget Weekend Trip', 'Goa', 3, 2, 4999.00, 'Holiday', 'Budget', 'An affordable weekend getaway exploring the night markets and beach shacks of Calangute.', 2, 'https://images.unsplash.com/photo-1515238152791-8216bfdf89a7?q=80&w=1000&auto=format&fit=crop', TRUE),
(7, 'South Goa Serenity', 'Goa', 5, 4, 18999.00, 'Holiday', 'Premium', 'Escape the crowds and enjoy the peace and tranquility of South Goas pristine white sand beaches.', 4, 'https://images.unsplash.com/photo-1506461883276-594a12b11cf3?q=80&w=1000&auto=format&fit=crop', TRUE),
(8, 'Goa Monsoon Magic', 'Goa', 4, 3, 7999.00, 'Holiday', 'Budget', 'Experience Goa in its lush green glory during the monsoons with refreshing rain and scenic views.', 3, 'https://images.unsplash.com/photo-1540202404-a2f29016bb5d?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. HOTELS (At least 1 per package)
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(1, 1, 'Baga Beach Resort', 'Goa', 3, 50, 'Deluxe Room', 'Breakfast Included', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?q=80&w=1000&auto=format&fit=crop', 4500.00),
(2, 2, 'The Leela Goa', 'Goa', 5, 20, 'Ocean View Suite', 'All Inclusive', 'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?q=80&w=1000&auto=format&fit=crop', 15000.00),
(3, 3, 'Atlantis Watersports Hub', 'Goa', 3, 30, 'Standard Cozy Room', 'Breakfast Only', 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?q=80&w=1000&auto=format&fit=crop', 3000.00),
(4, 4, 'Old Goa Heritage Inn', 'Goa', 4, 15, 'King Heritage Room', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1614082242765-7c98ca0f3df3?q=80&w=1000&auto=format&fit=crop', 6000.00),
(5, 5, 'Taj Exotica Resort', 'Goa', 5, 10, 'Presidential Villa', 'Luxury Meal Plan', 'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?q=80&w=1000&auto=format&fit=crop', 25000.00),
(6, 6, 'Goa Backpackers Hostel', 'Goa', 2, 100, 'Shared Dorm/Private Room', 'Self Catering', 'https://images.unsplash.com/photo-1515238152791-8216bfdf89a7?q=80&w=1000&auto=format&fit=crop', 1500.00),
(7, 7, 'Cavelossim Beach Boutique', 'Goa', 4, 25, 'Garden View Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1506461883276-594a12b11cf3?q=80&w=1000&auto=format&fit=crop', 5500.00),
(8, 8, 'Nature Nest Goa', 'Goa', 3, 12, 'Eco-Cottage', 'Breakfast Included', 'https://images.unsplash.com/photo-1540202404-a2f29016bb5d?q=80&w=1000&auto=format&fit=crop', 4000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. ACTIVITIES (8 Activities)
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Grand Island Scuba Diving', 'Explore the underwater world of the Arabian Sea with expert guides.', 'Goa', 'Grand Island', '08:00:00', '14:00:00', '6 Hours', 3500.00, 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?q=80&w=1000&auto=format&fit=crop'),
('Calangute Parasailing', 'Fly high above the coastline and enjoy birds-eye views of the beach.', 'Goa', 'Calangute Beach', '10:00:00', '17:00:00', '15 Minutes', 1200.00, 'https://images.unsplash.com/photo-1526481280693-3bfa75ac88b1?q=80&w=1000&auto=format&fit=crop'),
('Luxury Sunset Cruise', 'Relax on a luxury yacht with music, drinks, and a stunning sunset view.', 'Goa', 'Mandovi River', '17:00:00', '19:00:00', '2 Hours', 2500.00, 'https://images.unsplash.com/photo-1516750484197-6b28d10c91ea?q=80&w=1000&auto=format&fit=crop'),
('Casino Pride Night', 'Test your luck at one of Indias premier offshore floating casinos.', 'Goa', 'Mandovi River Panjim', '20:00:00', '04:00:00', 'All Night', 3000.00, 'https://images.unsplash.com/photo-1511193311914-0346f16efe90?q=80&w=1000&auto=format&fit=crop'),
('Dolphin Spotting Trip', 'A boat ride into the deep sea to spot playful dolphins in their natural habitat.', 'Goa', 'Sinquerim Beach', '07:30:00', '09:30:00', '2 Hours', 800.00, 'https://images.unsplash.com/photo-1526481280693-3bfa75ac88b1?q=80&w=1000&auto=format&fit=crop'),
('Dudhsagar Trek & Jeep Safari', 'An adventurous trip to the magnificent four-tiered waterfall.', 'Goa', 'Molem National Park', '06:00:00', '17:00:00', '11 Hours', 2800.00, 'https://images.unsplash.com/photo-1589136140057-a8323946e1cc?q=80&w=1000&auto=format&fit=crop'),
('South Goa Heritage Cycle Tour', 'Explore the scenic villages and churches of South Goa on a bicycle.', 'Goa', 'Margao', '07:00:00', '11:00:00', '4 Hours', 1500.00, 'https://images.unsplash.com/photo-1506461883276-594a12b11cf3?q=80&w=1000&auto=format&fit=crop'),
('Spice Plantation Tour & Lunch', 'Visit a traditional spice farm and enjoy a local Goan buffet lunch.', 'Goa', 'Ponda', '11:00:00', '15:00:00', '4 Hours', 1200.00, 'https://images.unsplash.com/photo-1540202404-a2f29016bb5d?q=80&w=1000&auto=format&fit=crop');

-- 4. TOURE_CITY_PLACES (Famous Places)
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Baga Beach', 'Goa', 'Famous for its nightlife, shacks, and vibrant atmosphere. A hotspot for tourists.', 'Beach', 'North Goa', 'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?q=80&w=1000&auto=format&fit=crop'),
('Calangute Beach', 'Goa', 'Known as the Queen of Beaches, offering a long coastline with many activities.', 'Beach', 'North Goa', 'https://images.unsplash.com/photo-1515238152791-8216bfdf89a7?q=80&w=1000&auto=format&fit=crop'),
('Fort Aguada', 'Goa', 'A well-preserved 17th-century Portuguese fort and lighthouse with scenic views.', 'Historical', 'Candolim', 'https://images.unsplash.com/photo-1596402184320-417d7178b2cd?q=80&w=1000&auto=format&fit=crop'),
('Dudhsagar Waterfall', 'Goa', 'A stunning four-tiered waterfall located on the Mandovi River in Goa.', 'Nature', 'Sanguem Taluka', 'https://images.unsplash.com/photo-1589136140057-a8323946e1cc?q=80&w=1000&auto=format&fit=crop'),
('Anjuna Beach', 'Goa', 'Famous for its rocky outcrops and the weekly flea market where you find everything.', 'Beach', 'Anjuna', 'https://images.unsplash.com/photo-1506461883276-594a12b11cf3?q=80&w=1000&auto=format&fit=crop'),
('Basilica of Bom Jesus', 'Goa', 'A UNESCO World Heritage site known for its baroque architecture and history.', 'Historical', 'Old Goa', 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- DELHI TRAVEL DATA INSERTION SCRIPT
-- =========================================================================

-- 1. PACKAGE DETAILS (8 Packages)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(9, 'Delhi Heritage Discovery', 'Delhi', 3, 2, 5999.00, 'Holiday', 'Budget', 'Explore the historic heart of India with visits to Red Fort, Jama Masjid, and Chandni Chowk.', 3, 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?q=80&w=1000&auto=format&fit=crop', TRUE),
(10, 'Imperial Delhi Luxury Stay', 'Delhi', 5, 4, 45999.00, 'Luxury', 'Luxury', 'Experience the grandeur of Lutyens Delhi with a stay at iconic 5-star heritage hotels.', 5, 'https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?q=80&w=1000&auto=format&fit=crop', TRUE),
(11, 'Delhi Capital Honeymoon', 'Delhi', 4, 3, 29999.00, 'Honeymoon', 'Premium', 'Romantic evening walks at Lodhi Gardens and private fine-dining experiences in the capital.', 5, 'https://images.unsplash.com/photo-1542704126-5011a8a467c6?q=80&w=1000&auto=format&fit=crop', TRUE),
(12, 'Delhi Urban Adventure', 'Delhi', 2, 1, 6499.00, 'Adventure', 'Standard', 'A fast-paced urban exploration of Delhi s street art, hidden cafes, and vibrant markets.', 3, 'https://images.unsplash.com/photo-1523544545273-b3d1f36c9f69?q=80&w=1000&auto=format&fit=crop', TRUE),
(13, 'Delhi Family Heritage', 'Delhi', 6, 5, 18999.00, 'Family', 'Standard', 'A fun and educational trip for the whole family covering museums, parks, and monuments.', 4, 'https://images.unsplash.com/photo-1587474260584-1f35a74a8b46?q=80&w=1000&auto=format&fit=crop', TRUE),
(14, 'Delhi Weekend Foodie Trail', 'Delhi', 3, 2, 7999.00, 'Holiday', 'Budget', 'Taste the legendary street food of Old Delhi and the modern culinary delights of Cyber City.', 3, 'https://images.unsplash.com/photo-1562778612-e1e0cda9915c?q=80&w=1000&auto=format&fit=crop', TRUE),
(15, 'Spiritual Delhi Escape', 'Delhi', 4, 3, 11999.00, 'Holiday', 'Standard', 'Find peace at Lotus Temple, Akshardham, and the Hazrat Nizamuddin Dargah.', 4, 'https://images.unsplash.com/photo-1548013146-72479768bbaa?q=80&w=1000&auto=format&fit=crop', TRUE),
(16, 'Delhi Shopping Extravaganza', 'Delhi', 4, 3, 14999.00, 'Holiday', 'Premium', 'Shop at the best markets from Sarojini to Select Citywalk with comfortable city transfers.', 4, 'https://images.unsplash.com/photo-1552133457-ce1dca133c16?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. HOTELS (At least 1 per package)
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(9, 9, 'The Imperial Hotel', 'Delhi', 5, 20, 'Heritage Suite', 'Continental Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 12000.00),
(10, 10, 'The Leela Palace Delhi', 'Goa', 5, 15, 'Royal Club Room', 'All Inclusive', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 25000.00),
(11, 11, 'ITC Maurya', 'Delhi', 5, 25, 'Luxury Executive Room', 'Breakfast & Lunch', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?q=80&w=1000&auto=format&fit=crop', 18000.00),
(12, 12, 'Bloomrooms @ Link Road', 'Delhi', 3, 40, 'Standard Queen', 'Breakfast Included', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 4500.00),
(13, 13, 'Jaypee Siddharth', 'Delhi', 4, 30, 'Family Executive Suite', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 9000.00),
(14, 14, 'Radisson Blu Marina', 'Delhi', 4, 20, 'Premium Room', 'Breakfast Only', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 7000.00),
(15, 15, 'Eros Hotel', 'Delhi', 4, 18, 'Pool View Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 8500.00),
(16, 16, 'The Claridges', 'Delhi', 5, 12, 'Grand Deluxe Room', 'Breakfast & High Tea', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 14000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. ACTIVITIES (8 Activities)
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Old Delhi Food Walk', 'Savor the world-famous street food of Chandni Chowk with a guided expert.', 'Delhi', 'Old Delhi', '10:00:00', '14:00:00', '4 Hours', 1500.00, 'https://images.unsplash.com/photo-1562778612-e1e0cda9915c?q=80&w=1000&auto=format&fit=crop'),
('Qutub Minar Guided Tour', 'Explore the world s tallest brick minaret and its stunning archaeological complex.', 'Delhi', 'Mehrauli', '09:00:00', '11:00:00', '2 Hours', 800.00, 'https://images.unsplash.com/photo-1523544545273-b3d1f36c9f69?q=80&w=1000&auto=format&fit=crop'),
('Kingdom of Dreams Show', 'A spectacular evening of Indian culture, theater, and culinary arts.', 'Delhi', 'Gurugram', '18:00:00', '22:00:00', '4 Hours', 2500.00, 'https://images.unsplash.com/photo-1514525253361-bee8718a300a?q=80&w=1000&auto=format&fit=crop'),
('Segway Tour of Rajpath', 'Glide past the India Gate and Rashtrapati Bhavan on a modern Segway.', 'Delhi', 'Central Delhi', '06:30:00', '08:30:00', '2 Hours', 2000.00, 'https://images.unsplash.com/photo-1587474260584-1f35a74a8b46?q=80&w=1000&auto=format&fit=crop'),
('Akshardham Water Show', 'Witness the breathtaking musical fountain show at the stunning Akshardham Temple.', 'Delhi', 'East Delhi', '18:30:00', '20:30:00', '2 Hours', 500.00, 'https://images.unsplash.com/photo-1548013146-72479768bbaa?q=80&w=1000&auto=format&fit=crop'),
('National Museum Exploration', 'Discover Indias rich history with over 200,000 works of art.', 'Delhi', 'Janpath', '10:00:00', '17:00:00', '7 Hours', 600.00, 'https://images.unsplash.com/photo-1518998053502-53dd83b28470?q=80&w=1000&auto=format&fit=crop'),
('Dilli Haat Craft Shop', 'Shop for authentic handicrafts and textiles from all over India.', 'Delhi', 'INA', '11:00:00', '21:00:00', 'All Day', 300.00, 'https://images.unsplash.com/photo-1552133457-ce1dca133c16?q=80&w=1000&auto=format&fit=crop'),
('Cycling Tour of Lodhi Gardens', 'A refreshing morning cycle tour through the beautiful heritage park.', 'Delhi', 'Lodhi Road', '06:00:00', '09:00:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1542704126-5011a8a467c6?q=80&w=1000&auto=format&fit=crop');

-- 4. TOURE_CITY_PLACES (Famous Places)
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Red Fort', 'Delhi', 'The iconic 17th-century fort that served as the main residence of Mughal emperors.', 'Historical', 'Old Delhi', 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?q=80&w=1000&auto=format&fit=crop'),
('India Gate', 'Delhi', 'A majestic war memorial arch dedicated to the soldiers of the British Indian Army.', 'Monument', 'Central Delhi', 'https://images.unsplash.com/photo-1587474260584-1f35a74a8b46?q=80&w=1000&auto=format&fit=crop'),
('Qutub Minar', 'Delhi', 'A towering UNESCO World Heritage site and an masterpiece of Indo-Islamic architecture.', 'Historical', 'South Delhi', 'https://images.unsplash.com/photo-1523544545273-b3d1f36c9f69?q=80&w=1000&auto=format&fit=crop'),
('Lotus Temple', 'Delhi', 'A Bahai House of Worship notable for its flowerlike shape and serene atmosphere.', 'Religious', 'Kalkaji', 'https://images.unsplash.com/photo-1548013146-72479768bbaa?q=80&w=1000&auto=format&fit=crop'),
('Humayuns Tomb', 'Delhi', 'The first garden-tomb on the Indian subcontinent and inspiration for the Taj Mahal.', 'Historical', 'Nizamuddin East', 'https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?q=80&w=1000&auto=format&fit=crop'),
('Akshardham Temple', 'Delhi', 'A massive Hindu temple complex showcasing traditional Indian culture and spirituality.', 'Religious', 'East Delhi', 'https://images.unsplash.com/photo-1548013146-72479768bbaa?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- AGRA TRAVEL DATA 
-- =========================================================================

-- 1. AGRA PACKAGES (p_id 17-24)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(17, 'Taj Mahal Sunrise Experience', 'Agra', 2, 1, 4999.00, 'Holiday', 'Budget', 'Witness the breathtaking beauty of the Taj Mahal at dawn. A perfect short trip for history lovers.', 3, 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop', TRUE),
(18, 'Agra Mughal Heritage Luxury', 'Agra', 4, 3, 44999.00, 'Luxury', 'Luxury', 'Indulge in royal Mughal hospitality with a stay at the world-renowned Oberoi Amarvilas.', 5, 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', TRUE),
(19, 'Agra Romantic Palace Honeymoon', 'Agra', 3, 2, 28999.00, 'Honeymoon', 'Premium', 'A romantic getaway featuring private dinners with views of the Taj and luxury spa treatments.', 5, 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop', TRUE),
(20, 'Agra Street Food Adventure', 'Agra', 2, 1, 5499.00, 'Adventure', 'Budget', 'An adventurous walking tour through the narrow lanes of Old Agra, tasting legendary Mughlai delicies.', 3, 'https://images.unsplash.com/photo-1589118949245-7d48d5d18d48?q=80&w=1000&auto=format&fit=crop', TRUE),
(21, 'Agra Family Forts & Museums', 'Agra', 4, 3, 15999.00, 'Family', 'Standard', 'A complete educational family trip visiting Agra Fort, Itmad-ud-Daulah, and Fatehpur Sikri.', 4, 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?q=80&w=1000&auto=format&fit=crop', TRUE),
(22, 'Mughal Architecture Deep Dive', 'Agra', 5, 4, 19999.00, 'Holiday', 'Standard', 'A comprehensive tour of the hidden architectural gems of the Mughal era in and around Agra.', 4, 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop', TRUE),
(23, 'Agra Quick Weekend Gateway', 'Agra', 3, 2, 7999.00, 'Holiday', 'Budget', 'The ideal weekend break to refresh and explore the highlights of the Pink City s neighbor.', 3, 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop', TRUE),
(24, 'Agra Imperial Corporate Retreat', 'Agra', 3, 2, 32999.00, 'Luxury', 'Premium', 'Premium settings for high-end corporate meetings and leisure in the shadow of the Taj Mahal.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. AGRA HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(17, 17, 'Hotel Taj Resorts', 'Agra', 3, 30, 'Standard Front View', 'Breakfast Included', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 3500.00),
(18, 18, 'The Oberoi Amarvilas', 'Agra', 5, 10, 'Kohinoor Suite', 'All Inclusive', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 45000.00),
(19, 19, 'ITC Mughal', 'Agra', 5, 20, 'Royal Mughal Suite', 'Breakfast & Spa Credit', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?q=80&w=1000&auto=format&fit=crop', 15000.00),
(20, 20, 'The Gateway Hotel Fatehabad Road', 'Agra', 4, 25, 'Taj View Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 7000.00),
(21, 21, 'Crystal Sarovar Premiere', 'Agra', 4, 15, 'Executive Family Room', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 8500.00),
(22, 22, 'Radisson Hotel Agra', 'Agra', 4, 18, 'Deluxe City View', 'Breakfast Only', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 6000.00),
(23, 23, 'Howard Plaza-The Fern', 'Agra', 4, 22, 'Plaza Club Room', 'Breakfast Included', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 5500.00),
(24, 24, 'Jaypee Palace Hotel', 'Agra', 5, 12, 'Palace King Room', 'Full Board', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 20000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. AGRA ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Sunrise Taj Mahal Tour', 'Experience the Taj Mahal in its most beautiful light without the crowds.', 'Agra', 'Taj Mahal', '05:30:00', '08:30:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop'),
('Agra Fort Historical Walk', 'Explore the massive 16th-century Mughal fortress made of red sandstone.', 'Agra', 'Agra Fort', '09:00:00', '11:30:00', '2.5 Hours', 1000.00, 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?q=80&w=1000&auto=format&fit=crop'),
('Fatehpur Sikri Day Trip', 'Discover the abandoned Mughal capital city and its stunning monuments.', 'Agra', 'Fatehpur Sikri', '10:00:00', '16:00:00', '6 Hours', 2500.00, 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop'),
('Kalakriti Cultural Show', 'Watch the "Mohabbat-the-Taj" play depicting the legendary love story.', 'Agra', 'Kalakriti Cultural Center', '18:30:00', '20:30:00', '2 Hours', 1800.00, 'https://images.unsplash.com/photo-1514525253361-bee8718a300a?q=80&w=1000&auto=format&fit=crop'),
('Mehtab Bagh Sunset View', 'Get a perfect view of the Taj Mahal across the river during sunset.', 'Agra', 'Mehtab Bagh', '17:00:00', '18:30:00', '1.5 Hours', 500.00, 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop'),
('Old City Food Trail', 'Taste the famous Bedai & Jalebi and Petha in the bustling lanes of Agra.', 'Agra', 'Sadar Bazar', '11:00:00', '14:00:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1589118949245-7d48d5d18d48?q=80&w=1000&auto=format&fit=crop'),
('Tuk-Tuk Heritage Ride', 'A fun and local way to see the various monuments and markets of Agra.', 'Agra', 'Agra City', '08:00:00', '20:00:00', 'Hourly', 400.00, 'https://images.unsplash.com/photo-1523544545273-b3d1f36c9f69?q=80&w=1000&auto=format&fit=crop'),
('Sheroes Hangout Visit', 'Visit a cafe run by acid attack survivors for a meaningful local interaction.', 'Agra', 'Fatehabad Road', '11:00:00', '22:00:00', 'Flexible', 0.00, 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?q=80&w=1000&auto=format&fit=crop');

-- 4. AGRA FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Taj Mahal', 'Agra', 'The ultimate symbol of love and a UNESCO World Heritage site.', 'Historical', 'Dharmapuri', 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop'),
('Agra Fort', 'Agra', 'A massive Mughal-era fortress and former residence of the emperors.', 'Historical', 'Rakabganj', 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?q=80&w=1000&auto=format&fit=crop'),
('Fatehpur Sikri', 'Agra', 'The magnificent capital city of the Mughal Empire during the reign of Akbar.', 'Historical', 'Sikri', 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop'),
('Mehtab Bagh', 'Agra', 'A moonlit garden complex providing stunning rear views of the Taj Mahal.', 'Garden', 'Opposite Taj Mahal', 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop'),
('Itmad-ud-Daulah', 'Agra', 'Often called the "Baby Taj", it is a beautiful marble tomb of Mirza Ghiyas Beg.', 'Historical', 'Moti Bagh', 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?q=80&w=1000&auto=format&fit=crop'),
('Jama Masjid Agra', 'Agra', 'One of the largest mosques in India, built by Jahanara Begum, daughter of Shah Jahan.', 'Religious', 'Old City', 'https://images.unsplash.com/photo-1589118949245-7d48d5d18d48?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- JAIPUR TRAVEL DATA 
-- =========================================================================

-- 1. JAIPUR PACKAGES (p_id 25-32)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(25, 'Jaipur Royal Heritage', 'Jaipur', 3, 2, 8999.00, 'Holiday', 'Standard', 'Explore the regal history of the Pink City with guided tours of Amer Fort and Hawa Mahal.', 4, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop', TRUE),
(26, 'Pink City Romantic Escape', 'Jaipur', 4, 3, 34999.00, 'Honeymoon', 'Premium', 'Experience royal romance with private candlelight dinners in historic havelis and palace stays.', 5, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop', TRUE),
(27, 'Aravalli Hills Adventure', 'Jaipur', 3, 2, 12499.00, 'Adventure', 'Standard', 'Trek through the ancient Aravalli hills and enjoy a breathtaking sunrise balloon safari.', 3, 'https://images.unsplash.com/photo-1569429593410-b498b3fb3387?q=80&w=1000&auto=format&fit=crop', TRUE),
(28, 'Jaipur Family Fun', 'Jaipur', 5, 4, 19999.00, 'Family', 'Standard', 'A fun-filled family trip visiting the zoo, elephant villages, and the vibrant Chokhi Dhani.', 4, 'https://images.unsplash.com/photo-1614082242765-7c98ca0f3df3?q=80&w=1000&auto=format&fit=crop', TRUE),
(29, 'Amber Palace Luxury Stay', 'Jaipur', 6, 5, 48999.00, 'Luxury', 'Luxury', 'Indulge in ultimate luxury with stays at world-famous palaces and personalized royal service.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE),
(30, 'Jaipur Budget Explorer', 'Jaipur', 2, 1, 4999.00, 'Holiday', 'Budget', 'An affordable quick trip to see the highlights of Jaipur s architecture and vibrant markets.', 3, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop', TRUE),
(31, 'Cultural Jaipur Weekend', 'Jaipur', 3, 2, 9999.00, 'Holiday', 'Standard', 'Immerse yourself in Rajasthani culture with folk dances, puppet shows, and local craft workshops.', 4, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop', TRUE),
(32, 'Royal Rajasthani Experience', 'Jaipur', 4, 3, 15999.00, 'Holiday', 'Premium', 'A premium tour covering the forts, museums, and the traditional spirit of Jaipur.', 4, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. JAIPUR HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(25, 25, 'Jai Mahal Palace', 'Jaipur', 4, 20, 'Luxury Room', 'Breakfast Included', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 8000.00),
(26, 26, 'Rambagh Palace', 'Jaipur', 5, 10, 'Royal Maharaja Suite', 'All Inclusive', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 35000.00),
(27, 27, 'Samode Haveli', 'Jaipur', 3, 15, 'Haveli Deluxe Room', 'Breakfast Only', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 5000.00),
(28, 28, 'Shahpura House', 'Jaipur', 4, 20, 'Family Heritage Suite', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 7000.00),
(29, 29, 'Fairmont Jaipur', 'Jaipur', 5, 12, 'Grand Imperial Suite', 'Luxury Dining Plan', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 18000.00),
(30, 30, 'Umaid Bhawan Heritage', 'Jaipur', 3, 25, 'Standard Heritage Room', 'Breakfast Included', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 3000.00),
(31, 31, 'Trident Jaipur', 'Jaipur', 4, 30, 'Garden View Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 6000.00),
(32, 32, 'ITC Rajputana', 'Jaipur', 5, 20, 'Luxury Executive Room', 'Breakfast & High Tea', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?q=80&w=1000&auto=format&fit=crop', 12000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. JAIPUR ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Elephant Ride at Amer Fort', 'Ascend the majestic Amer Fort like royalty on a beautifully decorated elephant.', 'Jaipur', 'Amer Fort', '08:00:00', '11:00:00', '1 Hour', 2500.00, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Hot Air Balloon Safari', 'Experience a birds-eye view of Jaipurs forts and palaces at sunrise.', 'Jaipur', 'Amber Area', '06:00:00', '08:00:00', '2 Hours', 12000.00, 'https://images.unsplash.com/photo-1569429593410-b498b3fb3387?q=80&w=1000&auto=format&fit=crop'),
('Chokhi Dhani Dinner', 'Enjoy a traditional Rajasthani village experience with authentic food and folk art.', 'Jaipur', 'Tonk Road', '18:00:00', '23:00:00', '5 Hours', 1500.00, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('City Palace Photography Tour', 'Capture the stunning architecture of the City Palace with a professional photographer.', 'Jaipur', 'Pink City', '10:00:00', '13:00:00', '3 Hours', 2000.00, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Jantar Mantar Astronomy Walk', 'Learn about the ancient astronomical instruments at this UNESCO World Heritage site.', 'Jaipur', 'City Center', '11:00:00', '12:30:00', '1.5 Hours', 500.00, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Jaipur Shopping Spree', 'Explore the vibrant markets of Johari and Bapu Bazar for authentic jewelry and textiles.', 'Jaipur', 'Old City Markets', '11:00:00', '20:00:00', 'All Day', 0.00, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Cooking Class at a Haveli', 'Learn the secrets of traditional Rajasthani cuisine in a historic family home.', 'Jaipur', 'Bani Park', '16:00:00', '19:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1556910103-1c02745aae4d?q=80&w=1000&auto=format&fit=crop'),
('Cycling Tour of Pink City', 'Explore the narrow lanes and hidden gems of Jaipur on a morning cycle tour.', 'Jaipur', 'Pink City Area', '06:30:00', '09:30:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop');

-- 4. JAIPUR FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Amer Fort', 'Jaipur', 'A majestic 16th-century fortress known for its artistic Hindu-style elements.', 'Historical', 'Amer', 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Hawa Mahal', 'Jaipur', 'The famous Pink City landmark with 953 small windows known as jharokhas.', 'Historical', 'Pink City', 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('City Palace', 'Jaipur', 'A stunning complex of courtyards, gardens, and buildings in the heart of the city.', 'Historical', 'City Center', 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Jantar Mantar', 'Jaipur', 'A collection of nineteen architectural astronomical instruments built by Sawai Jai Singh II.', 'Historical', 'Central Jaipur', 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Jal Mahal', 'Jaipur', 'The beautiful Water Palace located in the middle of the Man Sagar Lake.', 'Historical', 'Amer Road', 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Nahargarh Fort', 'Jaipur', 'Located on the edge of the Aravalli Hills, offering breathtaking views of the city.', 'Historical', 'Aravalli Hills', 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- UDAIPUR TRAVEL DATA 
-- =========================================================================

-- 1. UDAIPUR PACKAGES (p_id 33-40)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(33, 'Udaipur Lakeside Romance', 'Udaipur', 4, 3, 29999.00, 'Honeymoon', 'Premium', 'Experience the Venice of the East with private boat rides on Lake Pichola and stay at palace hotels.', 5, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop', TRUE),
(34, 'City of Lakes Heritage Tour', 'Udaipur', 3, 2, 7499.00, 'Holiday', 'Budget', 'Explore the majestic City Palace and the beautiful Saheliyon-ki-Bari in this historic city.', 3, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop', TRUE),
(35, 'Udaipur Royal Luxury Retreat', 'Udaipur', 5, 4, 49999.00, 'Luxury', 'Luxury', 'Indulge in ultimate royal luxury with a stay at the Taj Lake Palace and exclusive guided tours.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE),
(36, 'Udaipur Family Splendor', 'Udaipur', 5, 4, 18999.00, 'Family', 'Standard', 'A perfect family getaway covering puppet shows, museum visits, and evening cultural performances.', 4, 'https://images.unsplash.com/photo-1614082242765-7c98ca0f3df3?q=80&w=1000&auto=format&fit=crop', TRUE),
(37, 'Aravalli Hilltop Adventure', 'Udaipur', 3, 2, 11499.00, 'Adventure', 'Standard', 'Trek to the Sajjangarh Monsoon Palace and explore the rugged countryside of Rajasthan.', 3, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop', TRUE),
(38, 'Udaipur Quick Escape', 'Udaipur', 2, 1, 5999.00, 'Holiday', 'Budget', 'A short but sweet trip to experience the highlights of Udaipur s lakes and markets.', 3, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop', TRUE),
(39, 'Cultural Udaipur Immersion', 'Udaipur', 4, 3, 14999.00, 'Holiday', 'Standard', 'Dive deep into Rajasthani culture with folk dance workshops and traditional craft tours.', 4, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop', TRUE),
(40, 'Udaipur Imperial Corporate', 'Udaipur', 3, 2, 34999.00, 'Luxury', 'Premium', 'A high-end corporate lakeside package with world-class amenities and heritage settings.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. UDAIPUR HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(33, 33, 'The Oberoi Udaivilas', 'Udaipur', 5, 12, 'Premier Lake View', 'Breakfast Included', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 40000.00),
(34, 34, 'Hotel Hilltop Palace', 'Udaipur', 3, 25, 'Standard City View', 'Breakfast Only', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 4500.00),
(35, 35, 'Taj Lake Palace', 'Udaipur', 5, 8, 'Royal Palace Suite', 'All Inclusive', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 48000.00),
(36, 36, 'Radisson Blu Udaipur', 'Udaipur', 4, 20, 'Executive Family Suite', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 9500.00),
(37, 37, 'Ramada by Wyndham', 'Udaipur', 4, 18, 'Garden View Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 7500.00),
(38, 38, 'Lake Pichola Hotel', 'Udaipur', 3, 22, 'Deluxe Lake View', 'Breakfast Included', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 5500.00),
(39, 39, 'Jagmandir Island Palace', 'Udaipur', 5, 10, 'Heritage Suite', 'Breakfast & Lunch', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?q=80&w=1000&auto=format&fit=crop', 22000.00),
(40, 40, 'The Leela Palace Udaipur', 'Udaipur', 5, 15, 'Luxury Lake Facing', 'Breakfast & High Tea', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 38000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. UDAIPUR ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Lake Pichola Boat Ride', 'A serene evening boat ride past the City Palace and Jag Mandir island.', 'Udaipur', 'City Palace Ghat', '17:00:00', '18:30:00', '1.5 Hours', 1200.00, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Bagore Ki Haveli Folk Show', 'Experience the vibrant Dharohar folk dance show in a historic haveli settings.', 'Udaipur', 'Gangaur Ghat', '19:00:00', '20:00:00', '1 Hour', 500.00, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('City Palace Guided Tour', 'Explore the massive palace complex with its stunning courtyards and museums.', 'Udaipur', 'City Center', '10:00:00', '13:00:00', '3 Hours', 1000.00, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Sajjangarh Sunset View', 'Witness a spectacular sunset over the lakes from the Monsoon Palace hilltop.', 'Udaipur', 'Bansdara Hills', '17:00:00', '18:30:00', '1.5 Hours', 400.00, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Udaipur Cooking Lesson', 'Learn the art of Rajasthani spices and cooking from a local family.', 'Udaipur', 'Old City Area', '11:00:00', '14:00:00', '3 Hours', 2000.00, 'https://images.unsplash.com/photo-1556910103-1c02745aae4d?q=80&w=1000&auto=format&fit=crop'),
('Vintage Car Museum Visit', 'See the magnificent collection of royal vintage cars belonging to the Maharana.', 'Udaipur', 'Gulab Bagh Road', '10:00:00', '17:00:00', '2 Hours', 600.00, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Cycling Tour of Fateh Sagar', 'A refreshing morning cycle ride around the scenic Fateh Sagar Lake.', 'Udaipur', 'Fateh Sagar', '06:00:00', '08:30:00', '2.5 Hours', 800.00, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Market Walk & Art Tour', 'Explore the vibrant markets and traditional miniature painting schools.', 'Udaipur', 'Old City', '11:00:00', '19:00:00', 'Flexible', 0.00, 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop');

-- 4. UDAIPUR FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('City Palace', 'Udaipur', 'The largest palace complex in Rajasthan, offering panoramic views of Lake Pichola.', 'Historical', 'Lakeside', 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Lake Pichola', 'Udaipur', 'An artificial fresh water lake and the heart of Udaipurs scenic beauty.', 'Lake', 'City Center', 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Jag Mandir', 'Udaipur', 'A stunning 17th-century island palace built in the middle of Lake Pichola.', 'Historical', 'Island', 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Saheliyon-ki-Bari', 'Udaipur', 'The "Garden of the Maidens", a beautiful historical garden with fountains and kiosks.', 'Garden', 'North Udaipur', 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Monsoon Palace', 'Udaipur', 'A hilltop palatial residence offering bird s eye views of the city lakes and palaces.', 'Historical', 'Hilltop', 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop'),
('Bagore Ki Haveli', 'Udaipur', 'A prominent haveli located on the waterfront of Lake Pichola at Gangaur Ghat.', 'Historical', 'Lakeside', 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- SASAN GIR TRAVEL DATA 
-- =========================================================================

-- 1. SASAN GIR PACKAGES (p_id 41-48)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(41, 'Lion Safari Adventure', 'Sasan Gir', 3, 2, 8499.00, 'Adventure', 'Budget', 'The ultimate wildlife adventure with early morning lion safaris in the heart of the Gir forest.', 3, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop', TRUE),
(42, 'Gir Wildlife Honeymoon', 'Sasan Gir', 4, 3, 27999.00, 'Honeymoon', 'Premium', 'Experience the wild romance of the jungle with luxury tent stays and private candlelight dinners.', 5, 'https://images.unsplash.com/photo-1541011506450-9378036209b5?q=80&w=1000&auto=format&fit=crop', TRUE),
(43, 'Sasan Gir Family Retreat', 'Sasan Gir', 3, 2, 12999.00, 'Family', 'Standard', 'A fun-filled family wildlife trip including safari, bird watching, and traditional Gujarati food.', 4, 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop', TRUE),
(44, 'Gir Boutique Luxury Stay', 'Sasan Gir', 5, 4, 39999.00, 'Luxury', 'Luxury', 'Indulge in eco-luxury at a boutique resort with personalized forest tours and spa wellness.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE),
(45, 'Sasan Gir Nature Tour', 'Sasan Gir', 2, 1, 4999.00, 'Holiday', 'Budget', 'A quick getaway to the home of the Asiatic Lions, perfect for a short weekend break.', 3, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop', TRUE),
(46, 'King of the Jungle Experience', 'Sasan Gir', 3, 2, 9999.00, 'Holiday', 'Standard', 'A comprehensive tour of the Gir Interpretation Zone and core forest areas for nature lovers.', 4, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop', TRUE),
(47, 'Asiatic Lion Deep Dive', 'Sasan Gir', 4, 3, 16999.00, 'Holiday', 'Premium', 'A premium wildlife tour with expert naturalists to witness the rare Asiatic lions in their habitat.', 4, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop', TRUE),
(48, 'Sasan Gir Corporate Bonding', 'Sasan Gir', 3, 2, 32999.00, 'Luxury', 'Premium', 'A unique corporate retreat set against the backdrop of the rugged Gir landscape.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. SASAN GIR HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(41, 41, 'Gir Jungle Lodge', 'Sasan Gir', 3, 30, 'Cottage Room', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 4500.00),
(42, 42, 'Woods at Sasan', 'Sasan Gir', 5, 12, 'Studio Suite', 'All Inclusive', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 12000.00),
(43, 43, 'Sterling Gir Resorts', 'Sasan Gir', 4, 25, 'Luxury Cottage', 'Breakfast Included', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 6500.00),
(44, 44, 'The Fern Gir Forest Resort', 'Sasan Gir', 5, 10, 'Fern Club Villa', 'Full Board', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?q=80&w=1000&auto=format&fit=crop', 15000.00),
(45, 45, 'Gir Pride Resort', 'Sasan Gir', 3, 20, 'Deluxe Forest View', 'Breakfast Included', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 3500.00),
(46, 46, 'Club Mahindra Gir', 'Sasan Gir', 4, 35, 'Superior Family Room', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 8000.00),
(47, 47, 'Saavaj Resort', 'Sasan Gir', 4, 18, 'Luxury Tent', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 5500.00),
(48, 48, 'Anil Farmhouse Gir', 'Sasan Gir', 5, 15, 'River View Suite', 'All Inclusive', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 11000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. SASAN GIR ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Gir Lion Safari', 'The primary attraction: explore the core forest area to spot the Asiatic Lions.', 'Sasan Gir', 'Sasan Gir Gate', '06:00:00', '09:00:00', '3 Hours', 5500.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Devalia Safari Park Tour', 'Witness lions and other wildlife in a fenced interpretation zone for guaranteed sightings.', 'Sasan Gir', 'Devalia Zone', '08:00:00', '17:00:00', '1 Hour', 1000.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Bird Watching Expedition', 'Explore the rich avian diversity of Gir with an expert forest guide.', 'Sasan Gir', 'Hiran River', '06:30:00', '09:30:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1522926193917-009fbf494951?q=80&w=1000&auto=format&fit=crop'),
('Kamleshwar Dam Visit', 'A scenic visit to the dam which is home to many crocodiles and diverse birdlife.', 'Sasan Gir', 'Dam Area', '09:00:00', '11:00:00', '2 Hours', 500.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Kankai Mata Temple Visit', 'A spiritual journey deep into the jungle to visit the ancient Mata Kankai temple.', 'Sasan Gir', 'Core Forest', '08:00:00', '15:00:00', '4 Hours', 2500.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Tribal Village Walk', 'Visit the local Maldhari tribal settlements to learn about their unique co-existence with lions.', 'Sasan Gir', 'Gir Villages', '16:00:00', '18:00:00', '2 Hours', 1200.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Wildlife Photography Tour', 'Professional guided tour focusing on capturing the best shots of lions and leopards.', 'Sasan Gir', 'Safari Zones', '06:00:00', '18:00:00', 'All Day', 8000.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Eco-Nature Walk', 'A gentle trek through the buffer zone to learn about the forest flora and smaller fauna.', 'Sasan Gir', 'Buffer Zone', '07:30:00', '10:00:00', '2.5 Hours', 800.00, 'https://images.unsplash.com/photo-1523712999610-f77fbcfc3843?q=80&w=1000&auto=format&fit=crop');

-- 4. SASAN GIR FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Gir National Park', 'Sasan Gir', 'The sole home of the pure Asiatic lions in the world.', 'Wildlife Sanctuary', 'Sasan Gir', 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Devalia Safari Park', 'Sasan Gir', 'An interpretation zone providing a complete wildlife experience in a short time.', 'Wildlife Park', 'Devalia', 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Kamleshwar Dam', 'Sasan Gir', 'Known as the lifeline of Gir, it offers beautiful views and wildlife sightings.', 'Dam & Wildlife', 'Center of Gir', 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Kankai Mata Temple', 'Sasan Gir', 'A revered temple located in the heart of the forest, surrounded by wilderness.', 'Religious', 'Core Area', 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Jamzir Waterfall', 'Sasan Gir', 'A beautiful perennial waterfall located near the forest, popular among locals.', 'Nature', 'Hadala', 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?q=80&w=1000&auto=format&fit=crop'),
('Gir Interpretation Zone', 'Sasan Gir', 'A great place for educational tours to understand the ecosystem of Gir.', 'Museum/Park', 'Entry Gate', 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- KUTCH TRAVEL DATA 
-- =========================================================================

-- 1. KUTCH PACKAGES (p_id 49-56)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(49, 'White Rann Salt Desert Tour', 'Kutch', 3, 2, 8999.00, 'Holiday', 'Standard', 'A magical journey to the endless white salt desert with stunning sunrise and sunset views.', 4, 'https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?q=80&w=1000&auto=format&fit=crop', TRUE),
(50, 'Kutch Rann Utsav Luxury', 'Kutch', 4, 3, 34999.00, 'Luxury', 'Luxury', 'Celebrate the vibrant Rann Utsav with premium tent stays, cultural folk music, and grand feasts.', 5, 'https://images.unsplash.com/photo-1610660233481-9f26815349e1?q=80&w=1000&auto=format&fit=crop', TRUE),
(51, 'Romantic Desert Moonlight Stay', 'Kutch', 3, 2, 25999.00, 'Honeymoon', 'Premium', 'Experience the romantic silence of the desert under a full moon with luxury desert glamping.', 5, 'https://images.unsplash.com/photo-1516738901171-d40026e633d2?q=80&w=1000&auto=format&fit=crop', TRUE),
(52, 'Kutch Heritage & Handicrafts', 'Kutch', 5, 4, 15499.00, 'Holiday', 'Premium', 'Explore the ancient art of Ajrakh printing and Rogan art in the vibrant villages of Kutch.', 4, 'https://images.unsplash.com/photo-1596422846543-75c6fc197f07?q=80&w=1000&auto=format&fit=crop', TRUE),
(53, 'Western Frontier Adventure', 'Kutch', 4, 3, 11999.00, 'Adventure', 'Standard', 'Off-road jeep safaris across the Little Rann of Kutch to spot the majestic Indian Wild Ass.', 3, 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=1000&auto=format&fit=crop', TRUE),
(54, 'Kutch Family Fun & Festivals', 'Kutch', 6, 5, 21999.00, 'Family', 'Standard', 'A comprehensive family trip covering the White Desert, Mandvi Beach, and Bhuj Sightseeing.', 4, 'https://images.unsplash.com/photo-1517541240177-3e198647acae?q=80&w=1000&auto=format&fit=crop', TRUE),
(55, 'Mandvi Beach Luxury Gateway', 'Kutch', 3, 2, 19999.00, 'Luxury', 'Premium', 'Relax at the private beach of Vijay Vilas Palace with luxury villa stays and seafood dining.', 5, 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop', TRUE),
(56, 'Kutch Budget Explorer', 'Kutch', 2, 1, 4999.00, 'Holiday', 'Budget', 'An affordable quick trip to see the iconic White Rann and the local markets of Bhuj.', 3, 'https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. KUTCH HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(49, 49, 'Rann Utsav Tent City', 'Kutch', 4, 50, 'Premium AC Tent', 'Full Board', 'https://images.unsplash.com/photo-1516738901171-d40026e633d2?q=80&w=1000&auto=format&fit=crop', 12000.00),
(50, 50, 'White Rann Resort', 'Kutch', 5, 20, 'Luxury Swiss Tent', 'All Inclusive', 'https://images.unsplash.com/photo-1516738901171-d40026e633d2?q=80&w=1000&auto=format&fit=crop', 18000.00),
(51, 51, 'Shaam-e-Sarhad Village Resort', 'Kutch', 3, 15, 'Traditional Bhunga', 'Traditional Meal Plan', 'https://images.unsplash.com/photo-1596422846543-75c6fc197f07?q=80&w=1000&auto=format&fit=crop', 6500.00),
(52, 52, 'Regenta Resort Bhuj', 'Kutch', 4, 30, 'Heritage Suite', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 7500.00),
(53, 53, 'The Fern Residency Bhuj', 'Kutch', 4, 25, 'Executive Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 5500.00),
(54, 54, 'Serenity Village Resort', 'Kutch', 3, 22, 'Deluxe Cottage', 'Breakfast Included', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 4000.00),
(55, 55, 'Beachside Luxury Villa Mandvi', 'Kutch', 5, 12, 'Royal Beach Villa', 'All Inclusive', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop', 15000.00),
(56, 56, 'Hotel Prince Bhuj', 'Kutch', 3, 40, 'Standard Room', 'Breakfast Only', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 3000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. KUTCH ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('White Rann Jeep Safari', 'An exhilarating ride through the vast white plains of the Rann under the sunset.', 'Kutch', 'Dhordo Gate', '16:00:00', '18:30:00', '2.5 Hours', 3500.00, 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=1000&auto=format&fit=crop'),
('Cultural Gala Night', 'Witness a spectacular display of Kutchi folk dances and music under the stars.', 'Kutch', 'Tent City Stage', '19:30:00', '22:00:00', '2.5 Hours', 1500.00, 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop'),
('Ajrakhpur Craft Workshop', 'A hands-on experience in traditional block printing with natural dyes.', 'Kutch', 'Ajrakhpur Village', '10:00:00', '13:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1596422846543-75c6fc197f07?q=80&w=1000&auto=format&fit=crop'),
('Kala Dungar Sunset View', 'Trek to the highest point in Kutch for a birds-eye view of the Great Rann.', 'Kutch', 'Black Hill Peak', '16:30:00', '18:30:00', '2 Hours', 400.00, 'https://images.unsplash.com/photo-1510784722466-f2aa9c52dee6?q=80&w=1000&auto=format&fit=crop'),
('Camel Cart Safari', 'A traditional slow-paced safari through the salt desert, perfect for photography.', 'Kutch', 'White Desert Gate', '06:30:00', '08:30:00', '2 Hours', 800.00, 'https://images.unsplash.com/photo-1514995428455-447d4443f136?q=80&w=1000&auto=format&fit=crop'),
('Mandvi Beach Water Sports', 'Enjoy parasailing and speed boating at the clean and white sands of Mandvi.', 'Kutch', 'Mandvi Beach', '09:00:00', '17:00:00', '2 Hours', 2000.00, 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop'),
('Little Rann Wild Ass Safari', 'Spot the rare Indian Wild Ass in the unique seasonal salt marsh of the Little Rann.', 'Kutch', 'Bajana Zone', '06:00:00', '09:00:00', '3 Hours', 4500.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Bhuj Heritage Walk', 'Explore the ancient history of Bhuj with visits to Prag Mahal and Aina Mahal.', 'Kutch', 'Old Bhuj Area', '09:30:00', '12:30:00', '3 Hours', 1000.00, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop');

-- 4. KUTCH FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('The Great Rann of Kutch', 'Kutch', 'The world s largest salt desert, gleaming like a mirror under the full moon.', 'Nature/Desert', 'Dhordo', 'https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?q=80&w=1000&auto=format&fit=crop'),
('Kala Dungar', 'Kutch', 'The highest point in Kutch, providing stunning panoramic views of the desert and lake.', 'Hill View', 'Near Khavda', 'https://images.unsplash.com/photo-1510784722466-f2aa9c52dee6?q=80&w=1000&auto=format&fit=crop'),
('Vijay Vilas Palace', 'Kutch', 'A breathtaking beachside palace built in red sandstone with intricate carvings.', 'Historical', 'Mandvi', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop'),
('Aina Mahal', 'Kutch', 'The "Hall of Mirrors", an 18th-century palace showcasing European architectural influence.', 'Historical', 'Bhuj', 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Swami Narayan Temple', 'Kutch', 'A magnificent white marble temple complex dedicated to Lord Swami Narayan.', 'Religious', 'Bhuj City', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('White Desert Handicraft Market', 'Kutch', 'A vibrant marketplace showcasing authentic Kutchi embroidery, leather work, and pottery.', 'Culture/Market', 'Dhordo Village', 'https://images.unsplash.com/photo-1596422846543-75c6fc197f07?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- MUMBAI TRAVEL DATA 
-- =========================================================================

-- 1. MUMBAI PACKAGES (p_id 57-64)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(57, 'Mumbai City of Dreams Tour', 'Mumbai', 3, 2, 7999.00, 'Holiday', 'Budget', 'Explore the iconic landmarks of Mumbai from the Gateway of India to the vibrant Marine Drive.', 3, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', TRUE),
(58, 'Marine Drive Romantic Getaway', 'Mumbai', 4, 3, 29999.00, 'Honeymoon', 'Premium', 'Experience the magic of Mumbai s skyline with luxury stays overlooking the Queen s Necklace.', 5, 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop', TRUE),
(59, 'Mumbai Heritage & Culture', 'Mumbai', 5, 4, 18499.00, 'Holiday', 'Premium', 'A deep dive into Mumbai s colonial history, museums, and the magnificent Elephanta Caves.', 4, 'https://images.unsplash.com/photo-1567157577867-05ccb1301423?q=80&w=1000&auto=format&fit=crop', TRUE),
(60, 'Bollywood Star Experience', 'Mumbai', 3, 2, 14999.00, 'Adventure', 'Standard', 'Go behind the scenes with a professional Bollywood studio tour and see the homes of the stars.', 4, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop', TRUE),
(61, 'Mumbai Family Fun & Beaches', 'Mumbai', 6, 5, 24999.00, 'Family', 'Standard', 'A fun-filled family trip covering Essel World, Juhu Beach, and the Science Centre.', 4, 'https://images.unsplash.com/photo-1518105779142-d975fb23a3db?q=80&w=1000&auto=format&fit=crop', TRUE),
(62, 'South Mumbai Luxury Stay', 'Mumbai', 4, 3, 48999.00, 'Luxury', 'Luxury', 'Indulge in royal hospitality at the iconic Taj Mahal Palace with personalized heritage tours.', 5, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', TRUE),
(63, 'Mumbai Coastal Adventure', 'Mumbai', 3, 2, 9999.00, 'Adventure', 'Standard', 'Explore the hidden caves, take ferry rides, and enjoy water sports at the Madh Island coast.', 3, 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop', TRUE),
(64, 'Maximum City Budget Break', 'Mumbai', 2, 1, 5499.00, 'Holiday', 'Budget', 'A quick and affordable city break to experience the fast life and street food of Mumbai.', 3, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. MUMBAI HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(57, 57, 'Hotel Marine Plaza', 'Mumbai', 3, 40, 'Sea View Room', 'Breakfast Included', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 5500.00),
(58, 58, 'Trident Nariman Point', 'Mumbai', 5, 20, 'Premier Ocean View', 'Breakfast & High Tea', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 18000.00),
(59, 59, 'Fariyas Hotel Colaba', 'Mumbai', 4, 30, 'Executive Club Room', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 8500.00),
(60, 60, 'Novotel Mumbai Juhu Beach', 'Mumbai', 4, 25, 'Luxury Beach Front', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 11000.00),
(61, 61, 'JW Marriott Sahar', 'Mumbai', 5, 15, 'Grand Family Suite', 'All Inclusive', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 22000.00),
(62, 62, 'The Taj Mahal Palace', 'Mumbai', 5, 10, 'Taj Heritage Suite', 'Royal Dining Plan', 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', 45000.00),
(63, 63, 'Sea Princess Hotel Juhu', 'Mumbai', 4, 30, 'Deluxe Sea Facing', 'Breakfast Included', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 9000.00),
(64, 64, 'Sahara Star Hotel', 'Mumbai', 5, 15, 'Mercury Room', 'Breakfast Only', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 12000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. MUMBAI ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Gateway of India & Taj Tour', 'A guided walk through the historic Gateway of India and the legendary Taj Palace.', 'Mumbai', 'Colaba', '10:00:00', '13:00:00', '3 Hours', 1000.00, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop'),
('Marine Drive Evening Walk', 'Experience the "Queen s Necklace" with a scenic walk at sunset followed by snacks.', 'Mumbai', 'Nariman Point', '17:00:00', '19:30:00', '2.5 Hours', 500.00, 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop'),
('Elephanta Caves Ferry Trip', 'Take a scenic ferry ride across the harbor to visit the 5th-century rock-cut caves.', 'Mumbai', 'Gateway Pier', '09:00:00', '15:00:00', '6 Hours', 2500.00, 'https://images.unsplash.com/photo-1567157577867-05ccb1301423?q=80&w=1000&auto=format&fit=crop'),
('Bollywood Studio Tour', 'A full-day guided tour of a working Bollywood film studio, sets, and makeup rooms.', 'Mumbai', 'Film City', '10:00:00', '16:00:00', '6 Hours', 5500.00, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Street Food Safari', 'Taste the legendary Vada Pav, Pav Bhaji, and Pani Puri at Khau Galli.', 'Mumbai', 'Mohammad Ali Road', '18:30:00', '21:30:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1518105779142-d975fb23a3db?q=80&w=1000&auto=format&fit=crop'),
('Dharavi Ethical Walk', 'An insightful educational walk through Dharavi to see the vibrant local industries.', 'Mumbai', 'Mahim Station', '09:00:00', '12:00:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1567157577867-05ccb1301423?q=80&w=1000&auto=format&fit=crop'),
('Juhu Beach Sunset & Snacks', 'Enjoy the evening breeze and famous street snacks at the iconic Juhu Beach.', 'Mumbai', 'Juhu Beach', '17:00:00', '19:00:00', '2 Hours', 400.00, 'https://images.unsplash.com/photo-1518105779142-d975fb23a3db?q=80&w=1000&auto=format&fit=crop'),
('Siddhivinayak Temple Visit', 'A spiritual visit to one of the most famous and powerful temples in Mumbai.', 'Mumbai', 'Prabhadevi', '06:00:00', '21:00:00', '2 Hours', 0.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop');

-- 4. MUMBAI FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Gateway of India', 'Mumbai', 'The most iconic landmark of Mumbai, built to commemorate the visit of King George V.', 'Historical', 'Colaba', 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop'),
('Marine Drive', 'Mumbai', 'A 3km long arc-shaped boulevard along the coast, also known as the Queen s Necklace.', 'Coastline', 'South Mumbai', 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop'),
('Elephanta Caves', 'Mumbai', 'UNESCO World Heritage site featuring ancient rock-cut temples dedicated to Lord Shiva.', 'Historical/Caves', 'Elephanta Island', 'https://images.unsplash.com/photo-1567157577867-05ccb1301423?q=80&w=1000&auto=format&fit=crop'),
('CSMT Terminus', 'Mumbai', 'A magnificent Gothic-revival railway station and a UNESCO World Heritage site.', 'Historical/Architecture', 'Fort Area', 'https://images.unsplash.com/photo-1567157577867-05ccb1301423?q=80&w=1000&auto=format&fit=crop'),
('Juhu Beach', 'Mumbai', 'One of the most famous beaches in India, popular for its street food and celebrity homes nearby.', 'Beach', 'Vile Parle', 'https://images.unsplash.com/photo-1518105779142-d975fb23a3db?q=80&w=1000&auto=format&fit=crop'),
('Bandra-Worli Sea Link', 'Mumbai', 'A modern engineering marvel connecting Bandra and Worli through the sea.', 'Modern Landmark', 'Coastal Mumbai', 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- UTTARAKHAND TRAVEL DATA 
-- =========================================================================

-- 1. UTTARAKHAND PACKAGES (p_id 65-72)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(65, 'Rishikesh Adventure Hub', 'Uttarakhand', 3, 2, 6999.00, 'Adventure', 'Budget', 'Experience the adrenaline of white water rafting and riverside camping in the yoga capital.', 3, 'https://images.unsplash.com/photo-1590761596205-594285e6cbaf?q=80&w=1000&auto=format&fit=crop', TRUE),
(66, 'Mussoorie Queen of Hills', 'Uttarakhand', 4, 3, 24999.00, 'Honeymoon', 'Premium', 'A romantic escape to the misty mountains of Mussoorie with luxury stays and mountain views.', 5, 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=1000&auto=format&fit=crop', TRUE),
(67, 'Nainital Lake City Tour', 'Uttarakhand', 3, 2, 12999.00, 'Family', 'Standard', 'Enjoy boat rides on the emerald Naini Lake and explore the scenic viewpoints of the city.', 4, 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop', TRUE),
(68, 'Auli Skiing Paradise', 'Uttarakhand', 5, 4, 35999.00, 'Adventure', 'Luxury', 'Indulge in winter sports with professional skiing lessons and the longest cable car ride in Asia.', 5, 'https://images.unsplash.com/photo-1610660233481-9f26815349e1?q=80&w=1000&auto=format&fit=crop', TRUE),
(69, 'Jim Corbett Wild Safari', 'Uttarakhand', 3, 2, 15999.00, 'Holiday', 'Premium', 'Witness the majestic Bengal tigers in their natural habitat at India s oldest national park.', 4, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop', TRUE),
(70, 'Haridwar Spiritual Sojourn', 'Uttarakhand', 2, 1, 5999.00, 'Holiday', 'Budget', 'A soul-cleansing experience with the evening Ganga Aarti and visits to sacred temples.', 3, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop', TRUE),
(71, 'Valley of Flowers Trek', 'Uttarakhand', 7, 6, 28999.00, 'Adventure', 'Premium', 'A breathtaking trek to the UNESCO World Heritage site carpeted with endemic alpine flowers.', 4, 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1000&auto=format&fit=crop', TRUE),
(72, 'Dehradun Valley Heritage', 'Uttarakhand', 4, 3, 19999.00, 'Luxury', 'Standard', 'Explore the colonial architecture of Dehradun and the scenic beauty of the Doon Valley.', 5, 'https://images.unsplash.com/photo-1542281286-9e0a16bb7366?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. UTTARAKHAND HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(65, 65, 'Aloha on the Ganges', 'Uttarakhand', 4, 30, 'Ganges View Room', 'Breakfast & Lunch', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 7500.00),
(66, 66, 'JW Marriott Walnut Grove', 'Uttarakhand', 5, 10, 'Mountain View Suite', 'Full Board', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 15000.00),
(67, 67, 'The Manu Maharani', 'Uttarakhand', 4, 25, 'Luxury Lake Facing', 'Breakfast Included', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 8500.00),
(68, 68, 'The Cliff Top Club Auli', 'Uttarakhand', 5, 12, 'Ski Resort Studio', 'All Inclusive', 'https://images.unsplash.com/photo-1610660233481-9f26815349e1?q=80&w=1000&auto=format&fit=crop', 12000.00),
(69, 69, 'Taj Corbett Resort', 'Uttarakhand', 5, 20, 'Premium Garden Cottage', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?q=80&w=1000&auto=format&fit=crop', 14000.00),
(70, 70, 'Radisson Blu Haridwar', 'Uttarakhand', 4, 40, 'Superior City Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 6000.00),
(71, 71, 'EllBee Ganga View', 'Uttarakhand', 4, 18, 'Ganga Premium Room', 'Breakfast Only', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 5500.00),
(72, 72, 'Welcomhotel Dehradun', 'Uttarakhand', 5, 30, 'Luxury Valley View', 'Breakfast Included', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 10000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. UTTARAKHAND ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Ganga River Rafting', 'Navigate the thrilling rapids of the Ganges with expert instructors.', 'Uttarakhand', 'Rishikesh', '08:00:00', '11:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1590761596205-594285e6cbaf?q=80&w=1000&auto=format&fit=crop'),
('Mussoorie Mall Road Walk', 'A scenic walk through the colonial-era market with stunning mountain views.', 'Uttarakhand', 'Mussoorie', '17:00:00', '20:00:00', '3 Hours', 200.00, 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=1000&auto=format&fit=crop'),
('Naini Lake Boat Ride', 'Enjoy a peaceful paddle or row boat ride on the emerald Naini Lake.', 'Uttarakhand', 'Nainital', '09:00:00', '18:00:00', '1 Hour', 500.00, 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop'),
('Auli Cable Car Ride', 'Experience Asia s second-longest cable car offering panoramic Himalayan views.', 'Uttarakhand', 'Joshimath to Auli', '09:00:00', '16:00:00', '2 Hours', 1000.00, 'https://images.unsplash.com/photo-1610660233481-9f26815349e1?q=80&w=1000&auto=format&fit=crop'),
('Jungle Jeep Safari', 'An early morning safari to spot wild elephants and tigers in Jim Corbett.', 'Uttarakhand', 'Jim Corbett', '06:00:00', '09:00:00', '3 Hours', 4500.00, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop'),
('Evening Ganga Aarti', 'Witness the divine lighting ceremony on the banks of the holy Ganges.', 'Uttarakhand', 'Har ki Pauri', '18:30:00', '19:30:00', '1 Hour', 0.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Bungee Jumping Rishikesh', 'Take a leap of faith from India s highest bungee platform.', 'Uttarakhand', 'Mohanchatti', '09:00:00', '14:00:00', '2 Hours', 4000.00, 'https://images.unsplash.com/photo-1590761596205-594285e6cbaf?q=80&w=1000&auto=format&fit=crop'),
('Trek to Valley of Flowers', 'A guided trek through the lush alpine meadows in full bloom.', 'Uttarakhand', 'Near Badrinath', '07:00:00', '15:00:00', '8 Hours', 3000.00, 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1000&auto=format&fit=crop');

-- 4. UTTARAKHAND FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Laxman Jhula', 'Uttarakhand', 'A historic suspension bridge across the Ganges, popular for spiritual walks.', 'Historical/Bridge', 'Rishikesh', 'https://images.unsplash.com/photo-1590761596205-594285e6cbaf?q=80&w=1000&auto=format&fit=crop'),
('Naini Lake', 'Uttarakhand', 'The heart of Nainital, offering breathtaking views and boat activities.', 'Natural/Lake', 'Nainital City', 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop'),
('Valley of Flowers', 'Uttarakhand', 'UNESCO World Heritage site known for its meadows of endemic alpine flowers.', 'National Park', 'Chamoli District', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1000&auto=format&fit=crop'),
('Kedarnath Temple', 'Uttarakhand', 'One of the holiest Hindu temples dedicated to Lord Shiva, set in the Himalayas.', 'Religious', 'Kedarnath', 'https://images.unsplash.com/photo-1542281286-9e0a16bb7366?q=80&w=1000&auto=format&fit=crop'),
('Badrinath Temple', 'Uttarakhand', 'A sacred Hindu temple dedicated to Vishnu, part of the Char Dham pilgrimage.', 'Religious', 'Badrinath', 'https://images.unsplash.com/photo-1542281286-9e0a16bb7366?q=80&w=1000&auto=format&fit=crop'),
('Kempty Falls', 'Uttarakhand', 'A beautiful waterfall located at a distance of 15km from Mussoorie.', 'Natural/Waterfall', 'Tehri Garhwal', 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- KERALA TRAVEL DATA 
-- =========================================================================

-- 1. KERALA PACKAGES (p_id 73-80)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(73, 'Alleppey Houseboat Serenity', 'Kerala', 3, 2, 12999.00, 'Honeymoon', 'Premium', 'Experience the magical backwaters of Alleppey in a private luxury houseboat with traditional meals.', 4, 'https://images.unsplash.com/photo-1593181629936-11c609b8db9b?q=80&w=1000&auto=format&fit=crop', TRUE),
(74, 'Munnar Tea Garden Escape', 'Kerala', 4, 3, 15499.00, 'Holiday', 'Standard', 'A refreshing trip to the rolling hills of Munnar, covered in endless tea plantations and waterfalls.', 4, 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop', TRUE),
(75, 'Thekkady Wildlife Adventure', 'Kerala', 3, 2, 9999.00, 'Adventure', 'Budget', 'Explore the Periyar National Park with boat safaris, spice plantation tours, and nature walks.', 3, 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop', TRUE),
(76, 'Wayanad Nature Retreat', 'Kerala', 5, 4, 19999.00, 'Family', 'Premium', 'A perfect family getaway in the lap of nature with treehouse stays, caves, and hidden waterfalls.', 5, 'https://images.unsplash.com/photo-1590059533318-7b4946323c96?q=80&w=1000&auto=format&fit=crop', TRUE),
(77, 'Varkala Cliffside Romance', 'Kerala', 3, 2, 28999.00, 'Honeymoon', 'Luxury', 'Luxury stay at the iconic Varkala cliffs with private pools and stunning Arabian Sea views.', 5, 'https://images.unsplash.com/photo-1583212292454-1fe6229603b7?q=80&w=1000&auto=format&fit=crop', TRUE),
(78, 'Cochin Heritage & Culture', 'Kerala', 2, 1, 4999.00, 'Holiday', 'Budget', 'Explore the colonial history of Fort Kochi, Chinese fishing nets, and the Jewish Synagogue.', 3, 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop', TRUE),
(79, 'Kerala Wellness & Ayurveda', 'Kerala', 7, 6, 45999.00, 'Luxury', 'Luxury', 'Rejuvenate your soul with an authentic Ayurvedic treatment and yoga in a premium wellness resort.', 5, 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1000&auto=format&fit=crop', TRUE),
(80, 'Kovalam Beach Bliss', 'Kerala', 4, 3, 22499.00, 'Family', 'Standard', 'Relax at the crescent-shaped beaches of Kovalam with sunset views and delicious Malabar seafood.', 4, 'https://images.unsplash.com/photo-1583212292454-1fe6229603b7?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. KERALA HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(73, 73, 'Spice Coast Houseboats', 'Kerala', 4, 5, 'Luxury AC Houseboat', 'Kerala Traditional Full Board', 'https://images.unsplash.com/photo-1593181629936-11c609b8db9b?q=80&w=1000&auto=format&fit=crop', 12000.00),
(74, 74, 'The Panoramic Getaway Munnar', 'Kerala', 5, 20, 'Executive Suite', 'Breakfast & High Tea', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 9500.00),
(75, 75, 'Greenwoods Resort Thekkady', 'Kerala', 4, 30, 'Private Pool Villa', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 7500.00),
(76, 76, 'Vythiri Resort Wayanad', 'Kerala', 5, 12, 'Treehouse Luxury', 'All Inclusive', 'https://images.unsplash.com/photo-1590059533318-7b4946323c96?q=80&w=1000&auto=format&fit=crop', 18000.00),
(77, 77, 'Gateway Varkala - IHCL', 'Kerala', 5, 15, 'Ocean View Premier', 'Champagne Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 15000.00),
(78, 78, 'Brunton Boatyard Kochi', 'Kerala', 4, 25, 'Sea Facing Heritage', 'Colonial Breakfast', 'https://images.unsplash.com/photo-1564501049412-61c2a3083791?q=80&w=1000&auto=format&fit=crop', 8000.00),
(79, 79, 'Carnoustie Ayurveda Resort', 'Kerala', 5, 10, 'Ayurvedic Wellness Villa', 'Detox Meal Plan', 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=1000&auto=format&fit=crop', 25000.00),
(80, 80, 'The Leela Kovalam', 'Kerala', 5, 20, 'Club Sea View Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 20000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. KERALA ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Alleppey Backwater Cruise', 'A serene cruise through the narrow canals, paddy fields, and coconut lagoons.', 'Kerala', 'Alleppey Jetty', '11:00:00', '16:00:00', '5 Hours', 3500.00, 'https://images.unsplash.com/photo-1593181629936-11c609b8db9b?q=80&w=1000&auto=format&fit=crop'),
('Kathakali Folk Performance', 'Witness the ancient Indian classical dance-drama known for its vibrant costumes and makeup.', 'Kerala', 'Kochi Theatre', '18:00:00', '20:00:00', '2 Hours', 800.00, 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop'),
('Tea Museum & Plantation Tour', 'Take a guided walk through the lush tea gardens and learn the history of tea making.', 'Kerala', 'Munnar Hills', '10:00:00', '13:00:00', '3 Hours', 500.00, 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop'),
('Periyar Bamboo Rafting', 'A unique eco-tourism program involving trekking and rafting in the core wildlife zone.', 'Kerala', 'Thekkady Lake', '08:00:00', '17:00:00', 'All Day', 4500.00, 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop'),
('Kumarakom Bird Watching', 'Spot some of the most exotic migratory birds in the serene Kumarakom Bird Sanctuary.', 'Kerala', 'Vembanad Lake', '06:30:00', '09:30:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1522885147042-76fa756b60e8?q=80&w=1000&auto=format&fit=crop'),
('Munnar Elephant Safari', 'A thrilling ride through the spice plantations and forests of Munnar on elephant back.', 'Kerala', 'Carmelagiri Park', '10:00:00', '15:00:00', '1 Hour', 1500.00, 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop'),
('Ayurvedic Spa Session', 'A traditional full-body Shirodhara and Abhyanga massage for complete relaxation.', 'Kerala', 'Resort Spa', '09:00:00', '20:00:00', '2 Hours', 3000.00, 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1000&auto=format&fit=crop'),
('Wayanad Caves Trek', 'Explore the prehistoric Edakkal Caves with carvings dating back to the Neolithic era.', 'Kerala', 'Ambukutty Hills', '09:30:00', '14:30:00', '5 Hours', 1000.00, 'https://images.unsplash.com/photo-1590059533318-7b4946323c96?q=80&w=1000&auto=format&fit=crop');

-- 4. KERALA FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Alleppey Backwaters', 'Kerala', 'Called the Venice of the East, famous for its grand houseboat cruises on serene canals.', 'Natural/Backwaters', 'Alleppey', 'https://images.unsplash.com/photo-1593181629936-11c609b8db9b?q=80&w=1000&auto=format&fit=crop'),
('Tea Gardens Munnar', 'Kerala', 'Vast expanses of tea plantations that look like a velvety green carpet over mountains.', 'Nature/Hill Station', 'Munnar', 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop'),
('Fort Kochi', 'Kerala', 'A history-rich area known for Chinese fishing nets, Portuguese houses, and old churches.', 'Historical', 'Kochi', 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop'),
('Eravikulam National Park', 'Kerala', 'Home to the endangered Nilgiri Tahr and the beautiful Neelakurinji flowers.', 'Wildlife Sanctuary', 'Munnar', 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop'),
('Athirappilly Waterfalls', 'Kerala', 'Often called the "Niagara Falls of India", the largest waterfall in Kerala.', 'Natural/Waterfall', 'Thrissur', 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1000&auto=format&fit=crop'),
('Varkala Beach', 'Kerala', 'A stunning cliffside beach with natural springs and breathtaking sunset views.', 'Beach', 'Trivandrum', 'https://images.unsplash.com/photo-1583212292454-1fe6229603b7?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- HYDERABAD TRAVEL DATA 
-- =========================================================================

-- 1. HYDERABAD PACKAGES (p_id 81-88)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(81, 'Royal Nizami Heritage Tour', 'Hyderabad', 3, 2, 8999.00, 'Holiday', 'Budget', 'Step back in time and explore the royal grandeur of the Nizams with visits to historic palaces.', 3, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop', TRUE),
(82, 'Hyderabad Skyline Honeymoon', 'Hyderabad', 4, 3, 35999.00, 'Honeymoon', 'Luxury', 'Celebrate your love with a romantic stay at a palace hotel and sunset views over Hussain Sagar.', 5, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', TRUE),
(83, 'Ramoji Film City Adventure', 'Hyderabad', 3, 2, 12499.00, 'Adventure', 'Standard', 'A world of cinematic wonder awaits at the world s largest film city with live shows and studio tours.', 4, 'https://images.unsplash.com/photo-1592496001020-d31bd830651f?q=80&w=1000&auto=format&fit=crop', TRUE),
(84, 'Hyderabadi Culinary & Culture', 'Hyderabad', 5, 4, 18999.00, 'Family', 'Premium', 'A perfect family blend of historical sightseeing and authentic Hyderabadi Biryani tasting tours.', 4, 'https://images.unsplash.com/photo-1518105779142-d975fb23a3db?q=80&w=1000&auto=format&fit=crop', TRUE),
(85, 'Cyber City Luxury Retreat', 'Hyderabad', 3, 2, 39999.00, 'Luxury', 'Luxury', 'Indulge in modern luxury at the heart of Hyderabad s tech hub with premium spa and dining.', 5, 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', TRUE),
(86, 'Jewels of Hyderabad Explorer', 'Hyderabad', 4, 3, 14499.00, 'Holiday', 'Standard', 'Discover the famous pearls and diamond history of Hyderabad with expert-guided city tours.', 4, 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop', TRUE),
(87, 'Charminar Bazaar Express', 'Hyderabad', 2, 1, 4999.00, 'Holiday', 'Budget', 'A quick and vibrant trip to explore the iconic Charminar and the bustling markets of Lad Bazaar.', 3, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop', TRUE),
(88, 'Hussain Sagar Lake Getaway', 'Hyderabad', 3, 2, 9499.00, 'Family', 'Standard', 'Enjoy a relaxing family break with boat rides to the Buddha statue and evening lakeside walks.', 3, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. HYDERABAD HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(81, 81, 'Taj Falaknuma Palace', 'Hyderabad', 5, 10, 'Palace Suite', 'Royal Nizam Dining', 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', 45000.00),
(82, 82, 'Park Hyatt Hyderabad', 'Hyderabad', 5, 20, 'Luxury Spa Room', 'Champagne Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 18000.00),
(83, 83, 'Sitara Luxury Hotel Ramoji', 'Hyderabad', 4, 25, 'Themed Studio Room', 'All Inclusive', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 8500.00),
(84, 84, 'ITC Kohenur', 'Hyderabad', 5, 20, 'Luxury Collection Room', 'Gourmet Dining', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 15000.00),
(85, 85, 'Novotel Hyderabad City', 'Hyderabad', 5, 30, 'Executive Club Room', 'All Meals Included', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 12000.00),
(86, 86, 'The Westin Mindspace', 'Hyderabad', 5, 15, 'Heavenly Spa Room', 'Healthy Breakfast Plan', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 14000.00),
(87, 87, 'Golconda Resort & Spa', 'Hyderabad', 4, 18, 'Luxury Villa', 'Continental Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 9500.00),
(88, 88, 'Radisson Blu Plaza Hotel', 'Hyderabad', 4, 35, 'Superior Family Suite', 'Breakfast & Dinner', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 8000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. HYDERABAD ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Charminar Heritage Walk', 'A guided historical tour of the Charminar and surrounding old city architecture.', 'Hyderabad', 'Old City Gate', '09:00:00', '12:00:00', '3 Hours', 500.00, 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Golconda Sound & Light Show', 'Spectacular audio-visual show bringing the history of the Qutub Shahi dynasty to life.', 'Hyderabad', 'Fort Complex', '18:30:00', '19:45:00', '1.5 Hours', 300.00, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop'),
('Ramoji Film City Day Tour', 'Explore the world s largest integrated film studio complex with sets and live shows.', 'Hyderabad', 'Film City Main Gate', '10:00:00', '17:30:00', 'All Day', 2500.00, 'https://images.unsplash.com/photo-1592496001020-d31bd830651f?q=80&w=1000&auto=format&fit=crop'),
('Birla Mandir Spiritual Visit', 'Visit the beautiful white marble temple with panoramic views of the entire city.', 'Hyderabad', 'Naubath Pahad', '07:00:00', '21:00:00', '2 Hours', 0.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Lad Bazaar Shopping Spree', 'Guided shopping tour for famous lacquer bangles, pearls, and ethnic fabrics.', 'Hyderabad', 'Charminar Market', '16:00:00', '20:00:00', '4 Hours', 1000.00, 'https://images.unsplash.com/photo-1518105779142-d975fb23a3db?q=80&w=1000&auto=format&fit=crop'),
('Hussain Sagar Boat Ride', 'Take a scenic ferry ride to the majestic Buddha statue located in the middle of the lake.', 'Hyderabad', 'Lumbini Park Pier', '16:30:00', '19:00:00', '1 Hour', 400.00, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop'),
('Salar Jung Museum Tour', 'Explore the world s largest one-man collection of antiques and heritage artifacts.', 'Hyderabad', 'Darul Shifa', '10:00:00', '17:00:00', '4 Hours', 800.00, 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop'),
('Hyderabadi Biryani Tasting', 'A culinary food walk through the most famous authentic Biryani outlets in the city.', 'Hyderabad', 'Multiple Locations', '12:30:00', '15:30:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1518105779142-d975fb23a3db?q=80&w=1000&auto=format&fit=crop');

-- 4. HYDERABAD FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Charminar', 'Hyderabad', 'The global icon of Hyderabad, a 16th-century mosque with four grand arches.', 'Historical/Mosque', 'Old City', 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Golconda Fort', 'Hyderabad', 'An ancient fortified citadel that was once the capital of the medieval Golconda Sultanate.', 'Historical/Fort', 'Karwan Area', 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop'),
('Ramoji Film City', 'Hyderabad', 'The world s largest integrated film city, offering studio tours and grand film sets.', 'Film City/Theme Park', 'Anajpur', 'https://images.unsplash.com/photo-1592496001020-d31bd830651f?q=80&w=1000&auto=format&fit=crop'),
('Hussain Sagar Lake', 'Hyderabad', 'A large heart-shaped artificial lake featuring a monolithic statue of Gautama Buddha.', 'Lake/Park', 'City Center', 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop'),
('Chowmahalla Palace', 'Hyderabad', 'A magnificent palace of the Nizams, showcasing great architecture and royal artifacts.', 'Historical/Palace', 'Old City', 'https://images.unsplash.com/photo-1590132801449-0cf8767776f8?q=80&w=1000&auto=format&fit=crop'),
('Salar Jung Museum', 'Hyderabad', 'One of the three National Museums of India housing rare collections from around the world.', 'Museum', 'Musabagh', 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- SHIMLA TRAVEL DATA 
-- =========================================================================

-- 1. SHIMLA PACKAGES (p_id 89-96)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(89, 'Shimla Colonial Heritage Tour', 'Shimla', 3, 2, 7999.00, 'Holiday', 'Budget', 'Explore the summer capital of British India with its colonial architecture and charming Mall Road.', 3, 'https://images.unsplash.com/photo-1597075095400-9831498b8d4c?q=80&w=1000&auto=format&fit=crop', TRUE),
(90, 'Kufri Adventure & Snow Fun', 'Shimla', 4, 3, 15999.00, 'Adventure', 'Standard', 'A high-altitude adventure in Kufri with skiing (seasonal), zoo visits, and mountain hiking.', 4, 'https://images.unsplash.com/photo-1626245914511-cfa444d1314a?q=80&w=1000&auto=format&fit=crop', TRUE),
(91, 'Ridge Romance Honeymoon', 'Shimla', 4, 3, 34999.00, 'Honeymoon', 'Luxury', 'Celebrate love in the misty hills with luxury stays, candle-light dinners, and scenic ridge walks.', 5, 'https://images.unsplash.com/photo-1516550893923-42d28e5677af?q=80&w=1000&auto=format&fit=crop', TRUE),
(92, 'Himachal Family Explorer', 'Shimla', 5, 4, 21999.00, 'Family', 'Premium', 'A comprehensive family journey covering Shimla, Kufri, and the serene outskirts of Chail.', 4, 'https://images.unsplash.com/photo-1596701062351-8c2c14d1fcd9?q=80&w=1000&auto=format&fit=crop', TRUE),
(93, 'Wildflower Luxury Retreat', 'Shimla', 3, 2, 45999.00, 'Luxury', 'Luxury', 'Experience the pinnacle of luxury at the former residence of Lord Kitchener amidst cedar forests.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE),
(94, 'Mashobra Nature Escape', 'Shimla', 4, 3, 12999.00, 'Holiday', 'Standard', 'Get away from the crowds and immerse yourself in the untouched nature of Mashobra and its orchards.', 4, 'https://images.unsplash.com/photo-1596701062351-8c2c14d1fcd9?q=80&w=1000&auto=format&fit=crop', TRUE),
(95, 'Narkanda Skiing Experience', 'Shimla', 5, 4, 28999.00, 'Adventure', 'Premium', 'Enjoy professional skiing lessons and breathtaking Himalayan views in the quiet town of Narkanda.', 4, 'https://images.unsplash.com/photo-1611605645733-469b669f987f?q=80&w=1000&auto=format&fit=crop', TRUE),
(96, 'Chail Royal Getaway', 'Shimla', 3, 2, 14499.00, 'Holiday', 'Standard', 'Stay in the royal palace of Chail and visit the world s highest cricket ground.', 5, 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. SHIMLA HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(89, 89, 'The Oberoi Cecil', 'Shimla', 5, 20, 'Heritage Suite', 'Traditional High Tea', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 18000.00),
(90, 90, 'Radisson Jass Shimla', 'Shimla', 4, 30, 'Deluxe Valley View', 'Breakfast & Meal', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 8500.00),
(91, 91, 'Wildflower Hall Resort', 'Shimla', 5, 10, 'Lord Kitchener Suite', 'Champagne Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 25000.00),
(92, 92, 'Hotel Combermere', 'Shimla', 4, 40, 'Luxury Twin Room', 'Half Board', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 7000.00),
(93, 93, 'Taj Theog Resort & Spa', 'Shimla', 5, 15, 'Luxury Mountain View', 'Full Board Gourmet', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 22000.00),
(94, 94, 'Club Mahindra Mashobra', 'Shimla', 4, 25, 'Premium Studio', 'Buffet Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 9000.00),
(95, 95, 'Tethys Ski Resort', 'Shimla', 4, 12, 'Ski Chalet Room', 'Ski Enthusiast Plan', 'https://images.unsplash.com/photo-1611605645733-469b669f987f?q=80&w=1000&auto=format&fit=crop', 11000.00),
(96, 96, 'Chail Palace Hotel', 'Shimla', 5, 18, 'Maharaja Suite', 'Royal Heritage Meals', 'https://images.unsplash.com/photo-1570160897040-d82811e7510f?q=80&w=1000&auto=format&fit=crop', 13000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. SHIMLA ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Mall Road & Ridge Walk', 'A guided evening stroll through Shimla s iconic high street and ceremonial Ridge.', 'Shimla', 'The Ridge', '16:00:00', '19:00:00', '3 Hours', 300.00, 'https://images.unsplash.com/photo-1597075095400-9831498b8d4c?q=80&w=1000&auto=format&fit=crop'),
('Kufri Adventure World', 'Enjoy horse riding, yak rides, and the famous high-altitude amusement park in Kufri.', 'Shimla', 'Kufri Hills', '09:00:00', '17:00:00', 'All Day', 1500.00, 'https://images.unsplash.com/photo-1626245914511-cfa444d1314a?q=80&w=1000&auto=format&fit=crop'),
('Shimla Toy Train Ride', 'A scenic journeys on the UNESCO World Heritage Kalka-Shimla mountain railway.', 'Shimla', 'Shimla Station', '10:00:00', '16:00:00', '6 Hours', 800.00, 'https://images.unsplash.com/photo-1516550893923-42d28e5677af?q=80&w=1000&auto=format&fit=crop'),
('Jakhoo Temple Trek', 'A short but steep trek to the temple of Lord Hanuman at Shimla s highest peak.', 'Shimla', 'Jakhoo Hill', '07:00:00', '10:00:00', '3 Hours', 0.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Tattapani River Rafting', 'Experience the thrills of white water rafting in the cold waters of Sutlej river.', 'Shimla', 'Tattapani', '08:00:00', '14:00:00', '6 Hours', 3500.00, 'https://images.unsplash.com/photo-1590761596205-594285e6cbaf?q=80&w=1000&auto=format&fit=crop'),
('Viceregal Lodge Tour', 'Learn about India s history with a guided tour of the majestic Indian Institute of Advanced Study.', 'Shimla', 'Observatory Hill', '10:00:00', '13:00:00', '3 Hours', 500.00, 'https://images.unsplash.com/photo-1596701062351-8c2c14d1fcd9?q=80&w=1000&auto=format&fit=crop'),
('Tara Devi Temple Trek', 'A peaceful forest trek to the hill-top temple dedicated to the Goddess of Stars.', 'Shimla', 'Shoghi', '08:00:00', '13:00:00', '5 Hours', 200.00, 'https://images.unsplash.com/photo-1596701062351-8c2c14d1fcd9?q=80&w=1000&auto=format&fit=crop'),
('Narkanda Hatu Peak Trek', 'A scenic trek through pine forests to the Hatu Peak for grand Himalayan views.', 'Shimla', 'Narkanda', '09:00:00', '15:00:00', '6 Hours', 1000.00, 'https://images.unsplash.com/photo-1611605645733-469b669f987f?q=80&w=1000&auto=format&fit=crop');

-- 4. SHIMLA FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('The Ridge', 'Shimla', 'The large open space in the heart of Shimla, famous for its cultural festivals and panoramic mountain views.', 'Landmark/Square', 'City Center', 'https://images.unsplash.com/photo-1597075095400-9831498b8d4c?q=80&w=1000&auto=format&fit=crop'),
('Jakhoo Temple', 'Shimla', 'An ancient temple dedicated to Hanuman, featuring a massive 108ft tall statue visible from the Mall Road.', 'Religious/Peak', 'Jakhoo Hill', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Christ Church', 'Shimla', 'The second oldest church in North India, a majestic neo-Gothic building located on the Ridge.', 'Historical/Church', 'The Ridge', 'https://images.unsplash.com/photo-1516550893923-42d28e5677af?q=80&w=1000&auto=format&fit=crop'),
('Viceregal Lodge', 'Shimla', 'Once the residence of the British Viceroy, this Scottish Baronial building is a marvel of architecture.', 'Historical/Museum', 'Observatory Hill', 'https://images.unsplash.com/photo-1596701062351-8c2c14d1fcd9?q=80&w=1000&auto=format&fit=crop'),
('Kufri', 'Shimla', 'A popular hill station near Shimla known for its beautiful weather, yak rides, and winter snow.', 'Hill Station', 'Outskirts', 'https://images.unsplash.com/photo-1626245914511-cfa444d1314a?q=80&w=1000&auto=format&fit=crop'),
('Mall Road', 'Shimla', 'The main shopping street of Shimla, full of shops, cafes, and colonial-era charm.', 'Shopping/Street', 'City Center', 'https://images.unsplash.com/photo-1597075095400-9831498b8d4c?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- MANALI TRAVEL DATA 
-- =========================================================================

-- 1. MANALI PACKAGES (p_id 97-104)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(97, 'Manali Snow Adventure', 'Manali', 5, 4, 32999.00, 'Adventure', 'Premium', 'Experience the thrill of snow sports at Solang Valley and a scenic trip to the majestic Rohtang Pass.', 4, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop', TRUE),
(98, 'Old Manali Cafe & Culture', 'Manali', 3, 2, 8499.00, 'Holiday', 'Budget', 'Immerse yourself in the vibrant bohemian culture, riverside cafes, and quaint markets of Old Manali.', 3, 'https://images.unsplash.com/photo-1593181629936-11c609b8db9b?q=80&w=1000&auto=format&fit=crop', TRUE),
(99, 'Rohtang & Solang Valley Special', 'Manali', 4, 3, 15999.00, 'Adventure', 'Standard', 'A comprehensive high-altitude trip covering the key mountain passes and adventure sports hubs.', 4, 'https://images.unsplash.com/photo-1610660233481-9f26815349e1?q=80&w=1000&auto=format&fit=crop', TRUE),
(100, 'Himalayan Honeymoon Retreat', 'Manali', 5, 4, 48999.00, 'Honeymoon', 'Luxury', 'Celebrate your love with a luxury stay, private balcony views of the Beas River, and spa retreats.', 5, 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', TRUE),
(101, 'Manali Family Summer Break', 'Manali', 4, 3, 19499.00, 'Family', 'Standard', 'Enjoy a perfect family getaway with temple tours, riverside walks, and scenic picnic spots.', 4, 'https://images.unsplash.com/photo-1596701062351-8c2c14d1fcd9?q=80&w=1000&auto=format&fit=crop', TRUE),
(102, 'Beas River Luxury Camping', 'Manali', 3, 2, 25999.00, 'Adventure', 'Luxury', 'Unique luxury glamping experience right by the gushing Beas River with bonfire and stargazing.', 5, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop', TRUE),
(103, 'Hadimba & City Heritage', 'Manali', 2, 1, 5499.00, 'Holiday', 'Budget', 'A short but rich trip exploring the ancient Hadimba Temple and the bustling local markets.', 3, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop', TRUE),
(104, 'Solang Valley Skiing Camp', 'Manali', 6, 5, 38999.00, 'Adventure', 'Premium', 'Intensive skiing lessons for beginners and enthusiasts in the world-famous Solang Valley slopes.', 4, 'https://images.unsplash.com/photo-1611605645733-469b669f987f?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. MANALI HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(97, 97, 'The Himalayan - Castle in the Hills', 'Manali', 5, 15, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 18500.00),
(98, 98, 'Old Manali Riverside Inn', 'Manali', 3, 20, 'River View Suite', 'Cafe Choice Breakfast', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 4500.00),
(99, 99, 'Span Resort & Spa', 'Manali', 5, 12, 'Grand Riverfront Villa', 'Luxury Buffet Plan', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 22000.00),
(100, 100, 'Manuallaya Resort & Spa', 'Manali', 5, 10, 'Honeymoon Royal Suite', 'Champagne Couple Dinner', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 15000.00),
(101, 101, 'The Manali Inn', 'Manali', 4, 30, 'Superior Family Room', 'Full Board Plan', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 8000.00),
(102, 102, 'Solang Valley Resort', 'Manali', 4, 25, 'Luxury Tent House', 'BBQ & Bonfire Night', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 12000.00),
(103, 103, 'Johnson Lodge & Spa', 'Manali', 4, 18, 'Heritage Pine Room', 'European Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 7500.00),
(104, 104, 'Snow Valley Resorts', 'Manali', 4, 40, 'Snow View Premier', 'Skiers Power Breakfast', 'https://images.unsplash.com/photo-1611605645733-469b669f987f?q=80&w=1000&auto=format&fit=crop', 9500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. MANALI ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Solang Valley Paragliding', 'Soar high above the valley and witness breathtaking views of the Dhauladhar range.', 'Manali', 'Solang Valley', '09:00:00', '16:00:00', '30 Mins', 3500.00, 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Rohtang Pass Snow Tour', 'A thrilling jeep safari to the high-altitude pass for skiing and stunning snow views.', 'Manali', 'Rohtang Pass', '07:30:00', '15:30:00', '8 Hours', 5500.00, 'https://images.unsplash.com/photo-1626245914511-cfa444d1314a?q=80&w=1000&auto=format&fit=crop'),
('Beas River White Water Rafting', 'Navigate the icy rapids of the Beas River with experienced guides.', 'Manali', 'Pirdi to Jhiri', '10:00:00', '14:00:00', '4 Hours', 2500.00, 'https://images.unsplash.com/photo-1590761596205-594285e6cbaf?q=80&w=1000&auto=format&fit=crop'),
('Hadimba Temple Spiritual Walk', 'A peaceful walk through the ancient deodar cedar forests to the iconic temple.', 'Manali', 'Dhungri Van Vihar', '08:00:00', '10:00:00', '2 Hours', 100.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Old Manali Cafe Crawl', 'Discover the best riverside cafes with amazing food, live music, and mountain views.', 'Manali', 'Club House Road', '17:00:00', '22:00:00', '5 Hours', 2000.00, 'https://images.unsplash.com/photo-1593181629936-11c609b8db9b?q=80&w=1000&auto=format&fit=crop'),
('Jogini Waterfalls Trek', 'A scenic trek through apple orchards and pine trees to the cascading Jogini falls.', 'Manali', 'Vashisht', '09:00:00', '13:00:00', '4 Hours', 500.00, 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1000&auto=format&fit=crop'),
('Vashisht Hot Spring Dip', 'Rejuvenate your body with a dip in the natural sulfurous hot springs in Vashisht.', 'Manali', 'Vashisht Village', '07:00:00', '20:00:00', '1 Hour', 0.00, 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1000&auto=format&fit=crop'),
('Solang Skiing Lessons', 'Basic to advanced skiing training session with professional mountain instructors.', 'Manali', 'Solang Slopes', '10:00:00', '15:00:00', '5 Hours', 2500.00, 'https://images.unsplash.com/photo-1611605645733-469b669f987f?q=80&w=1000&auto=format&fit=crop');

-- 4. MANALI FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Hadimba Devi Temple', 'Manali', 'A unique four-story wooden temple surrounded by a thick cedar forest, dating back to 1553.', 'Historical/Religious', 'Dhungri', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Solang Valley', 'Manali', 'Known as the Adventure Valley, famous for its grand slopes and year-round adventure sports.', 'Natural/Adventure', 'Burwa', 'https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1000&auto=format&fit=crop'),
('Rohtang Pass', 'Manali', 'A high-altitude mountain pass connecting the Kullu Valley with the Lahaul and Spiti Valleys.', 'Mountain Pass', 'Manali-Leh Highway', 'https://images.unsplash.com/photo-1626245914511-cfa444d1314a?q=80&w=1000&auto=format&fit=crop'),
('Jogini Waterfalls', 'Manali', 'A beautiful cascade falling from a height of 150ft, popular for trekking and scenic views.', 'Natural/Waterfall', 'Vashisht', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1000&auto=format&fit=crop'),
('Old Manali', 'Manali', 'A bohemian part of the town famous for its hippie culture, wooden houses, and riverside cafes.', 'bohemian/Heritage', 'Across Manali Bridge', 'https://images.unsplash.com/photo-1593181629936-11c609b8db9b?q=80&w=1000&auto=format&fit=crop'),
('Vashisht Temple', 'Manali', 'A 4000-year-old temple dedicated to Sage Vashisht, famous for its natural hot sulfur springs.', 'Religious/Natural', 'Vashisht Village', 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- WEST BENGAL TRAVEL DATA 
-- =========================================================================

-- 1. WEST BENGAL PACKAGES (p_id 105-112)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(105, 'Kolkata Heritage & Culture Walk', 'West Bengal', 3, 2, 6999.00, 'Holiday', 'Budget', 'Experience the soul of Kolkata with its colonial architecture, iconic bridges, and vibrant street food.', 3, 'https://images.unsplash.com/photo-1558431382-27e30d45a25e?q=80&w=1000&auto=format&fit=crop', TRUE),
(106, 'Darjeeling Tea Garden Romance', 'West Bengal', 4, 3, 24999.00, 'Honeymoon', 'Premium', 'A romantic getaway to the world-famous tea gardens of Darjeeling with stunning Kanchenjunga views.', 5, 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop', TRUE),
(107, 'Sunderbans Mangrove Safari', 'West Bengal', 3, 2, 12999.00, 'Adventure', 'Standard', 'Explore the world s largest mangrove forest, home to the elusive Royal Bengal Tiger and diverse wildlife.', 4, 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop', TRUE),
(108, 'Kalimpong Hill Station Escape', 'West Bengal', 4, 3, 15499.00, 'Family', 'Standard', 'A peaceful family retreat to the scenic hills of Kalimpong, famous for its orchids and monasteries.', 4, 'https://images.unsplash.com/photo-1590059533318-7b4946323c96?q=80&w=1000&auto=format&fit=crop', TRUE),
(109, 'Shantiniketan Art & Soul Path', 'West Bengal', 3, 2, 9999.00, 'Holiday', 'Budget', 'Immerse yourself in the world of Rabindranath Tagore at the famous Vishva Bharati University.', 3, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop', TRUE),
(110, 'Digha Beachside Bliss', 'West Bengal', 3, 2, 8499.00, 'Family', 'Budget', 'Relax at the popular crescent-shaped beaches of Digha with fresh seafood and sea views.', 3, 'https://images.unsplash.com/photo-1583212292454-1fe6229603b7?q=80&w=1000&auto=format&fit=crop', TRUE),
(111, 'Dooars Forest & Wilderness', 'West Bengal', 5, 4, 21999.00, 'Adventure', 'Premium', 'Discover the rich biodiversity of the Dooars region with elephant safaris and jungle camps.', 5, 'https://images.unsplash.com/photo-1547407139-3c921a66005c?q=80&w=1000&auto=format&fit=crop', TRUE),
(112, 'Murshidabad Historical Legacy', 'West Bengal', 3, 2, 11499.00, 'Holiday', 'Standard', 'Explore the regal history of Bengal with its magnificent palaces, mosques, and gardens.', 4, 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. WEST BENGAL HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(105, 105, 'The Oberoi Grand Kolkata', 'West Bengal', 5, 20, 'Heritage Grand Room', 'Bengali Royal Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 15000.00),
(106, 106, 'The Elgin Darjeeling', 'West Bengal', 5, 15, 'Luxury Manor Suite', 'Himalayan High Tea Plan', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 12500.00),
(107, 107, 'Sunderban Tiger Camp', 'West Bengal', 4, 30, 'Executive Jungle Cottage', 'All Meals Included', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?q=80&w=1000&auto=format&fit=crop', 8000.00),
(108, 108, 'The Windamere Hotel', 'West Bengal', 4, 25, 'Premium Hill View', 'Continental Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 7500.00),
(109, 109, 'Park Guest House Shantiniketan', 'West Bengal', 3, 40, 'Traditional Art Room', 'Local Breakfast Choice', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 4500.00),
(110, 110, 'Hotel Sea Hawk Digha', 'West Bengal', 3, 35, 'Deluxe Sea Facing', 'Fresh Seafood Plan', 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=1000&auto=format&fit=crop', 5500.00),
(111, 111, 'Sinclairs Retreat Dooars', 'West Bengal', 4, 20, 'Garden Forest Villa', 'Buffet Breakfast & Dinner', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 9500.00),
(112, 112, 'The Palace Murshidabad', 'West Bengal', 4, 18, 'Nizam Heritage Suite', 'Nawabi Breakfast Plan', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 8500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. WEST BENGAL ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Victoria Memorial Heritage Walk', 'Discover the history of British Raj with a guided tour of this marble masterpiece.', 'West Bengal', 'Queens Way', '10:00:00', '13:00:00', '3 Hours', 500.00, 'https://images.unsplash.com/photo-1558431382-27e30d45a25e?q=80&w=1000&auto=format&fit=crop'),
('Howrah Bridge Ferry Ride', 'A scenic boat ride on the Hooghly river with close-up views of the iconic bridge.', 'West Bengal', 'Fairlie Ghat', '16:30:00', '18:30:00', '2 Hours', 300.00, 'https://images.unsplash.com/photo-1558431382-27e30d45a25e?q=80&w=1000&auto=format&fit=crop'),
('Darjeeling Toy Train Journey', 'Experience the UNESCO heritage mountain railway through scenic tea gardens.', 'West Bengal', 'Darjeeling Station', '09:00:00', '15:00:00', '6 Hours', 1500.00, 'https://images.unsplash.com/photo-1540611025311-01df3cef54b5?q=80&w=1000&auto=format&fit=crop'),
('Sunderbans Boat Safari', 'A full-day water safari to spot crocodiles, monitor lizards, and the Royal Bengal Tiger.', 'West Bengal', 'Gadkhali', '07:00:00', '17:00:00', 'All Day', 4500.00, 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop'),
('Tiger Hill Sunrise View', 'Witness the spectacular sunrise over Mount Kanchenjunga from Darjeeling s highest point.', 'West Bengal', 'Tiger Hill', '04:00:00', '07:00:00', '3 Hours', 800.00, 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop'),
('Dakshineswar Temple Visit', 'Highly spiritual visit to the 19th-century Hindu temple dedicated to Bhavatarini.', 'West Bengal', 'Howrah-Kolkata', '07:00:00', '20:00:00', '2 Hours', 0.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Mother House Pilgrimage', 'A peaceful visit to the tomb and museum of Mother Teresa in the heart of Kolkata.', 'West Bengal', 'AJC Bose Road', '09:00:00', '12:30:00', '3.5 Hours', 0.00, 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop'),
('Science City Kolkata Tour', 'Explore the largest science center in the subcontinent with 3D shows and space theater.', 'West Bengal', 'EM Bypass', '10:00:00', '19:00:00', 'All Day', 1200.00, 'https://images.unsplash.com/photo-1566550970632-4d47442cae8a?q=80&w=1000&auto=format&fit=crop'),
('Baul Song Experience', 'Live folk music performance by the Bauls of Bengal in the serene Shantiniketan.', 'West Bengal', 'Shantiniketan', '18:00:00', '20:00:00', '2 Hours', 500.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop');

-- 4. WEST BENGAL FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Victoria Memorial', 'West Bengal', 'A large marble building in Kolkata, built between 1906 and 1921, dedicated to Queen Victoria.', 'Historical/Museum', 'Kolkata', 'https://images.unsplash.com/photo-1558431382-27e30d45a25e?q=80&w=1000&auto=format&fit=crop'),
('Howrah Bridge', 'West Bengal', 'The world-famous cantilever bridge on the Hooghly river, a primary landmark of Kolkata.', 'Historical/Bridge', 'Kolkata-Howrah', 'https://images.unsplash.com/photo-1558431382-27e30d45a25e?q=80&w=1000&auto=format&fit=crop'),
('Tiger Hill (Darjeeling)', 'West Bengal', 'Renowned for its panoramic sunrise views over Mount Everest and Mt. Kanchenjunga.', 'Peak/Viewpoint', 'Darjeeling Hills', 'https://images.unsplash.com/photo-1621255562768-d3f3531b782b?q=80&w=1000&auto=format&fit=crop'),
('Sunderbans National Park', 'West Bengal', 'UNESCO World Heritage Site and the world s largest coastal mangrove forest and tiger reserve.', 'National Park', 'South 24 Parganas', 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop'),
('Dakshineswar Kali Temple', 'West Bengal', 'A historic temple complex situated on the eastern bank of the Hooghly River.', 'Religious', 'Near Kolkata', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Belur Math', 'West Bengal', 'The headquarters of the Ramakrishna Mission, founded by Swami Vivekananda; known for its unique architecture.', 'Spiritual/Heritage', 'Howrah', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- DUBAI TRAVEL DATA 
-- =========================================================================

-- 1. DUBAI PACKAGES (p_id 113-120)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(113, 'Dubai Skyline Discovery', 'Dubai', 5, 4, 38999.00, 'Holiday', 'Standard', 'Explore the futuristic metropolis of Dubai, from the majestic Burj Khalifa to the world-famous Dubai Mall.', 4, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop', TRUE),
(114, 'Arabian Nights Desert Safari', 'Dubai', 3, 2, 12999.00, 'Adventure', 'Standard', 'A thrilling journey into the red dunes with dune bashing, camel rides, and traditional dinner under the stars.', 4, 'https://images.unsplash.com/photo-1451337516015-6b6e9a44a8a3?q=80&w=1000&auto=format&fit=crop', TRUE),
(115, 'Luxury Marina & Beach Honeymoon', 'Dubai', 5, 4, 49999.00, 'Honeymoon', 'Luxury', 'Celebrate love in the world s most luxurious hotels with private beaches and yacht cruises along the Marina.', 5, 'https://images.unsplash.com/photo-1546412414-e1885261bfdf?q=80&w=1000&auto=format&fit=crop', TRUE),
(116, 'Dubai Family Fun Adventure', 'Dubai', 6, 5, 34999.00, 'Family', 'Premium', 'A perfect family getaway covering Atlantis Aqua-venture, Dubai Parks & Resorts, and Burj Khalifa tours.', 4, 'https://images.unsplash.com/photo-1518684079-3c830dcef090?q=80&w=1000&auto=format&fit=crop', TRUE),
(117, 'The Ultimate Royal Suite Retreat', 'Dubai', 4, 3, 45999.00, 'Luxury', 'Luxury', 'Experience the pinnacle of royal hospitality at the world-famous Burj Al Arab and Burj Khalifa suites.', 5, 'https://images.unsplash.com/photo-1549294413-26f195200c16?q=80&w=1000&auto=format&fit=crop', TRUE),
(118, 'Downtown Dubai Explorer', 'Dubai', 4, 3, 21999.00, 'Holiday', 'Premium', 'Stay in the city center with easy access to the Dubai Fountain, Dubai Mall, and top city landmarks.', 4, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop', TRUE),
(119, 'Palm Jumeirah Luxury Escape', 'Dubai', 3, 2, 28999.00, 'Holiday', 'Premium', 'Experience the world s most famous man-made island with luxury beach resorts and private swimming pools.', 5, 'https://images.unsplash.com/photo-1528605248644-14dd04cb11c1?q=80&w=1000&auto=format&fit=crop', TRUE),
(120, 'Old Dubai Heritage Trail', 'Dubai', 3, 2, 8999.00, 'Holiday', 'Budget', 'Discover the soul of Dubai with a visit to the Gold Souk, Spice Souk, and a traditional Abra ride.', 3, 'https://images.unsplash.com/photo-1578308323226-068303f268f6?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. DUBAI HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(113, 113, 'Address Downtown Dubai', 'Dubai', 5, 20, 'Executive Fountain View', 'International Breakfast Buffet', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 12000.00),
(114, 114, 'Al Maha Desert Resort', 'Dubai', 5, 10, 'Bedouin Suite', 'Traditional Arabic Feast', 'https://images.unsplash.com/photo-1451337516015-6b6e9a44a8a3?q=80&w=1000&auto=format&fit=crop', 18000.00),
(115, 115, 'Atlantis The Palm', 'Dubai', 5, 30, 'Ocean Queen Suite', 'Michelin Star Dining', 'https://images.unsplash.com/photo-1546412414-e1885261bfdf?q=80&w=1000&auto=format&fit=crop', 22000.00),
(116, 116, 'Lapita Dubai Parks', 'Dubai', 4, 25, 'Premium Family Villa', 'Theme Park Pass Included', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 9500.00),
(117, 117, 'Burj Al Arab Jumeirah', 'Dubai', 5, 12, 'Royal Duplex Suite', 'Private Chef Breakfast', 'https://images.unsplash.com/photo-1549294413-26f195200c16?q=80&w=1000&auto=format&fit=crop', 45000.00),
(118, 118, 'Palace Downtown', 'Dubai', 5, 18, 'Luxury Lake View', 'Middle Eastern Buffet', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 11000.00),
(119, 119, 'Jumeirah Zabeel Saray', 'Dubai', 5, 15, 'Ottoman Palace Suite', 'Full Board Gourmet', 'https://images.unsplash.com/photo-1528605248644-14dd04cb11c1?q=80&w=1000&auto=format&fit=crop', 14000.00),
(120, 120, 'Sheraton Dubai Creek', 'Dubai', 4, 40, 'Classic Creekside Room', 'Heritage Breakfast Path', 'https://images.unsplash.com/photo-1578308323226-068303f268f6?q=80&w=1000&auto=format&fit=crop', 6000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. DUBAI ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Burj Khalifa Top Visit', 'Level 124/125 observation deck entry with breathtaking 360-degree views of the city.', 'Dubai', 'Downtown Dubai', '09:00:00', '23:00:00', '2 Hours', 3500.00, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop'),
('Desert Dunes Jeep Safari', 'Experience dune bashing, camel riding, and a sunset BBQ dinner with belly dance shows.', 'Dubai', 'Desert Conservation', '15:30:00', '21:30:00', '6 Hours', 4500.00, 'https://images.unsplash.com/photo-1451337516015-6b6e9a44a8a3?q=80&w=1000&auto=format&fit=crop'),
('Dubai Marina Yacht Cruise', 'A luxurious 2-hour private yacht cruise across the stunning Dubai Marina skyline.', 'Dubai', 'Marina Yacht Club', '17:00:00', '19:00:00', '2 Hours', 6500.00, 'https://images.unsplash.com/photo-1546412414-e1885261bfdf?q=80&w=1000&auto=format&fit=crop'),
('Atlantis Aqua-Venture Day', 'Access to the world s largest waterpark with thrilling slides and private beach access.', 'Dubai', 'Palm Jumeirah', '10:00:00', '18:00:00', 'All Day', 7500.00, 'https://images.unsplash.com/photo-1546412414-e1885261bfdf?q=80&w=1000&auto=format&fit=crop'),
('Museum of the Future Tour', 'Explore the world s most beautilful building and discover what the next century holds.', 'Dubai', 'Sheikh Zayed Road', '10:00:00', '19:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop'),
('Dubai Fountain Show Walk', 'Guided walk around the world s largest choreographed fountain system with light shows.', 'Dubai', 'Burj Lake', '18:00:00', '22:00:00', '2 Hours', 500.00, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop'),
('Traditional Souk Trail', 'Explore the Gold and Spice Souks with a traditional Abra ride across the Dubai Creek.', 'Dubai', 'Deira', '10:00:00', '14:00:00', '4 Hours', 1500.00, 'https://images.unsplash.com/photo-1578308323226-068303f268f6?q=80&w=1000&auto=format&fit=crop'),
('Ski Dubai Indoor Fun', 'Experience winter sports in the middle of the desert at the Mall of the Emirates.', 'Dubai', 'Sheikh Zayed Road', '11:00:00', '20:00:00', '5 Hours', 4000.00, 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop');

-- 4. DUBAI FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Burj Khalifa', 'Dubai', 'The world s tallest building, standing at 828 meters, a marvel of modern engineering.', 'Historical/Landmark', 'Downtown Dubai', 'https://images.unsplash.com/photo-1489516408517-0c0a15662682?q=80&w=1000&auto=format&fit=crop'),
('Palm Jumeirah', 'Dubai', 'A stunning man-made archipelago in the shape of a palm tree, featuring luxury resorts and residences.', 'Historical/Island', 'Jumeirah', 'https://images.unsplash.com/photo-1528605248644-14dd04cb11c1?q=80&w=1000&auto=format&fit=crop'),
('The Dubai Mall', 'Dubai', 'One of the world s largest shopping and entertainment destinations with over 1,200 stores.', 'Historical/Shopping', 'Downtown Dubai', 'https://images.unsplash.com/photo-1489516408517-0c0a15662682?q=80&w=1000&auto=format&fit=crop'),
('Burj Al Arab', 'Dubai', 'The world s only 7-star hotel, designed in the shape of a billowing sail on a private island.', 'Historical/Hotel', 'Umm Suqeim', 'https://images.unsplash.com/photo-1549294413-26f195200c16?q=80&w=1000&auto=format&fit=crop'),
('Museum of the Future', 'Dubai', 'An exhibition space for innovative and futuristic ideologies, services and products.', 'Historical/Museum', 'SZR', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop'),
('Dubai Creek', 'Dubai', 'A historic saltwater creek splitting the city into Deira and Bur Dubai, the heart of trade heritage.', 'Historical/Waterway', 'Old Dubai', 'https://images.unsplash.com/photo-1578308323226-068303f268f6?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- ANDAMAN & NICOBAR TRAVEL DATA 
-- =========================================================================

-- 1. ANDAMAN PACKAGES (p_id 121-128)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(121, 'Havelock Island Scuba Special', 'Andaman & Nicobar', 4, 3, 18999.00, 'Adventure', 'Standard', 'Dive into the crystal-clear waters of Havelock and witness the vibrant coral reefs and marine life.', 4, 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop', TRUE),
(122, 'Emerald Isle Honeymoon', 'Andaman & Nicobar', 5, 4, 42999.00, 'Honeymoon', 'Luxury', 'The perfect romantic getaway with private beach dinners, luxury resorts, and serene island vibes.', 5, 'https://images.unsplash.com/photo-1589197331516-4d845943444e?q=80&w=1000&auto=format&fit=crop', TRUE),
(123, 'Port Blair Heritage & Beaches', 'Andaman & Nicobar', 3, 2, 7499.00, 'Holiday', 'Budget', 'Explore the colonial history of Cellular Jail and relax at the scenic beaches of the capital city.', 3, 'https://images.unsplash.com/photo-1559128010-7c1ad6e1b6a5?q=80&w=1000&auto=format&fit=crop', TRUE),
(124, 'Neil Island Sunset Retreat', 'Andaman & Nicobar', 4, 3, 14999.00, 'Family', 'Standard', 'A peaceful retreat in Neil Island, known for its biodiversity, white sandy beaches, and lush greenery.', 4, 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop', TRUE),
(125, 'Andaman Luxury Cruise Explorer', 'Andaman & Nicobar', 6, 5, 48999.00, 'Luxury', 'Luxury', 'Travel between islands in style with premium cruise transfers and stays at top-tier island resorts.', 5, 'https://images.unsplash.com/photo-1540759786422-c6035ce57448?q=80&w=1000&auto=format&fit=crop', TRUE),
(126, 'Baratang Caves Adventure', 'Andaman & Nicobar', 4, 3, 12499.00, 'Adventure', 'Standard', 'Discover the limestone caves and mangrove creeks of Baratang Island for a unique wilderness experience.', 4, 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop', TRUE),
(127, 'Ross Island Leisure Escape', 'Andaman & Nicobar', 3, 2, 8999.00, 'Holiday', 'Budget', 'Visit the ruins of the British Admin headquarters on Ross Island and enjoy the deer-filled forests.', 3, 'https://images.unsplash.com/photo-1590059533318-7b4946323c96?q=80&w=1000&auto=format&fit=crop', TRUE),
(128, 'Island Hopper Family Tour', 'Andaman & Nicobar', 7, 6, 32999.00, 'Family', 'Premium', 'A complete island-hopping experience covering Port Blair, Havelock, and Neil Islands with fun activities.', 4, 'https://images.unsplash.com/photo-1506461883276-594a12b11cf3?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. ANDAMAN HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(121, 121, 'Taj Exotica Resort & Spa', 'Andaman & Nicobar', 5, 20, 'Luxury Villa', 'Beachfront Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 18000.00),
(122, 122, 'The Barefoot at Havelock', 'Andaman & Nicobar', 5, 15, 'Nicobari Villa', 'Organic Garden Meals', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 14500.00),
(123, 123, 'SeaShell Port Blair', 'Andaman & Nicobar', 4, 30, 'Deluxe Sea View', 'Continental Buffet', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 7500.00),
(124, 124, 'Summer Sands Beach Resort', 'Andaman & Nicobar', 4, 25, 'Neil Garden Suite', 'Half Board', 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=1000&auto=format&fit=crop', 8500.00),
(125, 125, 'Symphony Palms Beach Resort', 'Andaman & Nicobar', 5, 10, 'Palazzo Suite', 'Full Board Gourmet', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 16000.00),
(126, 126, 'Coral Reef Resort', 'Andaman & Nicobar', 4, 35, 'Premium Pool View', 'Buffet Breakfast', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 9000.00),
(127, 127, 'Sinclairs Bayview', 'Andaman & Nicobar', 4, 22, 'Bayfront Room', 'Traditional Island Meals', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 7000.00),
(128, 128, 'Munjoh Ocean Resort', 'Andaman & Nicobar', 5, 18, 'Royal Ocean Suite', 'Cruise-side Breakfast', 'https://images.unsplash.com/photo-1544124499-58ec52ca40f4?q=80&w=1000&auto=format&fit=crop', 13000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. ANDAMAN ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Scuba Diving - Havelock', 'Discover the underwater paradise of the Andaman Sea with certified divers.', 'Andaman & Nicobar', 'Elephant Beach', '08:00:00', '13:00:00', '5 Hours', 4500.00, 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop'),
('Sea Walk at North Bay', 'Walk on the ocean floor and get surrounded by colored fish and corals.', 'Andaman & Nicobar', 'North Bay Island', '09:30:00', '14:30:00', '5 Hours', 3500.00, 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop'),
('Cellular Jail Light & Sound', 'A moving chronicle of India s freedom struggle told through laser and sound shows.', 'Andaman & Nicobar', 'Port Blair', '18:00:00', '20:00:00', '2 Hours', 500.00, 'https://images.unsplash.com/photo-1559128010-7c1ad6e1b6a5?q=80&w=1000&auto=format&fit=crop'),
('Parasailing at Elephant Beach', 'Fly across the emerald waters of Andaman and get bird s eye view of the islands.', 'Andaman & Nicobar', 'Havelock Island', '10:00:00', '15:00:00', '1 Hour', 3000.00, 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop'),
('Sunset Cruise (Neil Island)', 'Enjoy a scenic sunset boat ride with music and light refreshments.', 'Andaman & Nicobar', 'Neil Pier', '16:30:00', '18:30:00', '2 Hours', 2500.00, 'https://images.unsplash.com/photo-1534353473418-4cfa6c56fd38?q=80&w=1000&auto=format&fit=crop'),
('Dolphin Spotting Tour', 'A boat trip to spot high-spirited dolphins in their natural habitat.', 'Andaman & Nicobar', 'Port Blair Coast', '06:00:00', '09:00:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1540759786422-c6035ce57448?q=80&w=1000&auto=format&fit=crop'),
('Glass Bottom Boat Ride', 'Witness the coral treasures from a safe, glass-bottomed boat perfect for non-swimmers.', 'Andaman & Nicobar', 'Jolly Buoy', '09:00:00', '12:00:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop'),
('Bioscience Night Tour', 'A rare night trek to witness bioluminescent phytoplankton on the island beaches.', 'Andaman & Nicobar', 'Havelock East', '20:00:00', '22:00:00', '2 Hours', 2000.00, 'https://images.unsplash.com/photo-1540759786422-c6035ce57448?q=80&w=1000&auto=format&fit=crop');

-- 4. ANDAMAN FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Radhanagar Beach', 'Andaman & Nicobar', 'Ranked among the best beaches in Asia, famous for its curved shoreline and spectacular sunsets.', 'Beach/Natural', 'Havelock Island', 'https://images.unsplash.com/photo-1589197331516-4d845943444e?q=80&w=1000&auto=format&fit=crop'),
('Cellular Jail', 'Andaman & Nicobar', 'A former colonial prison used by the British to exile political prisoners to the remote archipelago.', 'Historical/Heritage', 'Port Blair', 'https://images.unsplash.com/photo-1559128010-7c1ad6e1b6a5?q=80&w=1000&auto=format&fit=crop'),
('Ross Island', 'Andaman & Nicobar', 'Once the administrative headquarters for the British, now a ruins-filled island with deer and peacocks.', 'Historical/Island', 'Port Blair Outskirts', 'https://images.unsplash.com/photo-1590059533318-7b4946323c96?q=80&w=1000&auto=format&fit=crop'),
('Elephant Beach', 'Andaman & Nicobar', 'A destination famous for its vibrant coral reefs and a wide range of water sports.', 'Beach/Coral', 'Havelock Island', 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop'),
('Bharatpur Beach', 'Andaman & Nicobar', 'Known as the coral capital of Andaman, offering glass-bottom boat rides and scuba diving.', 'Beach/Reef', 'Neil Island', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop'),
('Baratang Limestone Caves', 'Andaman & Nicobar', 'Unique sedimentary rock formations hidden deep within the mangrove forests of Baratang.', 'Natural/Cave', 'Baratang Island', 'https://images.unsplash.com/photo-1582239611681-42001bb05634?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- PARIS TRAVEL DATA 
-- =========================================================================

-- 1. PARIS PACKAGES (p_id 129-136)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(129, 'Classic Paris Heritage Tour', 'Paris', 3, 2, 12999.00, 'Holiday', 'Standard', 'Discover the timeless beauty of Paris, from the iconic Eiffel Tower to the historic streets of the Latin Quarter.', 4, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop', TRUE),
(130, 'Romantic Seine Honeymoon', 'Paris', 5, 4, 45999.00, 'Honeymoon', 'Luxury', 'The ultimate romantic escape with luxury stays, sunset cruises on the Seine, and private dinner at the Eiffel Tower.', 5, 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop', TRUE),
(131, 'Louvre & Art Collector s Path', 'Paris', 4, 3, 22999.00, 'Holiday', 'Premium', 'Immerse yourself in world-class art at the Louvre, Mus e d dOrsay, and the vibrant galleries of Montmartre.', 4, 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop', TRUE),
(132, 'Disneyland Paris Family Magic', 'Paris', 5, 4, 38999.00, 'Family', 'Premium', 'A magical family adventure with multi-day passes to Disneyland Paris and stays at themed Disney resorts.', 4, 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', TRUE),
(133, 'Parisian Luxury Fashion Escape', 'Paris', 3, 2, 49999.00, 'Luxury', 'Luxury', 'Experience the pinnacle of high fashion with private shopping tours on Avenue Montaigne and stays at palace hotels.', 5, 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', TRUE),
(134, 'Montmartre Bohemian Discovery', 'Paris', 3, 2, 10499.00, 'Holiday', 'Budget', 'Explore the artistic heart of Paris with its cobbled streets, Sacr -C ur basilica, and cozy bistros.', 3, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop', TRUE),
(135, 'Versailles Royal Experience', 'Paris', 4, 3, 28999.00, 'Holiday', 'Premium', 'A grand journey exploring the opulent Palace of Versailles and its breathtaking gardens beyond the city center.', 5, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop', TRUE),
(136, 'Paris Scenic Biking Adventure', 'Paris', 4, 3, 14999.00, 'Adventure', 'Standard', 'See Paris from a different perspective with guided bike tours along the Seine and through hidden park trails.', 4, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. PARIS HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(129, 129, 'H tel Ritz Paris', 'Paris', 5, 10, 'Palace Suite', 'Grand Parisian Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 45000.00),
(130, 130, 'Le Meurice', 'Paris', 5, 15, 'Tuileries View Suite', 'Champagne Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 38000.00),
(131, 131, 'Pullman Paris Eiffel Tower', 'Paris', 4, 25, 'Balcony Eiffel View', 'French Buffet Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 12000.00),
(132, 132, 'Disneyland Hotel', 'Paris', 5, 20, 'Castle Club Room', 'Disney Character Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 15000.00),
(133, 133, 'Shangri-La Paris', 'Paris', 5, 12, 'Royal Suite Terrace', 'Private Terrace Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 42000.00),
(134, 134, 'H tel Particulier Montmartre', 'Paris', 4, 8, 'Garden Junior Suite', 'Bistro Style Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 9500.00),
(135, 135, 'Trianon Palace Versailles', 'Paris', 5, 18, 'Pavilion Suite', 'Royal Garden Meals', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 11000.00),
(136, 136, 'H tel Les Deux Gares', 'Paris', 3, 22, 'Classic Art Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 6500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. PARIS ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Eiffel Tower Summit Visit', 'Skip the line entry to the summit for breathtaking panoramic views of Paris.', 'Paris', 'Champ de Mars', '09:00:00', '23:00:00', '3 Hours', 3500.00, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('Louvre Museum Masterpieces Tour', 'Guided tour of the world s largest art museum including Mona Lisa and Venus de Milo.', 'Paris', 'Palais Royal', '10:00:00', '18:00:00', '4 Hours', 4500.00, 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop'),
('Seine River Dinner Cruise', 'Enjoy a three-course French meal while cruising past illuminated Paris landmarks.', 'Paris', 'Port de la Bourdonnais', '20:00:00', '22:30:00', '2.5 Hours', 6500.00, 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop'),
('Disneyland Paris Full-Day Pass', 'Experience magical worlds with access to both Disneyland Park and Walt Disney Studios.', 'Paris', 'Marne-la-Vall e', '10:00:00', '20:00:00', 'All Day', 8500.00, 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop'),
('Montmartre Artists Walk', 'A guided walk through the historic artistic neighborhood, visit Sacr -C ur and Place du Tertre.', 'Paris', 'Montmartre', '14:00:00', '17:00:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('Versailles Garden & Palace Skip-the-Line', 'Explore the opulent Grand Apartments and the Hall of Mirrors with faster entry.', 'Paris', 'Versailles', '09:00:00', '17:30:00', '6 Hours', 3000.00, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('Latin Quarter Food Tour', 'Savor authentic French cheese, wine, and pastries in the historic heart of Paris.', 'Paris', '5th Arrondissement', '11:00:00', '14:30:00', '3.5 Hours', 5500.00, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('Moulin Rouge Cabaret Show', 'Witness the world s most famous cabaret show with champagne and spectacular dances.', 'Paris', 'Pigalle', '21:00:00', '23:30:00', '2.5 Hours', 9500.00, 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop');

-- 4. PARIS FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Eiffel Tower', 'Paris', 'The global cultural icon of France and one of the most recognizable structures in the world.', 'Historical/Landmark', 'Champ de Mars', 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('The Louvre', 'Paris', 'The world s most-visited museum and a historic monument in Paris, home to the Mona Lisa.', 'Historical/Museum', 'City Center', 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop'),
('Arc de Triomphe', 'Paris', 'One of the most famous monuments in Paris, standing at the western end of the Champs- lys es.', 'Historical/Monument', 'Place Charles de Gaulle', 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('Sacr -C ur Basilica', 'Paris', 'A Roman Catholic church and minor basilica, dedicated to the Sacred Heart of Jesus, in Montmartre.', 'Historical/Church', 'Montmartre', 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('Champs- lys es', 'Paris', 'An avenue in the 8th arrondissement of Paris, known for its theatres, caf s, and luxury shops.', 'Shopping/Street', '8th Arrondissement', 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop'),
('Notre-Dame Cathedral', 'Paris', 'A medieval Catholic cathedral on the  le de la Cit  in the fourth arrondissement of Paris.', 'Historical/Church', ' le de la Cit ', 'https://images.unsplash.com/photo-1502602898657-3e917247a383?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- JAPAN TRAVEL DATA 
-- =========================================================================

-- 1. JAPAN PACKAGES (p_id 137-144)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(137, 'Timeless Traditions of Kyoto', 'Japan', 5, 4, 34999.00, 'Holiday', 'Standard', 'Explore the cultural heart of Japan with its thousands of temples, traditional tea houses, and serene gardens.', 4, 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop', TRUE),
(138, 'Tokyo Neon Lights & Culture', 'Japan', 4, 3, 28999.00, 'Holiday', 'Premium', 'Experience the electric energy of Tokyo, from the bustling Shibuya Crossing to the peaceful Meiji Shrine.', 4, 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?q=80&w=1000&auto=format&fit=crop', TRUE),
(139, 'Cherry Blossom Romantic Trail', 'Japan', 6, 5, 45999.00, 'Honeymoon', 'Luxury', 'Witness the breathtaking pink canopies of Sakura in the most romantic spots across Kyoto and Tokyo.', 5, 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop', TRUE),
(140, 'Mount Fuji Adventure Trek', 'Japan', 3, 2, 19999.00, 'Adventure', 'Standard', 'Embark on a journey to the iconic Mount Fuji, exploring the Five Lakes and scenic mountain trails.', 4, 'https://images.unsplash.com/photo-1490806678282-46295154ed21?q=80&w=1000&auto=format&fit=crop', TRUE),
(141, 'Osaka Foodie Paradise Tour', 'Japan', 4, 3, 24999.00, 'Family', 'Standard', 'Savor the incredible flavors of Osaka, the kitchen of Japan, with street food tours and castle visits.', 4, 'https://images.unsplash.com/photo-1590559899731-13b061d36d8b?q=80&w=1000&auto=format&fit=crop', TRUE),
(142, 'Zen Garden & Onsen Retreat', 'Japan', 5, 4, 38999.00, 'Luxury', 'Luxury', 'Find peace and tranquility in authentic Ryokans with private hot spring baths and Zen meditation sessions.', 5, 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', TRUE),
(143, 'Bullet Train Express Experience', 'Japan', 7, 6, 42999.00, 'Holiday', 'Premium', 'Travel across Japan in style with Shinkansen passes, visiting Tokyo, Kyoto, Nara, and Hiroshima.', 4, 'https://images.unsplash.com/photo-1503899036084-c55cdd92da26?q=80&w=1000&auto=format&fit=crop', TRUE),
(144, 'Samurai Heritage & Coastal Soul', 'Japan', 5, 4, 31999.00, 'Holiday', 'Premium', 'Discover the warrior history in Kanazawa and the coastal beauty of the Japanese Sea.', 5, 'https://images.unsplash.com/photo-1528164344705-47542687990d?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. JAPAN HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(137, 137, 'Hoshinoya Kyoto Ryokan', 'Japan', 5, 10, 'Luxury Riverside Suite', 'Kaiseki Dinner & Breakfast', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 22000.00),
(138, 138, 'Park Hyatt Tokyo', 'Japan', 5, 20, 'Park View Room', 'Panoramic City Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 18000.00),
(139, 139, 'The Ritz-Carlton Kyoto', 'Japan', 5, 15, 'Sakura Garden View', 'Champagne Terrace Meal', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 25000.00),
(140, 140, 'Fujikawaguchiko Onsen Resort', 'Japan', 4, 25, 'Mount Fuji View Suite', 'Traditional Onsen Buffet', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 11000.00),
(141, 141, 'Conrad Osaka', 'Japan', 5, 30, 'Executive Sky Suite', 'Osaka Specialty Feast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 14000.00),
(142, 142, 'Gora Kadan Ryokan', 'Japan', 5, 8, 'Private Onsen Villa', 'Gourmet Kaiseki Experience', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 28000.00),
(143, 143, 'Swiss tel Nankai Osaka', 'Japan', 4, 40, 'Grand Advantage Room', 'International Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 9500.00),
(144, 144, 'ANA Crowne Plaza Kanazawa', 'Japan', 4, 35, 'Samurai Heritage Suite', 'Traditional Japanese Path', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 8500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. JAPAN ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Kyoto Tea Ceremony', 'A meditative traditional practice of preparing and drinking matcha green tea.', 'Japan', 'Gion District', '10:00:00', '12:00:00', '2 Hours', 2500.00, 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop'),
('Tokyo Akihabara Tour', 'Explore the electric town of Tokyo, famous for anime, gaming, and tech culture.', 'Japan', 'Akihabara', '11:00:00', '15:00:00', '4 Hours', 1500.00, 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?q=80&w=1000&auto=format&fit=crop'),
('Mount Fuji Panoramic Trip', 'A guided trip to the 5th station of Mount Fuji with lake cruises and ropeway rides.', 'Japan', 'Hakone', '08:00:00', '17:00:00', '9 Hours', 5500.00, 'https://images.unsplash.com/photo-1490806678282-46295154ed21?q=80&w=1000&auto=format&fit=crop'),
('Shinkansen Bullet Train Trip', 'Experience the world s smoothest and fastest train ride across the Japanese countryside.', 'Japan', 'Tokyo Station', '09:00:00', '11:30:00', '2.5 Hours', 7500.00, 'https://images.unsplash.com/photo-1503899036084-c55cdd92da26?q=80&w=1000&auto=format&fit=crop'),
('Osaka Dotonbori Street Food', 'A night tour of Osaka s famous food street, savoring takoyaki, okonomiyaki, and more.', 'Japan', 'Dotonbori', '18:00:00', '21:00:00', '3 Hours', 3000.00, 'https://images.unsplash.com/photo-1590559899731-13b061d36d8b?q=80&w=1000&auto=format&fit=crop'),
('Nara Deer Park Visit', 'Interact with the friendly wild deer and visit the historic Todai-ji Temple.', 'Japan', 'Nara', '10:00:00', '14:00:00', '4 Hours', 1200.00, 'https://images.unsplash.com/photo-1524413840807-0c3cb6fa808d?q=80&w=1000&auto=format&fit=crop'),
('Fushimi Inari Shrine Hike', 'Walk through the thousands of vermilion torii gates stretching across the mountainside.', 'Japan', 'Kyoto', '07:00:00', '10:00:00', '3 Hours', 500.00, 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop'),
('Robot Restaurant Show Tokyo', 'A futuristic, high-energy dinner show with robots, lasers, and traditional drumming.', 'Japan', 'Shinjuku', '19:00:00', '21:00:00', '2 Hours', 6500.00, 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?q=80&w=1000&auto=format&fit=crop');

-- 4. JAPAN FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Mount Fuji', 'Japan', 'Japan s highest and most iconic peak, a sacred site and a symbol of the nation.', 'Historical/Mountain', 'Chubu Region', 'https://images.unsplash.com/photo-1490806678282-46295154ed21?q=80&w=1000&auto=format&fit=crop'),
('Fushimi Inari-taisha', 'Japan', 'Famous for its thousands of vermilion torii gates that frame the trails up the sacred mountain.', 'Historical/Shrine', 'Kyoto', 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop'),
('Senso-ji Temple', 'Japan', 'Tokyo s oldest and most significant Buddhist temple, located in the historic Asakusa district.', 'Historical/Temple', 'Tokyo', 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?q=80&w=1000&auto=format&fit=crop'),
('Osaka Castle', 'Japan', 'A majestic landmark surrounded by citadels, gates, turrets, and impressive stone walls.', 'Historical/Castle', 'Osaka', 'https://images.unsplash.com/photo-1590559899731-13b061d36d8b?q=80&w=1000&auto=format&fit=crop'),
('The Golden Pavilion (Kinkaku-ji)', 'Japan', 'A Zen temple whose top two floors are completely covered in gold leaf, set in a beautiful garden.', 'Historical/Temple', 'Kyoto', 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop'),
('Arashiyama Bamboo Grove', 'Japan', 'One of the most photographed sights in Kyoto, famous for its soaring stalks of green bamboo.', 'Historical/Natural', 'Kyoto', 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- LONDON TRAVEL DATA 
-- =========================================================================

-- 1. LONDON PACKAGES (p_id 145-152)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(145, 'Royal London Discovery', 'London', 4, 3, 24999.00, 'Holiday', 'Standard', 'Step into the heart of British history with visits to Buckingham Palace, the Tower of London, and Westminster Abbey.', 4, 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?q=80&w=1000&auto=format&fit=crop', TRUE),
(146, 'London Eye & Thames Romantic Escape', 'London', 3, 2, 18999.00, 'Honeymoon', 'Premium', 'Experience the city of lights with a romantic flight on the London Eye and a sunset dinner cruise on the Thames.', 5, 'https://images.unsplash.com/photo-1526129318478-62ed807ebdf9?q=80&w=1000&auto=format&fit=crop', TRUE),
(147, 'West End Theater & Culture Luxury', 'London', 5, 4, 45999.00, 'Luxury', 'Luxury', 'Enjoy premium seats at top West End shows, stay in historic luxury hotels, and dine at Michelin-starred restaurants.', 5, 'https://images.unsplash.com/photo-1546412414-e1885261bfdf?q=80&w=1000&auto=format&fit=crop', TRUE),
(148, 'London Family Fun & Magic', 'London', 6, 5, 32999.00, 'Family', 'Standard', 'A magical adventure for the whole family, including the Harry Potter Studio Tour and the Natural History Museum.', 4, 'https://images.unsplash.com/photo-1549413247-4981442c56a5?q=80&w=1000&auto=format&fit=crop', TRUE),
(149, 'British Museum & History Explorer', 'London', 4, 3, 15999.00, 'Holiday', 'Budget', 'A deep dive into world history and culture with expert-led tours of the British Museum and the Victorian archives.', 3, 'https://images.unsplash.com/photo-1518684079-3c830dcef090?q=80&w=1000&auto=format&fit=crop', TRUE),
(150, 'Greenwich & Maritime Heritage Trail', 'London', 3, 2, 8999.00, 'Adventure', 'Standard', 'Explore the naval history of Greenwich, stand on the Prime Meridian, and visit the historic Cutty Sark ship.', 4, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop', TRUE),
(151, 'London Skyline & Shard Luxury Stay', 'London', 3, 2, 49999.00, 'Luxury', 'Luxury', 'Savor the most spectacular panoramic views of London from your room at the Shard and enjoy rooftop dining.', 5, 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?q=80&w=1000&auto=format&fit=crop', TRUE),
(152, 'Shopping & Fashion on Oxford Street', 'London', 4, 3, 21999.00, 'Holiday', 'Premium', 'Indulge in a world-class shopping experience on Oxford Street, Regent Street, and the luxury boutiques of Mayfair.', 4, 'https://images.unsplash.com/photo-1520250624479-d0396497ceb8?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. LONDON HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(145, 145, 'The Savoy', 'London', 5, 12, 'Edwardian Luxury Room', 'Traditional English Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 35000.00),
(146, 146, 'Shangri-La The Shard', 'London', 5, 20, 'Premier City View Suite', 'Champagne Breakfast in the Sky', 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?q=80&w=1000&auto=format&fit=crop', 45000.00),
(147, 147, 'The Ritz London', 'London', 5, 10, 'Royal Palace Suite', 'Michelin Star Fine Dining', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 48000.00),
(148, 148, 'Sheraton Grand Park Lane', 'London', 5, 30, 'Art Deco Family Suite', 'English Afternoon Tea Included', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 15000.00),
(149, 149, 'The Bloomsbury Hotel', 'London', 4, 40, 'Classic Literary Room', 'Artisan Continental Buffet', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000&auto=format&fit=crop', 9500.00),
(150, 150, 'InterContinental Greenwich', 'London', 4, 25, 'Maritime Riverview Room', 'Sustainable River-side Breakfast', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop', 11000.00),
(151, 151, 'The Langham', 'London', 5, 15, 'Regency Luxury Suite', 'Traditional High Tea Path', 'https://images.unsplash.com/photo-1528605248644-14dd04cb11c1?q=80&w=1000&auto=format&fit=crop', 28000.00),
(152, 152, 'Radisson Blu Edwardian', 'London', 4, 50, 'Mayfair Fashion Suite', 'West End Gourmet Path', 'https://images.unsplash.com/photo-1578308323226-068303f268f6?q=80&w=1000&auto=format&fit=crop', 12000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. LONDON ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('London Eye Flight', 'Experience 360-degree views of the city from the world s most famous observation wheel.', 'London', 'South Bank', '10:00:00', '20:30:00', '30 Minutes', 3500.00, 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?q=80&w=1000&auto=format&fit=crop'),
('Tower of London History Tour', 'A guided tour of the historic fortress, home to the Crown Jewels and 1000 years of history.', 'London', 'Tower Hill', '09:00:00', '16:30:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1526129318478-62ed807ebdf9?q=80&w=1000&auto=format&fit=crop'),
('Thames River Dinner Cruise', 'Dine on the river while passing illuminated landmarks like Big Ben and Tower Bridge.', 'London', 'Westminster Pier', '19:30:00', '22:00:00', '2.5 Hours', 6500.00, 'https://images.unsplash.com/photo-1526129318478-62ed807ebdf9?q=80&w=1000&auto=format&fit=crop'),
('West End Musical Theater', 'Enjoy the magic of live theater with premium seating at world-class productions.', 'London', 'Covent Garden', '19:00:00', '22:00:00', '3 Hours', 7500.00, 'https://images.unsplash.com/photo-1546412414-e1885261bfdf?q=80&w=1000&auto=format&fit=crop'),
('British Museum Guided Path', 'Explore the treasures of world history, from Egyptian mummies to the Rosetta Stone.', 'London', 'Bloomsbury', '10:00:00', '17:00:00', '4 Hours', 1500.00, 'https://images.unsplash.com/photo-1518684079-3c830dcef090?q=80&w=1000&auto=format&fit=crop'),
('Buckingham Palace Change of Guard', 'Witness the iconic and colorful military ceremony outside the royal residence.', 'London', 'St. James s Park', '10:30:00', '12:00:00', '1.5 Hours', 500.00, 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop'),
('Greenwich Prime Meridian Walk', 'Stand at the center of world time and explore the Royal Observatory heritage.', 'London', 'Greenwich Park', '10:00:00', '16:00:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1507504031003-b417219a0fde?q=80&w=1000&auto=format&fit=crop'),
('Afternoon Tea at The Ritz', 'A quintessentially British experience with fine teas, scones, and finger sandwiches.', 'London', 'Piccadilly', '15:30:00', '17:30:00', '2 Hours', 4500.00, 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop');

-- 4. LONDON FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Big Ben & Westminster', 'London', 'The iconic clock tower and the heart of British democracy at the Palace of Westminster.', 'Historical/Landmark', 'Westminster', 'https://images.unsplash.com/photo-1526129318478-62ed807ebdf9?q=80&w=1000&auto=format&fit=crop'),
('The London Eye', 'London', 'The world s largest cantilevered observation wheel, offering stunning city panoramas.', 'Historical/Eye', 'South Bank', 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?q=80&w=1000&auto=format&fit=crop'),
('Tower Bridge', 'London', 'A historic combined bascule and suspension bridge, a global symbol of the city.', 'Historical/Bridge', 'Tower Hill', 'https://images.unsplash.com/photo-1526129318478-62ed807ebdf9?q=80&w=1000&auto=format&fit=crop'),
('Buckingham Palace', 'London', 'The official residence and administrative headquarters of the British monarch.', 'Historical/Royal', 'Westminster', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop'),
('British Museum', 'London', 'A world-famous institution dedicated to human history, art, and culture.', 'Historical/Museum', 'Bloomsbury', 'https://images.unsplash.com/photo-1518684079-3c830dcef090?q=80&w=1000&auto=format&fit=crop'),
('Piccadilly Circus', 'London', 'The bustling public space known for its video displays and neon signs in the West End.', 'Shopping/Plaza', 'West End', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- SRI LANKA TRAVEL DATA 
-- =========================================================================

-- 1. SRI LANKA PACKAGES (p_id 153-160)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(153, 'Sigiriya Rock & Ancient Heritage', 'Sri Lanka', 4, 3, 19999.00, 'Holiday', 'Standard', 'Climb the majestic Sigiriya Lion Rock and explore the ancient ruins of Polonnaruwa on this heritage-filled journey.', 4, 'https://images.unsplash.com/photo-1588598116712-16625cd4112e?q=80&w=1000&auto=format&fit=crop', TRUE),
(154, 'Mirissa Whale Watching & Beach Bliss', 'Sri Lanka', 3, 2, 12999.00, 'Adventure', 'Standard', 'Experience the thrill of whale watching in Mirissa and relax on the palm-fringed golden beaches of the south coast.', 4, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop', TRUE),
(155, 'Kandy Hills & Tea Garden Romance', 'Sri Lanka', 5, 4, 38999.00, 'Honeymoon', 'Luxury', 'Enjoy a romantic escape in the mist-laden hills of Kandy and Nuwara Eliya, surrounded by sprawling green tea estates.', 5, 'https://images.unsplash.com/photo-1552423814-248313ff3b00?q=80&w=1000&auto=format&fit=crop', TRUE),
(156, 'Yala Safari & Wildlife Expedition', 'Sri Lanka', 4, 3, 24999.00, 'Adventure', 'Premium', 'Get up close with leopards, elephants, and exotic birds on a thrilling jeep safari through Yala National Park.', 4, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop', TRUE),
(157, 'Colombo City & Coast Luxury', 'Sri Lanka', 3, 2, 29999.00, 'Luxury', 'Luxury', 'Experience the best of Colombo s luxury lifestyle with stays at premium beachfront hotels and colonial-era retreats.', 5, 'https://images.unsplash.com/photo-1586716075422-96537ce9be9c?q=80&w=1000&auto=format&fit=crop', TRUE),
(158, 'Galle Fort Heritage & Leisure', 'Sri Lanka', 4, 3, 17999.00, 'Family', 'Standard', 'Explore the historic Galle Fort, a UNESCO site, and enjoy family activities along the serene Unawatuna bay.', 4, 'https://images.unsplash.com/photo-1562601579-599dec55471f?q=80&w=1000&auto=format&fit=crop', TRUE),
(159, 'Ella Mountain Escape & Hiking', 'Sri Lanka', 3, 2, 10999.00, 'Adventure', 'Budget', 'Hike the Little Adam s Peak and enjoy the breathtaking views from Nine Arch Bridge in the charming village of Ella.', 3, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop', TRUE),
(160, 'Trincomalee Sunrise & Snorkeling', 'Sri Lanka', 5, 4, 21999.00, 'Holiday', 'Premium', 'Discover the pristine white sands of Nilaveli and enjoy world-class snorkeling around Pigeon Island.', 5, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. SRI LANKA HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(153, 153, 'Heritance Kandalama', 'Sri Lanka', 5, 20, 'Luxury Forest Suite', 'Tropical Breakfast Buffet', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 12000.00),
(154, 154, 'Mandara Resort Mirissa', 'Sri Lanka', 4, 15, 'Ocean View Suite', 'Coastal Seafood Path', 'https://images.unsplash.com/photo-1540333333246-34ca477a339a?q=80&w=1000&auto=format&fit=crop', 7500.00),
(155, 155, 'Grand Hotel Nuwara Eliya', 'Sri Lanka', 5, 10, 'Victorian Heritage Suite', 'High Tea & English Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 14000.00),
(156, 156, 'Cinnamon Wild Yala', 'Sri Lanka', 4, 25, 'Jungle Chalet', 'Wilderness Buffet Meal', 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', 11000.00),
(157, 157, 'The Kingsbury Colombo', 'Sri Lanka', 5, 30, 'Executive Ocean Room', 'Gourmet International Path', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 15000.00),
(158, 158, 'Amari Galle', 'Sri Lanka', 5, 18, 'Luxury Sea Suite', 'Traditional Sri Lankan Feast', 'https://images.unsplash.com/photo-1528605248644-14dd04cb11c1?q=80&w=1000&auto=format&fit=crop', 13000.00),
(159, 159, '98 Acres Resort Ella', 'Sri Lanka', 5, 12, 'Scenic Green Villa', 'Mountain-side Organic Meals', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 16000.00),
(160, 160, 'Trinco Blu by Cinnamon', 'Sri Lanka', 4, 35, 'Beachfront Chalet', 'Sunrise Buffet Path', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 9500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. SRI LANKA ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Sigiriya Rock Hike', 'A guided ascent of the ancient Lion Rock fortress with breathtaking palace ruins.', 'Sri Lanka', 'Sigiriya', '07:00:00', '11:00:00', '4 Hours', 3500.00, 'https://images.unsplash.com/photo-1588598116712-16625cd4112e?q=80&w=1000&auto=format&fit=crop'),
('Mirissa Whale Watching Boat', 'Set sail to witness the majestic blue whales and dolphins in their natural habitat.', 'Sri Lanka', 'Mirissa Coast', '06:30:00', '11:30:00', '5 Hours', 4500.00, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop'),
('Kandy Garden Tea Walk', 'Walk through lush tea estates and learn about the world-famous Ceylon tea process.', 'Sri Lanka', 'Kandy Hills', '09:00:00', '13:00:00', '4 Hours', 1500.00, 'https://images.unsplash.com/photo-1552423814-248313ff3b00?q=80&w=1000&auto=format&fit=crop'),
('Yala Wildlife Jeep Safari', 'A thrilling 4x4 safari through the dry-zone forest to spot leopards and wild elephants.', 'Sri Lanka', 'Yala National Park', '14:30:00', '18:30:00', '4 Hours', 5500.00, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop'),
('Galle Heritage Walk', 'Follow the ramparts of the historic Galle Fort and discover colonial architecture.', 'Sri Lanka', 'Galle Fort', '16:00:00', '18:30:00', '2.5 Hours', 1200.00, 'https://images.unsplash.com/photo-1562601579-599dec55471f?q=80&w=1000&auto=format&fit=crop'),
('Colombo Street Food Trail', 'Taste the authentic flavors of Sri Lanka, from Kottu Roti to hoppers on the street.', 'Sri Lanka', 'Galle Face Green', '18:00:00', '21:00:00', '3 Hours', 2000.00, 'https://images.unsplash.com/photo-1586716075422-96537ce9be9c?q=80&w=1000&auto=format&fit=crop'),
('Ella Scenic Train Journey', 'Experience one of the world s most beautiful rail routes through hills and tunnels.', 'Sri Lanka', 'Ella Station', '10:00:00', '13:00:00', '3 Hours', 3000.00, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop'),
('Pigeon Island Snorkeling', 'Explore the underwater treasures and colorful coral reefs of Pigeon Island.', 'Sri Lanka', 'Trincomalee', '09:00:00', '14:00:00', '5 Hours', 4000.00, 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop');

-- 4. SRI LANKA FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Sigiriya Lion Rock', 'Sri Lanka', 'An ancient rock fortress and palace ruin of tremendous archaeological significance.', 'Historical/Rock', 'Matale District', 'https://images.unsplash.com/photo-1588598116712-16625cd4112e?q=80&w=1000&auto=format&fit=crop'),
('Galle Dutch Fort', 'Sri Lanka', 'A historic fort first built by the Portuguese and then extensively fortified by the Dutch.', 'Historical/Heritage', 'Galle', 'https://images.unsplash.com/photo-1562601579-599dec55471f?q=80&w=1000&auto=format&fit=crop'),
('Nine Arch Bridge', 'Sri Lanka', 'A spectacular colonial-era bridge in Ella, famous for its nine arcs and lush surroundings.', 'Historical/Bridge', 'Ella Hills', 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop'),
('Temple of the Sacred Tooth', 'Sri Lanka', 'A major Buddhist shrine in Kandy that houses the relic of the tooth of the Buddha.', 'Historical/Religious', 'Kandy', 'https://images.unsplash.com/photo-1552423814-248313ff3b00?q=80&w=1000&auto=format&fit=crop'),
('Yala National Park', 'Sri Lanka', 'The most visited and second-largest national park in Sri Lanka, bordering the Indian Ocean.', 'Historical/Wildlife', 'Southern Province', 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop'),
('Radhanagar Beach', 'Sri Lanka', 'A golden sandy beach in Mirissa, famous for its curve shoreline and spectacular sunsets.', 'Beach/Natural', 'Mirissa', 'https://images.unsplash.com/photo-1544085311-11a028465b03?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- AUSTRALIA TRAVEL DATA 
-- =========================================================================

-- 1. AUSTRALIA PACKAGES (p_id 161-168)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(161, 'Sydney Opera House & Harbour Magic', 'Australia', 4, 3, 28999.00, 'Holiday', 'Standard', 'Explore the world-famous Sydney Opera House and enjoy a sunset cruise across the stunning Sydney Harbour.', 4, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', TRUE),
(162, 'Great Barrier Reef Diving Adventure', 'Australia', 5, 4, 39999.00, 'Adventure', 'Premium', 'Dive into the world s largest coral reef system, witnessing vibrant marine life and turquoise waters of Cairns.', 5, 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop', TRUE),
(163, 'Gold Coast Honeymoon & Surfs', 'Australia', 6, 5, 45999.00, 'Honeymoon', 'Luxury', 'Celebrate love with a luxury stay on the Gold Coast, featuring private cabanas, spa retreats, and endless beach walks.', 5, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', TRUE),
(164, 'Melbourne City & Arts Discovery', 'Australia', 3, 2, 18999.00, 'Holiday', 'Standard', 'Discover the artistic lanes of Melbourne, secret rooftop bars, and the historic Queen Victoria Market.', 4, 'https://images.unsplash.com/photo-1514395462725-fb4566210144?q=80&w=1000&auto=format&fit=crop', TRUE),
(165, 'Outback Safari & Uluru Sunrise', 'Australia', 4, 3, 34999.00, 'Adventure', 'Premium', 'Witness the spiritual heart of Australia with a sunrise camel trek and an unforgettable dinner under the stars at Uluru.', 4, 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?q=80&w=1000&auto=format&fit=crop', TRUE),
(166, 'Twelve Apostles Scenic Ocean Drive', 'Australia', 3, 2, 14999.00, 'Holiday', 'Budget', 'Drive along the spectacular Great Ocean Road and witness the limestone stacks of the Twelve Apostles at sunset.', 3, 'https://images.unsplash.com/photo-1510546020578-a35ad983d93c?q=80&w=1000&auto=format&fit=crop', TRUE),
(167, 'Whitsunday Islands Yacht Luxury', 'Australia', 7, 6, 49999.00, 'Luxury', 'Luxury', 'Sail through the pristine Whitsunday Islands on a private yacht and sink your toes into the white sands of Whitehaven Beach.', 5, 'https://images.unsplash.com/photo-1529108190281-9a4f620bc2d8?q=80&w=1000&auto=format&fit=crop', TRUE),
(168, 'Kangaroo Island Family Wildlife', 'Australia', 5, 4, 25999.00, 'Family', 'Standard', 'A wildlife adventure for the whole family, meeting kangaroos, koalas, and sea lions in their natural island habitat.', 4, 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. AUSTRALIA HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(161, 161, 'Park Hyatt Sydney', 'Australia', 5, 12, 'Opera View Suite', 'Gourmet Sydney Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 38000.00),
(162, 162, 'Pullman Reef Casino Cairns', 'Australia', 5, 20, 'Premium Ocean Suite', 'Seafood Buffet Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 12000.00),
(163, 163, 'Sheraton Grand Mirage Gold Coast', 'Australia', 5, 15, 'Lagoon View Suite', 'Champagne Beach Brunch', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 18000.00),
(164, 164, 'The Langham Melbourne', 'Australia', 5, 25, 'River View Suite', 'Artisan High Tea Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 14000.00),
(165, 165, 'Longitude 131 Uluru', 'Australia', 5, 10, 'Luxury Desert Tent', 'Outback Fine Dining', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 45000.00),
(166, 166, 'Deep Blue Hotel & Hot Springs', 'Australia', 4, 18, 'Ocean View Balcony', 'Coastal Buffet Meal', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 9500.00),
(167, 167, 'Qualia Hamilton Island', 'Australia', 5, 8, 'Windward Pavilion', 'Island Gourmet Path', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 49000.00),
(168, 168, 'Southern Ocean Lodge', 'Australia', 5, 12, 'Flinders Suite', 'Natural Local Produce Path', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 42000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. AUSTRALIA ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Sydney Harbour Bridge Climb', 'Experience the ultimate thrill of climbing the iconic bridge for 360-degree city views.', 'Australia', 'Sydney Bridge', '09:00:00', '12:00:00', '3 Hours', 9500.00, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('Great Barrier Reef Snorkel', 'A full-day trip to the outer reef with snorkeling and glass-bottom boat tours.', 'Australia', 'Cairns Reef', '08:30:00', '16:30:00', '8 Hours', 8500.00, 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop'),
('Uluru Camel Sunset Safari', 'Ride through the desert on a camel and witness the changing colors of Uluru at sunset.', 'Australia', 'Uluru Rock', '16:30:00', '19:00:00', '2.5 Hours', 4500.00, 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?q=80&w=1000&auto=format&fit=crop'),
('Melbourne Lane-way Street Art Tour', 'Explore the vibrant graffiti-filled lanes and hidden cafes of Australia s art capital.', 'Australia', 'Melbourne CBD', '10:00:00', '13:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1514395462725-fb4566210144?q=80&w=1000&auto=format&fit=crop'),
('Whitehaven Beach Helicopter Tour', 'A spectacular flight over the Heart Reef and landing on the world s whitest sands.', 'Australia', 'Whitsunday Islands', '11:00:00', '13:30:00', '2.5 Hours', 15000.00, 'https://images.unsplash.com/photo-1529108190281-9a4f620bc2d8?q=80&w=1000&auto=format&fit=crop'),
('Wildlife Coast Seal Cruise', 'Witness thousands of wild seals in their natural habitat at Phillip Island.', 'Australia', 'Phillip Island', '14:00:00', '16:00:00', '2 Hours', 3500.00, 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?q=80&w=1000&auto=format&fit=crop'),
('Kangaroo Island Explorer', 'A guided 4WD tour to see wild kangaroos, koalas, and the Remarkable Rocks.', 'Australia', 'Kangaroo Island', '09:00:00', '17:00:00', '8 Hours', 12000.00, 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?q=80&w=1000&auto=format&fit=crop'),
('Sydney Opera House Behind the Scenes', 'An exclusive tour of the theatres, dressing rooms, and secrets of this architectural marvel.', 'Australia', 'Bennelong Point', '10:00:00', '12:00:00', '2 Hours', 4500.00, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop');

-- 4. AUSTRALIA FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Sydney Opera House', 'Australia', 'A multi-venue performing arts centre and one of the 20th century s most famous buildings.', 'Historical/Landmark', 'Sydney Harbour', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('The Great Barrier Reef', 'Australia', 'The world s largest coral reef system, visible from outer space and home to diverse life.', 'Historical/Natural', 'Queensland Coast', 'https://images.unsplash.com/photo-1544551763-47a0159f963f?q=80&w=1000&auto=format&fit=crop'),
('Uluru (Ayers Rock)', 'Australia', 'A massive sandstone monolith in the heart of the Northern Territory s Red Centre.', 'Historical/Mountain', 'Northern Territory', 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?q=80&w=1000&auto=format&fit=crop'),
('The Twelve Apostles', 'Australia', 'A collection of limestone stacks off the shore of Port Campbell National Park.', 'Historical/Natural', 'Great Ocean Road', 'https://images.unsplash.com/photo-1510546020578-a35ad983d93c?q=80&w=1000&auto=format&fit=crop'),
('Blue Mountains', 'Australia', 'A rugged region west of Sydney known for dramatic scenery and the Three Sisters peaks.', 'Historical/Mountain', 'New South Wales', 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?q=80&w=1000&auto=format&fit=crop'),
('Bondi Beach', 'Australia', 'One of the most famous beaches in the world, iconic for its surf culture and golden sands.', 'Beach/Natural', 'Sydney', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- RUSSIA TRAVEL DATA 
-- =========================================================================

-- 1. RUSSIA PACKAGES (p_id 169-176)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(169, 'Moscow Imperial Grand Tour', 'Russia', 4, 3, 22999.00, 'Holiday', 'Standard', 'Discover the heart of Russia with a journey through the Red Square, the Kremlin, and the grand metro stations of Moscow.', 4, 'https://images.unsplash.com/photo-1513326738677-b964603b136d?q=80&w=1000&auto=format&fit=crop', TRUE),
(170, 'St. Petersburg White Nights Honeymoon', 'Russia', 5, 4, 42999.00, 'Honeymoon', 'Luxury', 'Experience the magic of the white nights in St. Petersburg, with private boat tours along the canals and visits to the Hermitage.', 5, 'https://images.unsplash.com/photo-1548834925-e48f8a27ae6f?q=80&w=1000&auto=format&fit=crop', TRUE),
(171, 'Lake Baikal Winter Adventure', 'Russia', 5, 4, 31999.00, 'Adventure', 'Premium', 'Explore the world s deepest lake in winter, featuring ice trekking, snowmobiling, and witnessing the crystal-clear blue ice.', 4, 'https://images.unsplash.com/photo-1551843073-4a9a5b6fcd5f?q=80&w=1000&auto=format&fit=crop', TRUE),
(172, 'Golden Ring Heritage Journey', 'Russia', 6, 5, 26999.00, 'Holiday', 'Standard', 'A traditional journey through the ancient towns of the Golden Ring, exploring wooden architecture and historic onion-domed churches.', 4, 'https://images.unsplash.com/photo-1520106212299-d99c443e4568?q=80&w=1000&auto=format&fit=crop', TRUE),
(173, 'Trans-Siberian Luxury Express', 'Russia', 7, 6, 49999.00, 'Luxury', 'Luxury', 'The ultimate rail journey from Moscow to Lake Baikal in a private luxury cabin, with gourmet meals and exclusive off-train excursions.', 5, 'https://images.unsplash.com/photo-1520106212299-d99c443e4568?q=80&w=1000&auto=format&fit=crop', TRUE),
(174, 'Sochi Coastal Family Fun', 'Russia', 5, 4, 28999.00, 'Family', 'Premium', 'Enjoy the sub-tropical climate of Sochi, with visits to the Olympic Park, sky-parks, and relaxing on the Black Sea coast.', 4, 'https://images.unsplash.com/photo-1561542320-9a18ce340d71?q=80&w=1000&auto=format&fit=crop', TRUE),
(175, 'Moscow & St. Petersburg Duo', 'Russia', 6, 5, 34999.00, 'Holiday', 'Premium', 'A comprehensive tour of Russia s two greatest cities, featuring the high-speed Sapsan train and all major landmarks.', 4, 'https://images.unsplash.com/photo-1547448415-e9f5b28e570d?q=80&w=1000&auto=format&fit=crop', TRUE),
(176, 'Kamchatka Volcano Explorer', 'Russia', 7, 6, 47999.00, 'Adventure', 'Premium', 'An epic adventure to the land of fire and ice, exploring active volcanoes, geysers, and hot springs in Kamchatka.', 5, 'https://images.unsplash.com/photo-1551843073-4a9a5b6fcd5f?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. RUSSIA HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(169, 169, 'Hotel Metropol Moscow', 'Russia', 5, 15, 'Grand Historical Suite', 'Tsar s Buffet Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 18000.00),
(170, 170, 'Belmond Grand Hotel Europe', 'Russia', 5, 10, 'Palace View Junior Suite', 'Caviar & Champagne Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 22000.00),
(171, 171, 'Baikal View Hotel', 'Russia', 4, 20, 'Lake Shore Chalet', 'Siberian Local Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 9500.00),
(172, 172, 'Suzdal Heritage Resort', 'Russia', 4, 18, 'Traditional Wooden Villa', 'Garden-to-Table Meals', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 7500.00),
(173, 173, 'The Carlton Moscow', 'Russia', 5, 12, 'Royal Kremlin Suite', 'Imperial Afternoon Tea Path', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 45000.00),
(174, 174, 'Radisson Collection Sochi', 'Russia', 5, 25, 'Sea View Executive Room', 'Mediterranean Coastal Buffet', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 14000.00),
(175, 175, 'Lotte Hotel St. Petersburg', 'Russia', 5, 15, 'Premier River Suite', 'Korean & Russian Fusion Breakfast', 'https://images.unsplash.com/photo-1528605248644-14dd04cb11c1?q=80&w=1000&auto=format&fit=crop', 19000.00),
(176, 176, 'Kamchatka Volcano Lodge', 'Russia', 4, 8, 'Thermal Spring Lodge', 'Explorers Hearty Meals', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 11000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. RUSSIA ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Red Square & Kremlin Private Tour', 'An exclusive guided tour of Russia s political and historical center, including the Armoury Chamber.', 'Russia', 'Moscow Centre', '09:00:00', '13:00:00', '4 Hours', 4500.00, 'https://images.unsplash.com/photo-1513326738677-b964603b136d?q=80&w=1000&auto=format&fit=crop'),
('Hermitage Museum Masterpieces', 'Explore one of the world s largest and oldest museums in the heart of St. Petersburg.', 'Russia', 'Winter Palace', '10:00:00', '15:00:00', '5 Hours', 3500.00, 'https://images.unsplash.com/photo-1548834925-e48f8a27ae6f?q=80&w=1000&auto=format&fit=crop'),
('Bolshoi Theatre Ballet Night', 'Experience a world-class ballet performance in the historic and grand Bolshoi Theatre.', 'Russia', 'Theatre Square', '19:00:00', '22:00:00', '3 Hours', 9500.00, 'https://images.unsplash.com/photo-1547448415-e9f5b28e570d?q=80&w=1000&auto=format&fit=crop'),
('Trans-Siberian Steam Train Path', 'A nostalgic journey on a steam train through the outskirts of Moscow with tea in traditional glasses.', 'Russia', 'Podmoskovye', '11:00:00', '14:00:00', '3 Hours', 5500.00, 'https://images.unsplash.com/photo-1520106212299-d99c443e4568?q=80&w=1000&auto=format&fit=crop'),
('Lake Baikal Ice Hovercraft', 'A unique adventure across the frozen Lake Baikal in a hovercraft, visiting the most scenic ice caves.', 'Russia', 'Listvyanka', '10:00:00', '14:00:00', '4 Hours', 7500.00, 'https://images.unsplash.com/photo-1551843073-4a9a5b6fcd5f?q=80&w=1000&auto=format&fit=crop'),
('Catherine Palace Amber Room Tour', 'Visit the opulent Summer Palace of the Tsars, famous for its magnificent gold-leaf Amber Room.', 'Russia', 'Pushkin', '09:00:00', '13:30:00', '4.5 Hours', 4000.00, 'https://images.unsplash.com/photo-1548834925-e48f8a27ae6f?q=80&w=1000&auto=format&fit=crop'),
('Matryoshka Doll Painting Class', 'Learn the traditional art of painting Russian nesting dolls in a cozy craft workshop.', 'Russia', 'Arbat Street', '15:00:00', '17:00:00', '2 Hours', 1500.00, 'https://images.unsplash.com/photo-1513326738677-b964603b136d?q=80&w=1000&auto=format&fit=crop'),
('Sochi Olympic Park Buggy Tour', 'Explore the massive complex built for the Winter Olympics on a fun guided buggy ride.', 'Russia', 'Adler', '14:00:00', '16:00:00', '2 Hours', 2500.00, 'https://images.unsplash.com/photo-1561542320-9a18ce340d71?q=80&w=1000&auto=format&fit=crop');

-- 4. RUSSIA FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Red Square', 'Russia', 'The historic heart of Moscow, surrounded by St. Basil s Cathedral and the Kremlin walls.', 'Historical/Landmark', 'Moscow', 'https://images.unsplash.com/photo-1513326738677-b964603b136d?q=80&w=1000&auto=format&fit=crop'),
('The State Hermitage Museum', 'Russia', 'A world-class art museum located in the grand Winter Palace of the Tsars.', 'Historical/Museum', 'St. Petersburg', 'https://images.unsplash.com/photo-1548834925-e48f8a27ae6f?q=80&w=1000&auto=format&fit=crop'),
('Saint Basil s Cathedral', 'Russia', 'An architectural masterpiece famous for its vibrant, multi-colored onion-shaped domes.', 'Historical/Church', 'Moscow', 'https://images.unsplash.com/photo-1547448415-e9f5b28e570d?q=80&w=1000&auto=format&fit=crop'),
('Lake Baikal', 'Russia', 'The world s deepest and oldest freshwater lake, a UNESCO World Heritage site.', 'Historical/Natural', 'Siberia', 'https://images.unsplash.com/photo-1551843073-4a9a5b6fcd5f?q=80&w=1000&auto=format&fit=crop'),
('Winter Palace', 'Russia', 'The official residence of the Russian monarchs from 1732 to 1917, an icon of baroque style.', 'Historical/Palace', 'St. Petersburg', 'https://images.unsplash.com/photo-1548834925-e48f8a27ae6f?q=80&w=1000&auto=format&fit=crop'),
('Peterhof Palace & Fountains', 'Russia', 'Known as the Russian Versailles, famous for its magnificent cascade of golden fountains.', 'Historical/Palace', 'Petergof', 'https://images.unsplash.com/photo-1548834925-e48f8a27ae6f?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- NEW YORK TRAVEL DATA 
-- =========================================================================

-- 1. NEW YORK PACKAGES (p_id 177-184)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(177, 'NYC Iconic Skyline & Times Square', 'New York', 3, 2, 24999.00, 'Holiday', 'Standard', 'Experience the bright lights of Times Square and the iconic skyline from the Top of the Rock observatory.', 4, 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?q=80&w=1000&auto=format&fit=crop', TRUE),
(178, 'Manhattan Romantic Luxury Escape', 'New York', 5, 4, 48999.00, 'Honeymoon', 'Luxury', 'Indulge in a romantic getaway with stays at 5-star hotels, carriage rides in Central Park, and Broadway VIP experiences.', 5, 'https://images.unsplash.com/photo-1485871904576-9d04199fc96a?q=80&w=1000&auto=format&fit=crop', TRUE),
(179, 'Broadway & Cultural Arts Path', 'New York', 4, 3, 32999.00, 'Holiday', 'Premium', 'Immerse yourself in theater with premium Broadway tickets and guided tours of the Met and MoMA.', 5, 'https://images.unsplash.com/photo-1533035353720-f1c6a75cd8ab?q=80&w=1000&auto=format&fit=crop', TRUE),
(180, 'NYC Family Fun & Adventure', 'New York', 5, 4, 38999.00, 'Family', 'Premium', 'A family adventure visiting the American Museum of Natural History, Bronx Zoo, and skating in Rockefeller Center.', 4, 'https://images.unsplash.com/photo-1522083165195-3424ed129620?q=80&w=1000&auto=format&fit=crop', TRUE),
(181, 'Statue of Liberty & Financial District Heritage', 'New York', 3, 2, 18999.00, 'Holiday', 'Standard', 'Discover the history of New York at the Statue of Liberty, Ellis Island, and the bustling Wall Street.', 4, 'https://images.unsplash.com/photo-1541807367-124019a79d02?q=80&w=1000&auto=format&fit=crop', TRUE),
(182, 'Brooklyn Bridge & Trendy Hipster Tour', 'New York', 4, 3, 14999.00, 'Adventure', 'Budget', 'Walk across the Brooklyn Bridge and explore the trendy boutiques, cafes, and street art of DUMBO and Williamsburg.', 3, 'https://images.unsplash.com/photo-1518391846015-55a9cc003b25?q=80&w=1000&auto=format&fit=crop', TRUE),
(183, 'Fifth Avenue Luxury Shopping Spree', 'New York', 3, 2, 45999.00, 'Luxury', 'Luxury', 'Shop till you drop on Fifth Avenue with a personal shopper and stay at some of Manhattan s most prestigious addresses.', 5, 'https://images.unsplash.com/photo-1534430480872-3498386e7a56?q=80&w=1000&auto=format&fit=crop', TRUE),
(184, 'Central Park Greenery & Museum Path', 'New York', 4, 3, 21999.00, 'Holiday', 'Premium', 'A peaceful urban escape focusing on the vast greenery of Central Park and the world-class museums along the Museum Mile.', 5, 'https://images.unsplash.com/photo-1502104034360-73176bb1e92e?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. NEW YORK HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(177, 177, 'The Westin New York at Times Square', 'New York', 4, 30, 'Skyline View Room', 'Continental Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 15000.00),
(178, 178, 'The Plaza Hotel', 'New York', 5, 10, 'Edwardian Suite', 'Full Executive Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 35000.00),
(179, 179, 'Marriott Marquis Broadway', 'New York', 5, 25, 'Theater District Junior Suite', 'Gourmet Broadway Brunch', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 22000.00),
(180, 180, 'Hilton Manhattan Midtown', 'New York', 4, 40, 'Family Connected Suite', 'Family Breakfast Buffet', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 12000.00),
(181, 181, 'Club Quarters Hotel World Trade Center', 'New York', 4, 20, 'Executive Heritage Room', 'City View Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 11000.00),
(182, 182, '1 Hotel Brooklyn Bridge', 'New York', 5, 15, 'Eco-Luxury Bridge View Room', 'Organic Market Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 18000.00),
(183, 183, 'The Pierre, A Taj Hotel', 'New York', 5, 12, 'Fifth Avenue Grand Suite', 'Royal Elite Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 40000.00),
(184, 184, 'The Mark Hotel', 'New York', 5, 8, 'Museum Mile Luxury Suite', 'Central Park Garden Path', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 38000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. NEW YORK ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Empire State Building Observatory Flight', 'Ascend to the 86th floor for sweeping 360-degree views of the five boroughs.', 'New York', 'Midtown Manhattan', '09:00:00', '22:00:00', '2 Hours', 4500.00, 'https://images.unsplash.com/photo-1518391846015-55a9cc003b25?q=80&w=1000&auto=format&fit=crop'),
('Statue of Liberty & Ellis Island Ferry', 'Take the ferry to Liberty Island and explore the museum before heading to Ellis Island.', 'New York', 'Battery Park', '08:30:00', '16:00:00', '5 Hours', 3500.00, 'https://images.unsplash.com/photo-1541807367-124019a79d02?q=80&w=1000&auto=format&fit=crop'),
('Broadway Show VIP Experience', 'Enjoy a premium seat at a top Broadway musical with exclusive lounge access.', 'New York', 'Theater District', '19:30:00', '22:30:00', '3 Hours', 12000.00, 'https://images.unsplash.com/photo-1533035353720-f1c6a75cd8ab?q=80&w=1000&auto=format&fit=crop'),
('Central Park Horse-Drawn Carriage Ride', 'A classic New York experience winding through the scenic paths of Central Park.', 'New York', 'Central Park South', '10:00:00', '18:00:00', '1 Hour', 5500.00, 'https://images.unsplash.com/photo-1485871904576-9d04199fc96a?q=80&w=1000&auto=format&fit=crop'),
('Metropolitan Museum of Art Guided Tour', 'Explore the highlights of the Met with an expert art historian guide.', 'New York', 'Fifth Avenue', '10:30:00', '13:00:00', '2.5 Hours', 4000.00, 'https://images.unsplash.com/photo-1502104034360-73176bb1e92e?q=80&w=1000&auto=format&fit=crop'),
('Top of the Rock Sunset Observation', 'Watch the city transition from day to night from the Rockefeller Center rooftop.', 'New York', 'Rockefeller Center', '17:00:00', '19:00:00', '2 Hours', 5000.00, 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?q=80&w=1000&auto=format&fit=crop'),
('Brooklyn Bridge Walking Food Tour', 'Walk the bridge and taste the best pizzas and chocolates of Dumbo and Brooklyn Heights.', 'New York', 'City Hall Park', '11:00:00', '14:30:00', '3.5 Hours', 6500.00, 'https://images.unsplash.com/photo-1518391846015-55a9cc003b25?q=80&w=1000&auto=format&fit=crop'),
('9/11 Memorial & Museum Visit', 'A somber and moving visit to the memorial pools and the historical museum at Ground Zero.', 'New York', 'World Trade Center', '10:00:00', '16:00:00', '3 Hours', 3000.00, 'https://images.unsplash.com/photo-1541807367-124019a79d02?q=80&w=1000&auto=format&fit=crop');

-- 4. NEW YORK FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Statue of Liberty', 'New York', 'A colossal neoclassical sculpture on Liberty Island, a symbol of freedom and democracy.', 'Historical/Monuments', 'Liberty Island', 'https://images.unsplash.com/photo-1541807367-124019a79d02?q=80&w=1000&auto=format&fit=crop'),
('Times Square', 'New York', 'A major commercial intersection, tourist destination, and entertainment center in Midtown.', 'City/Plaza', 'Midtown Manhattan', 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?q=80&w=1000&auto=format&fit=crop'),
('Empire State Building', 'New York', 'A 102-story Art Deco skyscraper in Midtown Manhattan, once the world s tallest building.', 'Historical/Skyscraper', 'Fifth Avenue', 'https://images.unsplash.com/photo-1518391846015-55a9cc003b25?q=80&w=1000&auto=format&fit=crop'),
('Central Park', 'New York', 'A large public park in Manhattan, the most visited urban park in the United States.', 'Nature/Park', 'Manhattan', 'https://images.unsplash.com/photo-1485871904576-9d04199fc96a?q=80&w=1000&auto=format&fit=crop'),
('Brooklyn Bridge', 'New York', 'A hybrid cable-stayed/suspension bridge, one of the oldest roadway bridges in the United States.', 'Historical/Bridge', 'East River', 'https://images.unsplash.com/photo-1518391846015-55a9cc003b25?q=80&w=1000&auto=format&fit=crop'),
('Grand Central Terminal', 'New York', 'A world-famous landmark and transportation hub in Midtown Manhattan, known for its architecture.', 'Historical/Transit', '42nd Street', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- SINGAPORE TRAVEL DATA 
-- =========================================================================

-- 1. SINGAPORE PACKAGES (p_id 185-192)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(185, 'Marina Bay Sands Futuristic Luxury', 'Singapore', 3, 2, 45999.00, 'Luxury', 'Luxury', 'Stay in the world-famous Marina Bay Sands, enjoy the infinity pool, and witness the spectacular light show.', 5, 'https://images.unsplash.com/photo-1525625232717-1215c132641a?q=80&w=1000&auto=format&fit=crop', TRUE),
(186, 'Universal Studios & Sentosa Adventure', 'Singapore', 4, 3, 15999.00, 'Family', 'Standard', 'A fun-filled family getaway with multi-day passes to Universal Studios and the best attractions of Sentosa Island.', 4, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop', TRUE),
(187, 'Gardens by the Bay Romantic Escape', 'Singapore', 3, 2, 28999.00, 'Honeymoon', 'Premium', 'Romantic strolls through the Supertree Grove and the Cloud Forest, followed by a sunset dinner at the Singapore Flyer.', 5, 'https://images.unsplash.com/photo-1506351466336-9730335cbaff?q=80&w=1000&auto=format&fit=crop', TRUE),
(188, 'Night Safari & Wildlife Discovery', 'Singapore', 5, 4, 12999.00, 'Adventure', 'Standard', 'Explore the world s first nocturnal zoo and witness exotic wildlife in their natural night habitats.', 4, 'https://images.unsplash.com/photo-1563200632-6831cb63567a?q=80&w=1000&auto=format&fit=crop', TRUE),
(189, 'Colonial Heritage & Chinatown Trail', 'Singapore', 4, 3, 10499.00, 'Holiday', 'Budget', 'Discover the history of Singapore through its colonial architecture, vibrant Little India, and traditional Chinatown.', 3, 'https://images.unsplash.com/photo-1558238678-75c0246fb1f4?q=80&w=1000&auto=format&fit=crop', TRUE),
(190, 'Singapore Flyer & Skyline Splendor', 'Singapore', 3, 2, 19999.00, 'Holiday', 'Standard', 'Breathtaking 360-degree views from the Singapore Flyer and a luxury river cruise along the city skyline.', 4, 'https://images.unsplash.com/photo-1525625232717-1215c132641a?q=80&w=1000&auto=format&fit=crop', TRUE),
(191, 'Ocean Suites & Sentosa Coastal Stay', 'Singapore', 6, 5, 49999.00, 'Luxury', 'Luxury', 'The ultimate luxury with stays in underwater ocean suites at Sentosa and private beach club access.', 5, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop', TRUE),
(192, 'Jewel Changi & Urban Nature Path', 'Singapore', 3, 2, 8999.00, 'Holiday', 'Budget', 'Experience the world s best airport at Jewel and explore the lush urban nature of the Southern Ridges.', 3, 'https://images.unsplash.com/photo-1565551984661-828ce20e184f?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. SINGAPORE HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(185, 185, 'Marina Bay Sands', 'Singapore', 5, 20, 'Orchid Suite', 'SkyPark Gourmet Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 42000.00),
(186, 186, 'Resorts World Sentosa - Hotel Michael', 'Singapore', 4, 30, 'Deluxe Family Suite', 'Sentosa Buffet Spread', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 12000.00),
(187, 187, 'Raffles Hotel Singapore', 'Singapore', 5, 12, 'Courtyard Suite', 'Grand High Tea Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 38000.00),
(188, 188, 'Parkroyal Collection Pickering', 'Singapore', 5, 25, 'Lifestyle Garden Suite', 'Sustainable Farm-to-Table Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 18000.00),
(189, 189, 'The Fullerton Hotel Singapore', 'Singapore', 5, 18, 'Heritage View Room', 'Riverfront Colonial Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 22000.00),
(190, 190, 'Fairmont Singapore', 'Singapore', 5, 22, 'Skyline View Suite', 'International Gourmet Buffet', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 16000.00),
(191, 191, 'Resorts World Sentosa - Equarius Hotel', 'Singapore', 5, 15, 'Deluxe Ocean View Room', 'Coastal Fine Dining Breakfast', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 28000.00),
(192, 192, 'Village Hotel Bugis', 'Singapore', 4, 35, 'Standard Urban Room', 'Traditional Local Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 8500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. SINGAPORE ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Gardens by the Bay Cloud Forest', 'Explore a mountain shrouded in mist and learn about rare plants in this prehistoric climate.', 'Singapore', 'Gardens by the Bay', '09:00:00', '21:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1506351466336-9730335cbaff?q=80&w=1000&auto=format&fit=crop'),
('Universal Studios Sentosa Pass', 'Experience world-class rides, shows, and attractions based on your favorite blockbuster movies.', 'Singapore', 'Sentosa Island', '10:00:00', '19:00:00', '9 Hours', 4500.00, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Singapore Night Safari Adventure', 'A tram ride through 7 geographical zones of the world at night to see wild beasts.', 'Singapore', 'Night Safari Park', '19:15:00', '23:00:00', '4 Hours', 3500.00, 'https://images.unsplash.com/photo-1563200632-6831cb63567a?q=80&w=1000&auto=format&fit=crop'),
('Sentosa Cable Car Sky Dining', 'Enjoy a 4-course gourmet dinner high above the city in your own private cable car cabin.', 'Singapore', 'Mount Faber Peak', '18:00:00', '20:00:00', '2 Hours', 9500.00, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Marina Bay Sands Infinity Pool Flight', 'Exclusive access to the world s largest rooftop infinity pool with stunning city views.', 'Singapore', 'Marina Bay Sands', '07:00:00', '23:00:00', 'Full Day', 5500.00, 'https://images.unsplash.com/photo-1525625232717-1215c132641a?q=80&w=1000&auto=format&fit=crop'),
('Singapore Flyer Private Capsule', 'A rotation in a private capsule with champagne and the best views of the Singapore skyline.', 'Singapore', 'Raffles Avenue', '18:30:00', '20:30:00', '2 Hours', 12000.00, 'https://images.unsplash.com/photo-1525625232717-1215c132641a?q=80&w=1000&auto=format&fit=crop'),
('Little India & Chinatown Food Trail', 'A spicy heritage walk through the colorful streets of Little India and the traditional stalls of Chinatown.', 'Singapore', 'Serangoon Road', '11:00:00', '14:00:00', '3 Hours', 1800.00, 'https://images.unsplash.com/photo-1558238678-75c0246fb1f4?q=80&w=1000&auto=format&fit=crop'),
('Jewel Changi Canopy Park Tour', 'Explore the lush greenery and indoor waterfalls of Jewel Changi, including the Rain Vortex.', 'Singapore', 'Changi Airport', '10:00:00', '22:00:00', '3 Hours', 1200.00, 'https://images.unsplash.com/photo-1565551984661-828ce20e184f?q=80&w=1000&auto=format&fit=crop');

-- 4. SINGAPORE FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Marina Bay Sands', 'Singapore', 'A world-famous resort known for its iconic rooftop infinity pool and three soaring towers.', 'Historical/Landmark', 'Marina Bay', 'https://images.unsplash.com/photo-1525625232717-1215c132641a?q=80&w=1000&auto=format&fit=crop'),
('Gardens by the Bay', 'Singapore', 'A futuristic nature park featuring the iconic Supertree Grove and cooled conservatories.', 'Nature/Park', 'Central Region', 'https://images.unsplash.com/photo-1506351466336-9730335cbaff?q=80&w=1000&auto=format&fit=crop'),
('Merlion Park', 'Singapore', 'Home to the iconic half-lion, half-fish statue, a major tourist landmark of Singapore.', 'City/Plaza', 'One Fullerton', 'https://images.unsplash.com/photo-1525625232717-1215c132641a?q=80&w=1000&auto=format&fit=crop'),
('Sentosa Island', 'Singapore', 'An island resort off Singapore s southern coast, featuring beaches, themed attractions, and luxury stays.', 'Beach/Island', 'Southern Singapore', 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Singapore Flyer', 'Singapore', 'A giant observation wheel that offers 360-degree views of the city skyline and beyond.', 'City/Landmark', 'Raffles Avenue', 'https://images.unsplash.com/photo-1525625232717-1215c132641a?q=80&w=1000&auto=format&fit=crop'),
('Universal Studios Singapore', 'Singapore', 'A world-class theme park featuring themed zones based on global cinematic hits.', 'Amusement/Park', 'Sentosa Island', 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- ABU DHABI TRAVEL DATA 
-- =========================================================================

-- 1. ABU DHABI PACKAGES (p_id 193-200)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(193, 'Sheikh Zayed Mosque & Cultural Heritage', 'Abu Dhabi', 3, 2, 18999.00, 'Holiday', 'Standard', 'Explore the architectural masterpiece of Sheikh Zayed Grand Mosque and the Heritage Village.', 4, 'https://images.unsplash.com/photo-1544161513-0179fe746fd5?q=80&w=1000&auto=format&fit=crop', TRUE),
(194, 'Ferrari World Thrill & Yas Island Fun', 'Abu Dhabi', 4, 3, 28999.00, 'Adventure', 'Premium', 'A thrill-seeker s journey with multi-day passes to Ferrari World and stays at Yas Island resorts.', 5, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop', TRUE),
(195, 'Louvre Abu Dhabi & Art Collector s Path', 'Abu Dhabi', 3, 2, 22999.00, 'Holiday', 'Premium', 'Immerse yourself in world-class art and architecture at the Louvre Abu Dhabi on Saadiyat Island.', 5, 'https://images.unsplash.com/photo-1545562125-96860db3ef1c?q=80&w=1000&auto=format&fit=crop', TRUE),
(196, 'Emirates Palace Luxury Honeymoon', 'Abu Dhabi', 5, 4, 49999.00, 'Honeymoon', 'Luxury', 'The ultimate romantic escape with stays at the iconic Emirates Palace and private beach dinners.', 5, 'https://images.unsplash.com/photo-1549464100-22435d44752e?q=80&w=1000&auto=format&fit=crop', TRUE),
(197, 'Desert Mirage & Safari Adventure', 'Abu Dhabi', 4, 3, 14999.00, 'Adventure', 'Standard', 'Experience the vastness of the Arabian desert with stays in desert resorts and thrilling dune bashing.', 4, 'https://images.unsplash.com/photo-1451337516015-6b6e9a44a8a3?q=80&w=1000&auto=format&fit=crop', TRUE),
(198, 'Abu Dhabi City Lights & Corniche Stay', 'Abu Dhabi', 3, 2, 12999.00, 'Holiday', 'Budget', 'Explore the stunning Corniche beachfront and vibrant malls of Abu Dhabi s thriving city center.', 4, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', TRUE),
(199, 'Qasr Al Watan Royal Experience', 'Abu Dhabi', 4, 3, 31999.00, 'Holiday', 'Premium', 'Discover the working Presidential Palace of the UAE and its magnificent architecture and gardens.', 5, 'https://images.unsplash.com/photo-1544161513-0179fe746fd5?q=80&w=1000&auto=format&fit=crop', TRUE),
(200, 'Marine Life & Kayaking Mangroves', 'Abu Dhabi', 3, 2, 10999.00, 'Adventure', 'Budget', 'Explore the vibrant marine life of Abu Dhabi s coastline and kayak through the serene Eastern Mangroves.', 3, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. ABU DHABI HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(193, 193, 'Southern Sun Abu Dhabi', 'Abu Dhabi', 4, 25, 'Corner Heritage Room', 'Arabian Buffet Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 8500.00),
(194, 194, 'W Abu Dhabi - Yas Island', 'Abu Dhabi', 5, 20, 'Wonderful Room - Marina View', 'International Thrill Buffet', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 15000.00),
(195, 195, 'The St. Regis Saadiyat Island Resort', 'Abu Dhabi', 5, 15, 'Superior Sea View Room', 'Oceanfront Gormet Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 18000.00),
(196, 196, 'Emirates Palace Mandarin Oriental', 'Abu Dhabi', 5, 10, 'Coral Room - Sea View', 'Palace Elite Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 45000.00),
(197, 197, 'Qasr Al Sarab Desert Resort', 'Abu Dhabi', 5, 12, 'Deluxe Garden Room', 'Authentic Desert Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 22000.00),
(198, 198, 'Rotana Corniche Hotel', 'Abu Dhabi', 4, 30, 'Classic City Room', 'Continental Beach Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 7500.00),
(199, 199, 'Jumeirah at Etihad Towers', 'Abu Dhabi', 5, 18, 'Grand Deluxe Sea View', 'Presidential Level Breakfast', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 25000.00),
(200, 200, 'Zaya Nurai Island Resort', 'Abu Dhabi', 5, 8, 'Beach Villa - Private Pool', 'Tropical Island Buffet', 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', 48000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. ABU DHABI ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Sheikh Zayed Mosque Guided Tour', 'A deep dive into the history and architecture of one of the world s most beautiful mosques.', 'Abu Dhabi', 'Sheikh Zayed Mosque', '09:00:00', '12:00:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1544161513-0179fe746fd5?q=80&w=1000&auto=format&fit=crop'),
('Ferrari World General Admission', 'Experience the world s fastest rollercoaster and Ferrari-themed rides.', 'Abu Dhabi', 'Yas Island', '11:00:00', '20:00:00', '9 Hours', 6500.00, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Louvre Abu Dhabi Museum Pass', 'Explore the intersection of global cultures in this architectural masterpiece.', 'Abu Dhabi', 'Saadiyat Island', '10:00:00', '18:00:00', '4 Hours', 1200.00, 'https://images.unsplash.com/photo-1545562125-96860db3ef1c?q=80&w=1000&auto=format&fit=crop'),
('Yas Waterworld Fun Pass', 'The ultimate water adventure with over 40 rides and slides for the whole family.', 'Abu Dhabi', 'Yas Island', '10:00:00', '19:00:00', '9 Hours', 5500.00, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Desert Dune Bashing Safari', 'A thrilling jeep safari across the rolling sand dunes of the Arabian desert.', 'Abu Dhabi', 'Desert Outskirts', '15:30:00', '19:30:00', '4 Hours', 3500.00, 'https://images.unsplash.com/photo-1451337516015-6b6e9a44a8a3?q=80&w=1000&auto=format&fit=crop'),
('Abu Dhabi Corniche Bike Ride', 'A scenic bike ride along the coastal path with stunning city and beach views.', 'Abu Dhabi', 'The Corniche', '08:00:00', '10:00:00', '2 Hours', 800.00, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop'),
('Kayaking in Eastern Mangroves', 'A peaceful paddle through the lush mangrove forests of Abu Dhabi.', 'Abu Dhabi', 'Eastern Mangroves', '10:00:00', '12:00:00', '2 Hours', 1800.00, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop'),
('Qasr Al Watan Palace Tour', 'Follow the halls of the Presidential Palace and discover UAE s heritage and governance.', 'Abu Dhabi', 'Al Ras Al Akhdar', '10:00:00', '18:00:00', '3 Hours', 1300.00, 'https://images.unsplash.com/photo-1544161513-0179fe746fd5?q=80&w=1000&auto=format&fit=crop');

-- 4. ABU DHABI FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Sheikh Zayed Grand Mosque', 'Abu Dhabi', 'A majestic architectural feat and one of the world s largest mosques.', 'Historical/Religious', 'Abu Dhabi', 'https://images.unsplash.com/photo-1544161513-0179fe746fd5?q=80&w=1000&auto=format&fit=crop'),
('Ferrari World Abu Dhabi', 'Abu Dhabi', 'The world s first Ferrari-branded theme park and home to the fastest rollercoaster.', 'Amusement/Park', 'Yas Island', 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Louvre Abu Dhabi', 'Abu Dhabi', 'A global museum on Saadiyat Island, showcasing humanity s shared history.', 'Historical/Museum', 'Saadiyat Island', 'https://images.unsplash.com/photo-1545562125-96860db3ef1c?q=80&w=1000&auto=format&fit=crop'),
('Emirates Palace', 'Abu Dhabi', 'An iconic landmark and luxury hotel, a symbol of Arabian grandeur and hospitality.', 'Historical/Palace', 'Corniche Road', 'https://images.unsplash.com/photo-1549464100-22435d44752e?q=80&w=1000&auto=format&fit=crop'),
('Warner Bros. World Abu Dhabi', 'Abu Dhabi', 'The world s first-ever Warner Bros. branded indoor theme park.', 'Amusement/Park', 'Yas Island', 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Yas Marina Circuit', 'Abu Dhabi', 'The home of the Formula 1 Etihad Airways Abu Dhabi Grand Prix.', 'Historical/Sports', 'Yas Island', 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- LOS ANGELES TRAVEL DATA 
-- =========================================================================

-- 1. LOS ANGELES PACKAGES (p_id 201-208)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(201, 'Hollywood Glamour & Stars Tour', 'Los Angeles', 3, 2, 22999.00, 'Holiday', 'Standard', 'Walk the Walk of Fame, hike to the Hollywood sign, and experience the gossip and glamour of Tinseltown.', 4, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', TRUE),
(202, 'Santa Monica Beach & Pier Fun', 'Los Angeles', 4, 3, 26999.00, 'Family', 'Premium', 'Enjoy the iconic Santa Monica Pier, ride the Ferris wheel, and relax on the wide sandy beaches of the Pacific.', 4, 'https://images.unsplash.com/photo-1505244510004-20ec1ca2853c?q=80&w=1000&auto=format&fit=crop', TRUE),
(203, 'Beverly Hills Luxury Escape', 'Los Angeles', 5, 4, 49999.00, 'Honeymoon', 'Luxury', 'The height of luxury with stays on Rodeo Drive, private shopping tours, and fine dining for two.', 5, 'https://images.unsplash.com/photo-1549464100-22435d44752e?q=80&w=1000&auto=format&fit=crop', TRUE),
(204, 'Universal Studios Entertainment Path', 'Los Angeles', 3, 2, 28999.00, 'Holiday', 'Standard', 'Go behind the scenes of your favorite movies with VIP access to Universal Studios Hollywood.', 5, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop', TRUE),
(205, 'Griffith Observatory & Skyline Path', 'Los Angeles', 3, 2, 18999.00, 'Adventure', 'Premium', 'Witness the best views of the LA basin and the stars above from the historic Griffith Observatory.', 4, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', TRUE),
(206, 'Venice Beach Hipster Vibe', 'Los Angeles', 4, 3, 14999.00, 'Adventure', 'Budget', 'Explore the colorful Venice canals, the vibrant boardwalk, and the trendy shops of Abbot Kinney.', 3, 'https://images.unsplash.com/photo-1505244510004-20ec1ca2853c?q=80&w=1000&auto=format&fit=crop', TRUE),
(207, 'Malibu Coastal Romantic Getaway', 'Los Angeles', 5, 4, 45999.00, 'Luxury', 'Luxury', 'Relax in a beachfront villa in Malibu, enjoy wine tasting safaris, and witness stunning Pacific sunsets.', 5, 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=1000&auto=format&fit=crop', TRUE),
(208, 'Downtown LA Arts & Culture', 'Los Angeles', 4, 3, 21999.00, 'Holiday', 'Premium', 'Discover the renaissance of DTLA, featuring the Broad Museum, Walt Disney Concert Hall, and gourmet food paths.', 5, 'https://images.unsplash.com/photo-1542362567-b07e54358753?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. LOS ANGELES HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(201, 201, 'The Hollywood Roosevelt', 'Los Angeles', 4, 25, 'Historic Hollywood Suite', 'Stars Buffet Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 14000.00),
(202, 202, 'Shutters on the Beach', 'Los Angeles', 5, 20, 'Ocean Front Room', 'Coastal Breeze Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 28000.00),
(203, 203, 'Beverly Wilshire, A Four Seasons Hotel', 'Los Angeles', 5, 12, 'Rodeo Drive Signature Suite', 'Royal Elite Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 42000.00),
(204, 204, 'Hilton Los Angeles/Universal City', 'Los Angeles', 4, 40, 'Premium Studio View Room', 'Entertainment Hub Buffet', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 16000.00),
(205, 205, 'InterContinental Los Angeles Downtown', 'Los Angeles', 5, 25, 'Skyscraper View Suite', 'Sky-High Gourmet Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 22000.00),
(206, 206, 'Hotel Erwin Venice Beach', 'Los Angeles', 4, 18, 'Venice Boardwalk Room', 'Urban Hipster Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 9500.00),
(207, 207, 'Malibu Beach Inn', 'Los Angeles', 5, 15, 'Pacific Blue Suite', 'West Coast Organic Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 35000.00),
(208, 208, 'The NoMad Hotel Los Angeles', 'Los Angeles', 5, 22, 'Downtown Boutique Suite', 'Artisan Cultural Breakfast', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 19000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. LOS ANGELES ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Hollywood Sign Guided Hike', 'A scenic hike through the Hollywood Hills with the best photo opportunities of the iconic sign.', 'Los Angeles', 'Griffith Park', '08:00:00', '11:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop'),
('Universal Studios VIP Tour', 'Skip the lines with a dedicated guide and go behind the scenes of movie making.', 'Los Angeles', 'Universal City', '09:00:00', '18:00:00', '9 Hours', 15000.00, 'https://images.unsplash.com/photo-1512100356956-c1226c67396d?q=80&w=1000&auto=format&fit=crop'),
('Santa Monica Pier Wheel & Games', 'Enjoy the classic Santa Monica Pier experience with Ferris wheel rides and midway games.', 'Los Angeles', 'Santa Monica', '11:00:00', '21:00:00', 'Full Day', 3500.00, 'https://images.unsplash.com/photo-1505244510004-20ec1ca2853c?q=80&w=1000&auto=format&fit=crop'),
('Griffith Observatory Planetarium Show', 'A cosmic journey through the stars in the historic Samuel Oschin Planetarium.', 'Los Angeles', 'Griffith Observatory', '13:00:00', '20:00:00', '1 Hour', 1200.00, 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop'),
('Beverly Hills & Rodeo Drive Shop', 'A guided luxury shopping experience through the most famous fashion street in the world.', 'Los Angeles', 'Beverly Hills', '10:00:00', '18:00:00', '4 Hours', 5500.00, 'https://images.unsplash.com/photo-1549464100-22435d44752e?q=80&w=1000&auto=format&fit=crop'),
('Venice Beach & Canal Tour', 'Walk the vibrant boardwalk and discover the peaceful hidden canals of Venice.', 'Los Angeles', 'Venice Beach', '10:00:00', '13:00:00', '3 Hours', 2000.00, 'https://images.unsplash.com/photo-1505244510004-20ec1ca2853c?q=80&w=1000&auto=format&fit=crop'),
('Malibu Wine Safari', 'A unique wildlife and wine tasting experience in the beautiful Malibu hills.', 'Los Angeles', 'Malibu Coast', '11:00:00', '15:00:00', '4 Hours', 8500.00, 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=1000&auto=format&fit=crop'),
('Walt Disney Concert Hall Tour', 'Explore the stunning architecture of Frank Gehry s masterpiece in Downtown Los Angeles.', 'Los Angeles', 'Grand Avenue', '10:30:00', '12:30:00', '2 Hours', 1500.00, 'https://images.unsplash.com/photo-1542362567-b07e54358753?q=80&w=1000&auto=format&fit=crop');

-- 4. LOS ANGELES FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Hollywood Sign', 'Los Angeles', 'The global symbol of the entertainment industry, towering over the city on Mount Lee.', 'Historical/Landmark', 'Griffith Park', 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop'),
('Santa Monica Pier', 'Los Angeles', 'A double-jointed pier at the foot of Colorado Avenue, famous for its amusement park.', 'Beach/Amusement', 'Santa Monica', 'https://images.unsplash.com/photo-1505244510004-20ec1ca2853c?q=80&w=1000&auto=format&fit=crop'),
('Griffith Observatory', 'Los Angeles', 'A public observatory offering spectacular views of the Hollywood Sign and the city.', 'Historical/Science', 'Griffith Park', 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop'),
('Hollywood Walk of Fame', 'Los Angeles', 'More than 2,600 five-pointed terrazzo and brass stars embedded in the sidewalks of Hollywood.', 'Historical/Landmark', 'Hollywood Blvd', 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop'),
('Rodeo Drive', 'Los Angeles', 'A two-mile-long street in Beverly Hills, known for its luxury fashion boutiques.', 'City/Shopping', 'Beverly Hills', 'https://images.unsplash.com/photo-1549464100-22435d44752e?q=80&w=1000&auto=format&fit=crop'),
('Getty Center', 'Los Angeles', 'A world-class museum complex known for its architecture, gardens, and views of LA.', 'Historical/Museum', 'Brentwood', 'https://images.unsplash.com/photo-1542362567-b07e54358753?q=80&w=1000&auto=format&fit=crop');


-- =========================================================================
-- BALI TRAVEL DATA 
-- =========================================================================

-- 1. BALI PACKAGES (p_id 209-216)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(209, 'Ubud Spiritual Jungle Retreat', 'Bali', 4, 3, 19999.00, 'Holiday', 'Standard', 'Reconnect with nature in the lush jungles of Ubud, visiting ancient temples and vibrant rice terraces.', 4, 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=1000&auto=format&fit=crop', TRUE),
(210, 'Uluwatu Cliff-Side Romance', 'Bali', 3, 2, 34999.00, 'Honeymoon', 'Luxury', 'Breathtaking ocean views from Uluwatu s cliffs, featuring private sunset dinners and traditional Kecak dance.', 5, 'https://images.unsplash.com/photo-1537953391147-9l2e917540f8?q=80&w=1000&auto=format&fit=crop', TRUE),
(211, 'Seminyak Beachfront Luxury Vibe', 'Bali', 5, 4, 45999.00, 'Luxury', 'Luxury', 'Indulge in the vibrant beach club scene and high-end shopping of Seminyak with a private pool villa stay.', 5, 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=1000&auto=format&fit=crop', TRUE),
(212, 'Nusa Penida Island Adventure', 'Bali', 4, 3, 15999.00, 'Adventure', 'Standard', 'Explore the rugged beauty of Nusa Penida, including Kelingking Beach and the crystal clear waters of Angel s Billabong.', 4, 'https://images.unsplash.com/photo-1544644181-1484b3fdfc62?q=80&w=1000&auto=format&fit=crop', TRUE),
(213, 'Jimbaran Bay Family Seaside Fun', 'Bali', 5, 4, 28999.00, 'Family', 'Premium', 'A perfect family escape with seafood dinners on the sand and calm waters for swimming in Jimbaran Bay.', 4, 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop', TRUE),
(214, 'Canggu Surfer s Paradise Outing', 'Bali', 4, 3, 12999.00, 'Adventure', 'Budget', 'Catch the best waves in Canggu, explore trendy cafes, and enjoy the laid-back digital nomad lifestyle.', 3, 'https://images.unsplash.com/photo-1539367628448-4bc5c9d171c8?q=80&w=1000&auto=format&fit=crop', TRUE),
(215, 'Tanah Lot Heritage & Sunset Path', 'Bali', 3, 2, 17999.00, 'Holiday', 'Standard', 'Visit the iconic Tanah Lot sea temple and experience the spiritual heritage of Bali s western coast.', 4, 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop', TRUE),
(216, 'Mount Batur Sunrise Trekking Path', 'Bali', 3, 2, 9999.00, 'Adventure', 'Budget', 'An early morning trek to the summit of Mount Batur for a spectacular sunrise over the volcanic landscape.', 3, 'https://images.unsplash.com/photo-1552671080-30918dd98532?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. BALI HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(209, 209, 'Maya Ubud Resort & Spa', 'Bali', 5, 15, 'Forest View Pool Villa', 'Healthy Organic Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 18000.00),
(210, 210, 'Alila Villas Uluwatu', 'Bali', 5, 10, 'Ocean View One-Bedroom Villa', 'Fine Dining Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 45000.00),
(211, 211, 'W Bali - Seminyak', 'Bali', 5, 20, 'Marvellous One Bedroom Pool Villa', 'Epicurean Breakfast Buffet', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 32000.00),
(212, 212, 'Mauua Nusa Penida', 'Bali', 4, 18, 'Luxury Safari Tent', 'Island Style Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 12000.00),
(213, 213, 'InterContinental Bali Resort', 'Bali', 5, 25, 'Premium Family Duplex', 'Seaside Gourmet Buffet', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 16000.00),
(214, 214, 'COMO Uma Canggu', 'Bali', 5, 12, 'Batu Mejan Suite', 'Wellness Focused Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 22000.00),
(215, 215, 'Pan Pacific Nirwana Bali', 'Bali', 4, 30, 'Garden View Heritage Room', 'Traditional Balinese Breakfast', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 9500.00),
(216, 216, 'Mount Batur Basecamp Lodge', 'Bali', 3, 15, 'Adventure Explorer Cabin', 'Hearty Hiker s Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 4500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. BALI ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Tegalalang Rice Terrace Trek', 'Walk through the stunning layered green rice fields and experience the subak irrigation system.', 'Bali', 'Ubud', '08:00:00', '11:00:00', '3 Hours', 1500.00, 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=1000&auto=format&fit=crop'),
('Uluwatu Temple Sunset Dance', 'Watch the traditional Kecak fire dance against the backdrop of a spectacular Indian Ocean sunset.', 'Bali', 'Uluwatu', '17:00:00', '19:00:00', '2 Hours', 2500.00, 'https://images.unsplash.com/photo-1537953391147-9l2e917540f8?q=80&w=1000&auto=format&fit=crop'),
('Scuba Diving in Tulamben', 'Dive to the USAT Liberty shipwreck and witness vibrant coral reefs and marine life.', 'Bali', 'Tulamben', '09:00:00', '15:00:00', '6 Hours', 8500.00, 'https://images.unsplash.com/photo-1544644181-1484b3fdfc62?q=80&w=1000&auto=format&fit=crop'),
('Nusa Penida Boat Trip', 'A full day excursion to visit Kelingking Beach, Broken Beach, and Crystal Bay.', 'Bali', 'Sanur Port', '07:30:00', '17:00:00', '10 Hours', 5500.00, 'https://images.unsplash.com/photo-1544644181-1484b3fdfc62?q=80&w=1000&auto=format&fit=crop'),
('Bali Swing & Jungle Views', 'Swing over the jungle canopy for the ultimate Instagram-worthy photo and adrenaline rush.', 'Bali', 'Ubud', '09:00:00', '17:00:00', '2 Hours', 3000.00, 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop'),
('White Water Rafting Ayung River', 'An exciting rafting adventure through the pristine rainforest and deep valleys of the Ayung River.', 'Bali', 'Abiansemal', '10:00:00', '14:00:00', '4 Hours', 4500.00, 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop'),
('Ayurvedic Massage & Spa', 'Indulge in a traditional Balinese massage and holistic spa treatment in a tranquil garden setting.', 'Bali', 'Seminyak', '10:00:00', '20:00:00', '2 Hours', 3500.00, 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=1000&auto=format&fit=crop'),
('Lovina Dolphin Sunrise Trip', 'Take a traditional boat out at dawn to see wild dolphins jumping in the calm northern waters.', 'Bali', 'Lovina Beach', '05:30:00', '08:30:00', '3 Hours', 2800.00, 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop');

-- 4. BALI FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Tanah Lot Temple', 'Bali', 'An iconic sea temple perched on a rocky outcrop, famous for its stunning sunset views.', 'Historical/Religious', 'Beraban', 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop'),
('Uluwatu Temple', 'Bali', 'A Balinese Hindu sea temple located in Uluwatu, perched on a steep cliff 70 meters above the sea.', 'Historical/Religious', 'Uluwatu', 'https://images.unsplash.com/photo-1537953391147-9l2e917540f8?q=80&w=1000&auto=format&fit=crop'),
('Tegalalang Rice Terrace', 'Bali', 'Famous for its beautiful scenes of rice paddies involving the subak (traditional Balinese cooperative irrigation system).', 'Nature/Park', 'Ubud', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=1000&auto=format&fit=crop'),
('Sacred Monkey Forest Sanctuary', 'Bali', 'A nature reserve and Hindu temple complex in Ubud, home to over 1000 long-tailed macaques.', 'Nature/Wildlife', 'Ubud', 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop'),
('Mount Batur', 'Bali', 'An active volcano located at the center of two concentric calderas, a popular spot for sunrise trekking.', 'Nature/Mountain', 'Kintamani', 'https://images.unsplash.com/photo-1552671080-30918dd98532?q=80&w=1000&auto=format&fit=crop'),
('Besakih Mother Temple', 'Bali', 'The most important, largest and holiest temple of Hindu religion in Bali, located on the slopes of Mt Agung.', 'Historical/Religious', 'Rendang', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- MALDIVES TRAVEL DATA 
-- =========================================================================

-- 1. MALDIVES PACKAGES (p_id 217-224)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(217, 'Overwater Bungalow Romantic Escape', 'Maldives', 4, 3, 49999.00, 'Honeymoon', 'Luxury', 'The quintessential Maldives experience with stays in a private overwater villa, featuring glass floors and direct ocean access.', 5, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop', TRUE),
(218, 'Crystal Lagoon Family Fun', 'Maldives', 5, 4, 28999.00, 'Family', 'Premium', 'A family adventure on a coral island with safe shallow lagoons, kids clubs, and exciting dolphin spotting trips.', 4, 'https://images.unsplash.com/photo-1540202404-a2f290328295?q=80&w=1000&auto=format&fit=crop', TRUE),
(219, 'Baa Atoll Manta Ray Adventure', 'Maldives', 4, 3, 31999.00, 'Adventure', 'Premium', 'Dive into the UNESCO Biosphere Reserve of Baa Atoll and swim with majestic Manta Rays in Hanifaru Bay.', 5, 'https://images.unsplash.com/photo-1544551763-47a33bb5d1fb?q=80&w=1000&auto=format&fit=crop', TRUE),
(220, 'Tropical Island Budget Discovery', 'Maldives', 3, 2, 12999.00, 'Holiday', 'Budget', 'Experience the local side of the Maldives on a beautiful inhabited island with white sandy beaches and turquoise waters.', 3, 'https://images.unsplash.com/photo-1590523277543-a94d2e4eb00b?q=80&w=1000&auto=format&fit=crop', TRUE),
(221, 'Undersea Dining & Island Luxury', 'Maldives', 4, 3, 45999.00, 'Luxury', 'Luxury', 'Indulge in a once-in-a-lifetime meal at an underwater restaurant and stay at some of the world s most exclusive resorts.', 5, 'https://images.unsplash.com/photo-1506929113614-bb48858a6bf1?q=80&w=1000&auto=format&fit=crop', TRUE),
(222, 'Maldives Marine Life Snorkeling Path', 'Maldives', 3, 2, 18999.00, 'Adventure', 'Standard', 'Explore the vibrant house reefs of the Maldives, teeming with colorful fish, sea turtles, and majestic rays.', 4, 'https://images.unsplash.com/photo-1544551763-4720188c6978?q=80&w=1000&auto=format&fit=crop', TRUE),
(223, 'Sandbank Picnic & Sunset Cruise Duo', 'Maldives', 4, 3, 24999.00, 'Holiday', 'Premium', 'Enjoy total seclusion on a private sandbank picnic followed by a romantic sunset cruise on a traditional dhoni.', 4, 'https://images.unsplash.com/photo-1573843981267-be1999ff37cd?q=80&w=1000&auto=format&fit=crop', TRUE),
(224, 'Ari Atoll Whale Shark Safari', 'Maldives', 5, 4, 38999.00, 'Adventure', 'Premium', 'A thrilling journey to Ari Atoll to witness the giants of the ocean, the gentle Whale Sharks, in their natural habitat.', 5, 'https://images.unsplash.com/photo-1582967788606-a171c1080cb0?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. MALDIVES HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(217, 217, 'The Ritz-Carlton Maldives, Fari Islands', 'Maldives', 5, 8, 'Ocean Pool Villa', 'Signature Half Board', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 45000.00),
(218, 218, 'Kuredu Island Resort & Spa', 'Maldives', 4, 30, 'Beach Bungalow - Sunset View', 'Full Board Family Plan', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 12000.00),
(219, 219, 'Soneva Fushi', 'Maldives', 5, 12, 'Crusoe Suite with Pool', 'Organic Garden-to-Table Meals', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 38000.00),
(220, 220, 'Local Haven Guesthouse', 'Maldives', 3, 15, 'Deluxe Garden Room', 'Authentic Local Breakfast', 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', 7500.00),
(221, 221, 'Conrad Maldives Rangali Island', 'Maldives', 5, 10, 'Sunset Water Villa', 'Ithaa Undersea Dining Credits', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 48000.00),
(222, 222, 'Baros Maldives', 'Maldives', 5, 20, 'Baros Residence', 'Gourmet Lagoon Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 22000.00),
(223, 223, 'Adaaran Prestige Vadoo', 'Maldives', 5, 15, 'Sunrise Water Villa', 'Overwater Premium All-Inclusive', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 19000.00),
(224, 224, 'LUX* South Ari Atoll', 'Maldives', 5, 18, 'Romantic Pool Water Villa', 'Island Luxury Full Board', 'https://images.unsplash.com/photo-1542037104857-ffbb0b9155fb?q=80&w=1000&auto=format&fit=crop', 31000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. MALDIVES ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Coral Reef Snorkeling Tour', 'Explore the underwater gardens of the Maldives with a guided tour of the house reef.', 'Maldives', 'Various Reefs', '09:00:00', '12:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1544551763-4720188c6978?q=80&w=1000&auto=format&fit=crop'),
('Undersea Fine Dining Experience', 'A spectacular meal 5 meters below the surface surrounded by vibrant marine life.', 'Maldives', 'Rangali Island', '12:30:00', '15:00:00', '2.5 Hours', 15000.00, 'https://images.unsplash.com/photo-1506929113614-bb48858a6bf1?q=80&w=1000&auto=format&fit=crop'),
('Sandbank Picnic & Swimming', 'Total seclusion on a pristine white sandbank surrounded by turquoise lagoons.', 'Maldives', 'Private Sandbank', '10:00:00', '14:00:00', '4 Hours', 5500.00, 'https://images.unsplash.com/photo-1573843981267-be1999ff37cd?q=80&w=1000&auto=format&fit=crop'),
('Dolphin Watching Sunset Cruise', 'Watch playful dolphins jumping in the waves as the sun sets over the Indian Ocean.', 'Maldives', 'Open Sea', '17:30:00', '19:30:00', '2 Hours', 3500.00, 'https://images.unsplash.com/photo-1540202404-a2f290328295?q=80&w=1000&auto=format&fit=crop'),
('Scuba Diving with Whale Sharks', 'An unforgettable dive to see the majestic whale sharks in the South Ari Atoll.', 'Maldives', 'Ari Atoll', '08:30:00', '16:00:00', '7.5 Hours', 12000.00, 'https://images.unsplash.com/photo-1582967788606-a171c1080cb0?q=80&w=1000&auto=format&fit=crop'),
('Parasailing Over Teal Lagoons', 'Experience the thrill of flight and get a bird s eye view of the stunning island atolls.', 'Maldives', 'Resort Waters', '10:00:00', '16:00:00', '30 Mins', 8500.00, 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop'),
('Traditional Dhoni Fishing Trip', 'Learn traditional line fishing techniques on a traditional Maldivian wooden boat.', 'Maldives', 'Coastal Waters', '18:00:00', '21:00:00', '3 Hours', 4000.00, 'https://images.unsplash.com/photo-1573843981267-be1999ff37cd?q=80&w=1000&auto=format&fit=crop'),
('Male City Heritage Walk', 'Discover the history of the Maldives capital, including the Friday Mosque and local markets.', 'Maldives', 'Male Centre', '09:30:00', '12:30:00', '3 Hours', 1800.00, 'https://images.unsplash.com/photo-1590523277543-a94d2e4eb00b?q=80&w=1000&auto=format&fit=crop');

-- 4. MALDIVES FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Maafushi Island', 'Maldives', 'A popular inhabited island known for its vibrant local culture and beautiful beaches.', 'Beach/Island', 'South Male Atoll', 'https://images.unsplash.com/photo-1590523277543-a94d2e4eb00b?q=80&w=1000&auto=format&fit=crop'),
('Baa Atoll Biosphere Reserve', 'Maldives', 'A UNESCO protected area famous for its incredible biodiversity and manta ray sightings.', 'Nature/Wildlife', 'Baa Atoll', 'https://images.unsplash.com/photo-1544551763-47a33bb5d1fb?q=80&w=1000&auto=format&fit=crop'),
('Hulhumale Beach', 'Maldives', 'A reclaimed island known for its urban beach, clear waters, and proximity to the airport.', 'Beach/Recreation', 'North Male Atoll', 'https://images.unsplash.com/photo-1540202404-a2f290328295?q=80&w=1000&auto=format&fit=crop'),
('Male Friday Mosque', 'Maldives', 'An ancient mosque built in 1658, world famous for its intricate coral stone architecture.', 'Historical/Religious', 'Male City', 'https://images.unsplash.com/photo-1590523277543-a94d2e4eb00b?q=80&w=1000&auto=format&fit=crop'),
('Banana Reef', 'Maldives', 'One of the oldest dive sites in the Maldives, famous for its incredible coral and marine life.', 'Nature/Diving', 'North Male Atoll', 'https://images.unsplash.com/photo-1544551763-4720188c6978?q=80&w=1000&auto=format&fit=crop'),
('Vaadhoo Island (Glowing Beach)', 'Maldives', 'Famous for the Sea of Stars sea, where the water glows blue due to bioluminescent phytoplankton.', 'Nature/Phenomenon', 'Raa Atoll', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- SYDNEY TRAVEL DATA 
-- =========================================================================

-- 1. SYDNEY PACKAGES (p_id 225-232)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
(225, 'Sydney Opera House & Harbour Magic', 'Sydney', 3, 2, 24999.00, 'Holiday', 'Premium', 'Experience the iconic sails of the Opera House and the majestic Harbour Bridge on a luxury cruise.', 5, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', TRUE),
(226, 'Bondi Beach Sun & Surf Lesson', 'Sydney', 4, 3, 18999.00, 'Adventure', 'Standard', 'Catch your first wave at the world-famous Bondi Beach and enjoy the vibrant coastal lifestyle.', 4, 'https://images.unsplash.com/photo-1543323063-4700d28362c3?q=80&w=1000&auto=format&fit=crop', TRUE),
(227, 'Darling Harbour Family Fun Pass', 'Sydney', 5, 4, 29999.00, 'Family', 'Premium', 'A family adventure featuring the SEA LIFE Aquarium, WILD LIFE Zoo, and Madame Tussauds Sydney.', 4, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', TRUE),
(228, 'Sydney Harbour Bridge Climb & Sky View', 'Sydney', 3, 2, 34999.00, 'Adventure', 'Premium', 'Scale the heights of the Harbour Bridge for 360-degree views of the city and beyond.', 5, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', TRUE),
(229, 'Blue Mountains Nature & Wildlife Trek', 'Sydney', 4, 3, 15999.00, 'Holiday', 'Standard', 'Escape the city to the stunning Blue Mountains, featuring the Three Sisters and scenic railway rides.', 4, 'https://images.unsplash.com/photo-1528072164453-f4e8ef0d473a?q=80&w=1000&auto=format&fit=crop', TRUE),
(230, 'The Rocks Historical Heritage Walk', 'Sydney', 3, 2, 12999.00, 'Holiday', 'Budget', 'Discover the birthplace of modern Sydney in its oldest neighbourhood, with cobblestone streets and historic pubs.', 3, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', TRUE),
(231, 'Watsons Bay Romantic Sunset Escape', 'Sydney', 4, 3, 45999.00, 'Honeymoon', 'Luxury', 'Enjoy a private seafood dinner at Watsons Bay and watch the sun set over the city skyline across the water.', 5, 'https://images.unsplash.com/photo-1549464100-22435d44752e?q=80&w=1000&auto=format&fit=crop', TRUE),
(232, 'Manly Beach Ferry & Wharf Vibe', 'Sydney', 3, 2, 10999.00, 'Adventure', 'Budget', 'Take the iconic ferry to Manly, enjoy the surf beaches, and explore the trendy wharf-side boutiques.', 3, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. SYDNEY HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(225, 225, 'Park Hyatt Sydney', 'Sydney', 5, 10, 'Opera View Deluxe Room', 'Signature Harbour Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 45000.00),
(226, 226, 'QT Bondi', 'Sydney', 4, 25, 'Coastal Garden Suite', 'Beachside Artisan Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 12000.00),
(227, 227, 'Sophotel Sydney Darling Harbour', 'Sydney', 5, 20, 'Luxury Harbour View Room', 'International Gourmet Buffet', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 18000.00),
(228, 228, 'Shangri-La Sydney', 'Sydney', 5, 15, 'Grand Harbour View Room', 'Horizon Club Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 22000.00),
(229, 229, 'Fairmont Resort Blue Mountains', 'Sydney', 4, 30, 'Signature Valley View Room', 'Mountain Harvest Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 11000.00),
(230, 230, 'The Sebel Sydney Rocks', 'Sydney', 4, 22, 'Heritage Styled One Bedroom Suite', 'Classic colonial Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 9500.00),
(231, 231, 'InterContinental Sydney', 'Sydney', 5, 12, 'Royal Suite - Bridge View', 'Presidential Level Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 35000.00),
(232, 232, 'The Corso Manly Guesthouse', 'Sydney', 3, 15, 'Standard Beach Access Room', 'Surfer s Choice Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 6500.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. SYDNEY ACTIVITIES
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Sydney Opera House Inside Look', 'Go behind the scenes and discover the secrets of the world s most famous performing arts venue.', 'Sydney', 'Bennelong Point', '10:00:00', '13:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('Bondi to Coogee Coastal Walk', 'A spectacular coastal walk featuring beaches, cliffs, bays and rock pools.', 'Sydney', 'Bondi Beach', '08:00:00', '11:00:00', '3 Hours', 500.00, 'https://images.unsplash.com/photo-1543323063-4700d28362c3?q=80&w=1000&auto=format&fit=crop'),
('Sydney Harbour Bridge Climb', 'The ultimate Sydney adventure with a climb to the summit of the iconic bridge.', 'Sydney', 'Cumberland Street', '09:00:00', '12:00:00', '3 Hours', 15000.00, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('SEA LIFE Sydney Aquarium Pass', 'Experience one of the world s largest aquariums with a walk-through glass tunnel.', 'Sydney', 'Darling Harbour', '10:00:00', '17:00:00', 'Full Day', 3500.00, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('Blue Mountains Scenic World Pass', 'Ride the Scenic Railway, Skyway and Cableway for stunning views of the Jamison Valley.', 'Sydney', 'Katoomba', '10:00:00', '16:00:00', 'Full Day', 5500.00, 'https://images.unsplash.com/photo-1528072164453-f4e8ef0d473a?q=80&w=1000&auto=format&fit=crop'),
('Taronga Zoo Harbour View Tour', 'Encounter Australia s unique wildlife with spectacular views of the city skyline.', 'Sydney', 'Mosman', '09:30:00', '17:00:00', 'Full Day', 4500.00, 'https://images.unsplash.com/photo-1528072164453-f4e8ef0d473a?q=80&w=1000&auto=format&fit=crop'),
('Sydney Tower Eye Skywalk', 'Walk on air 268 metres above the city on the Sydney Tower Eye Skywalk.', 'Sydney', 'Market Street', '10:00:00', '20:00:00', '1 Hour', 3000.00, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('Watsons Bay Ferry & Seafood Lunch', 'Take the ferry to Watsons Bay for a classic seafood lunch and coastal walk.', 'Sydney', 'Circular Quay', '11:00:00', '15:00:00', '4 Hours', 4800.00, 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop');

-- 4. SYDNEY FAMOUS PLACES
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('Sydney Opera House', 'Sydney', 'A multi-venue performing arts centre and a masterpiece of 20th-century architecture.', 'Historical/Landmark', 'Bennelong Point', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('Sydney Harbour Bridge', 'Sydney', 'A heritage-listed steel-arch bridge across Sydney Harbour, carrying rail, vehicular, and pedestrian traffic.', 'Historical/Landmark', 'Sydney Harbour', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('Bondi Beach', 'Sydney', 'One of Australia s most famous beaches, known for its surf and white sand.', 'Beach/Recreation', 'Bondi', 'https://images.unsplash.com/photo-1543323063-4700d28362c3?q=80&w=1000&auto=format&fit=crop'),
('Darling Harbour', 'Sydney', 'A large recreational and pedestrian precinct on the western outskirts of the Sydney CBD.', 'City/Plaza', 'Sydney CBD', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop'),
('Royal Botanic Garden', 'Sydney', 'A heritage-listed major botanical garden located at the eastern edge of the Sydney CBD.', 'Nature/Park', 'Mrs Macquarie s Rd', 'https://images.unsplash.com/photo-1528072164453-f4e8ef0d473a?q=80&w=1000&auto=format&fit=crop'),
('The Rocks', 'Sydney', 'An urban locality and historic area of Sydney s city centre, known for its colonial buildings.', 'Historical/District', 'Sydney Harbour', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- EUROPE GRAND TOUR (25 PACKAGES ACROSS 10 CITIES)
-- =========================================================================

-- 1. EUROPE PACKAGES (p_id 233-257)
INSERT INTO public.package_details (p_id, p_name, p_city, days, nights, per_person_price, p_type, category, description, hotel_stars, image_url, is_active) VALUES
-- ROME, ITALY (233-235)
(233, 'Eternal Rome Historical Walk', 'Rome', 3, 2, 18999.00, 'Holiday', 'Standard', 'Walk through history at the Colosseum, Roman Forum, and Pantheon in the heart of the Eternal City.', 4, 'https://images.unsplash.com/photo-1552832230-c0197dd3ef03?q=80&w=1000&auto=format&fit=crop', TRUE),
(234, 'Vatican Treasures & Art Tour', 'Rome', 4, 3, 26999.00, 'Holiday', 'Premium', 'A deep dive into the Vatican Museums, St. Peter s Basilica, and the breathtaking Sistine Chapel.', 5, 'https://images.unsplash.com/photo-1525874623915-220f8c97c9ff?q=80&w=1000&auto=format&fit=crop', TRUE),
(235, 'Trastevere Culinary & Romantic Nights', 'Rome', 3, 2, 21999.00, 'Honeymoon', 'Luxury', 'Experience the bohemian charm of Trastevere with candlelit dinners and authentic Roman street food.', 5, 'https://images.unsplash.com/photo-1515542641795-85edec8c6506?q=80&w=1000&auto=format&fit=crop', TRUE),
-- AMSTERDAM, NETHERLANDS (236-238)
(236, 'Amsterdam Canal & Heritage Cruise', 'Amsterdam', 3, 2, 14999.00, 'Holiday', 'Standard', 'Explore the historic canal ring and visit the Anne Frank House and Rijksmuseum.', 4, 'https://images.unsplash.com/photo-1534351590666-13e3e96b5017?q=80&w=1000&auto=format&fit=crop', TRUE),
(237, 'Dutch Tulips & Windmill Day', 'Amsterdam', 4, 3, 19999.00, 'Family', 'Standard', 'A colorful journey to Keukenhof Gardens and the historic windmills of Zaanse Schans.', 4, 'https://images.unsplash.com/photo-1549076656-88cd802ce3bd?q=80&w=1000&auto=format&fit=crop', TRUE),
(238, 'Amsterdam Nightlife & Modern Art', 'Amsterdam', 3, 2, 16999.00, 'Adventure', 'Budget', 'Experience the vibrant nightlife of the Red Light District and the modern vibes of Amsterdam Noord.', 3, 'https://images.unsplash.com/photo-1512470876302-972fad2aa9dd?q=80&w=1000&auto=format&fit=crop', TRUE),
-- BERLIN, GERMANY (239-240)
(239, 'Berlin Wall & Modern History', 'Berlin', 3, 2, 12999.00, 'Holiday', 'Standard', 'Discover the remnants of the Berlin Wall and the iconic Brandenburg Gate.', 4, 'https://images.unsplash.com/photo-1560969184-10fe8719e047?q=80&w=1000&auto=format&fit=crop', TRUE),
(240, 'Berlin Music & Underground Vibe', 'Berlin', 4, 3, 17999.00, 'Adventure', 'Premium', 'Explore the legendary techno scene and the street art of Friedrichshain and Kreuzberg.', 5, 'https://images.unsplash.com/photo-1599946347371-68eb71b16afc?q=80&w=1000&auto=format&fit=crop', TRUE),
-- BARCELONA, SPAIN (241-243)
(241, 'Gaudi s Masterpieces & Gothic Path', 'Barcelona', 3, 2, 19999.00, 'Holiday', 'Premium', 'Marvel at Sagrada Fam lia, Park G ell, and the winding streets of the Gothic Quarter.', 5, 'https://images.unsplash.com/photo-1583422409516-2895a77efded?q=80&w=1000&auto=format&fit=crop', TRUE),
(242, 'Barceloneta Beach & Tapas Trail', 'Barcelona', 4, 3, 22999.00, 'Family', 'Standard', 'Sun, sea, and sand at Barceloneta, followed by an evening of authentic tapas hopping.', 4, 'https://images.unsplash.com/photo-1523531294919-4bcd0cbb6b21?q=80&w=1000&auto=format&fit=crop', TRUE),
(243, 'Catalonian Wine & Montserrat Trek', 'Barcelona', 5, 4, 31999.00, 'Adventure', 'Luxury', 'Hike the peaks of Montserrat and taste the finest Cava in the Pened s wine region.', 5, 'https://images.unsplash.com/photo-1533230628318-779836173070?q=80&w=1000&auto=format&fit=crop', TRUE),
-- PRAGUE, CZECH REPUBLIC (244-245)
(244, 'Prague Castle & Medieval Old Town', 'Prague', 3, 2, 11999.00, 'Holiday', 'Budget', 'Step into a fairytale at the Charles Bridge and the majestic Prague Castle complex.', 3, 'https://images.unsplash.com/photo-1519677100203-a0e668cdd030?q=80&w=1000&auto=format&fit=crop', TRUE),
(245, 'Bohemian Beer & Nightlife Circuit', 'Prague', 4, 3, 15999.00, 'Adventure', 'Standard', 'Tour the world s best breweries and enjoy the vibrant nightlife in Zizkov.', 4, 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?q=80&w=1000&auto=format&fit=crop', TRUE),
-- VIENNA, AUSTRIA (246-247)
(246, 'Vienna Imperial Palaces & Opera', 'Vienna', 4, 3, 28999.00, 'Holiday', 'Premium', 'Experience the grandeur of Sch nbrunn Palace and a world-class performance at the State Opera.', 5, 'https://images.unsplash.com/photo-1516550893923-42d28e5677af?q=80&w=1000&auto=format&fit=crop', TRUE),
(247, 'Viennese Coffee House & Art Walk', 'Vienna', 3, 2, 14999.00, 'Holiday', 'Standard', 'Savor a Sacher Torte in a historic coffee house and visit the Belvedere Museum.', 4, 'https://images.unsplash.com/photo-1520542099817-0d19524eccca?q=80&w=1000&auto=format&fit=crop', TRUE),
-- VENICE, ITALY (248-250)
(248, 'Venice Gondola Romance & St. Marks', 'Venice', 3, 2, 34999.00, 'Honeymoon', 'Luxury', 'Float down the Grand Canal and discover the gold mosaics of St. Mark s Basilica.', 5, 'https://images.unsplash.com/photo-1514890547357-a9ee2887ad8e?q=80&w=1000&auto=format&fit=crop', TRUE),
(249, 'Murano & Burano Colorful Island Duo', 'Venice', 4, 3, 22999.00, 'Family', 'Standard', 'Visit the glass-blowing workshops of Murano and the brightly painted houses of Burano.', 4, 'https://images.unsplash.com/photo-1523906834658-6e24ef2386f9?q=80&w=1000&auto=format&fit=crop', TRUE),
(250, 'Venetian Masks & Hidden Calle Tour', 'Venice', 3, 2, 18999.00, 'Holiday', 'Standard', 'Learn the art of mask making and explore the quiet, winding backstreets of Venice.', 4, 'https://images.unsplash.com/photo-1527631746610-bca00a040d60?q=80&w=1000&auto=format&fit=crop', TRUE),
-- SANTORINI, GREECE (251-253)
(251, 'Oia Sunset & Caldera View Bliss', 'Santorini', 3, 2, 39999.00, 'Honeymoon', 'Luxury', 'Witness the world s most famous sunset from your private infinity pool in Oia.', 5, 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000&auto=format&fit=crop', TRUE),
(252, 'Santorini Volcanic Beach & Wine Path', 'Santorini', 4, 3, 25999.00, 'Holiday', 'Premium', 'Relax on the Red Beach and taste volcanic wines at sunset-facing vineyards.', 5, 'https://images.unsplash.com/photo-1533105079780-92b9be482077?q=80&w=1000&auto=format&fit=crop', TRUE),
(253, 'Santorini Island Catamaran Cruise', 'Santorini', 5, 4, 49999.00, 'Luxury', 'Luxury', 'Sail around the caldera, swim in hot springs, and enjoy a gourmet BBQ on board.', 5, 'https://images.unsplash.com/photo-1469796466635-455ede02892d?q=80&w=1000&auto=format&fit=crop', TRUE),
-- LISBON, PORTUGAL (254-255)
(254, 'Lisbon Hills & Belem Tower Path', 'Lisbon', 3, 2, 13999.00, 'Holiday', 'Standard', 'Ride the historic Tram 28 and taste the famous Past is de Bel m by the Tagus river.', 4, 'https://images.unsplash.com/photo-1585208798174-6cedd862099b?q=80&w=1000&auto=format&fit=crop', TRUE),
(255, 'Sintra Fairytale Palaces Day Trip', 'Lisbon', 4, 3, 19999.00, 'Adventure', 'Premium', 'Explore the colorful Pena Palace and the mystical tunnels of Quinta da Regaleira.', 5, 'https://images.unsplash.com/photo-1580674239581-3fcf59b109e9?q=80&w=1000&auto=format&fit=crop', TRUE),
-- BUDAPEST, HUNGARY (256-257)
(256, 'Budapest Thermal Baths & Danube Night', 'Budapest', 3, 2, 11999.00, 'Holiday', 'Budget', 'Soak in the Sz chenyi Baths and enjoy a sparkling night cruise on the Danube.', 3, 'https://images.unsplash.com/photo-1551816230-ef5deaed4a28?q=80&w=1000&auto=format&fit=crop', TRUE),
(257, 'Buda Castle & Ruin Bar Experience', 'Budapest', 4, 3, 16999.00, 'Adventure', 'Standard', 'Explore the historic Buda Castle and experience the unique atmosphere of ruin bars.', 4, 'https://images.unsplash.com/photo-1520542099817-0d19524eccca?q=80&w=1000&auto=format&fit=crop', TRUE) ON CONFLICT (p_id) DO NOTHING;

-- 2. EUROPE HOTELS
INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(233, 233, 'Hotel Quirinale Rome', 'Rome', 4, 30, 'Classic Imperial Room', 'Italian Buffet Breakfast', 'https://images.unsplash.com/photo-1551882547-ff43c61f3c3a?q=80&w=1000&auto=format&fit=crop', 9500.00),
(234, 234, 'Hotel Eden - Dorchester Collection', 'Rome', 5, 12, 'Vatican View Suite', 'Gourmet Rooftop Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 25000.00),
(235, 235, 'Villa Agrippina Gran Meli ', 'Rome', 5, 15, 'Garden Bliss Suite', 'Bohemian Artisan Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 21000.00),
(236, 236, 'NH Collection Amsterdam Barbizon Palace', 'Amsterdam', 4, 25, 'Canal Side Superior Room', 'Continental Dutch Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 8500.00),
(237, 237, 'Pulitzer Amsterdam', 'Amsterdam', 5, 20, 'Unique Heritage Suite', 'Garden View Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 18000.00),
(238, 238, 'W Amsterdam', 'Amsterdam', 5, 18, 'Wonderful Room - City View', 'Modern Dutch Buffet', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 15000.00),
(239, 239, 'Hotel Adlon Kempinski Berlin', 'Berlin', 5, 15, 'Brandenburg Gate View Room', 'Royal Imperial Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 22000.00),
(240, 240, 'Michelberger Hotel', 'Berlin', 3, 30, 'Loft Space', 'Underground Organic Breakfast', 'https://images.unsplash.com/photo-1512411030467-36e4b8559098?q=80&w=1000&auto=format&fit=crop', 7500.00),
(241, 241, 'W Barcelona', 'Barcelona', 5, 20, 'Wonderful Room - Sea View', 'Mediterranean Fusion Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 28000.00),
(242, 242, 'Hotel Arts Barcelona', 'Barcelona', 5, 25, 'Penthouse City View', 'Oceanfront Gourmet Breakfast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 24000.00),
(243, 243, 'Alma Barcelona GL', 'Barcelona', 5, 12, 'Montserrat View Suite', 'Catalonian Artisan Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 19000.00),
(244, 244, 'Hotel Kings Court Prague', 'Prague', 5, 20, 'Deluxe Old Town Room', 'Medieval Style Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 11000.00),
(245, 245, 'Augustine, a Luxury Collection Hotel', 'Prague', 5, 15, 'Castle View Suite', 'Monastic Gourmet Breakfast', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?q=80&w=1000&auto=format&fit=crop', 18000.00),
(246, 246, 'Hotel Sacher Wien', 'Vienna', 5, 10, 'Deluxe Opera Suite', 'Sacher Torte Special Breakfast', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 35000.00),
(247, 247, 'The Ritz-Carlton, Vienna', 'Vienna', 5, 18, 'Premium City View Room', 'Palace Style Buffet', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 21000.00),
(248, 248, 'Hotel Danieli, Venice', 'Venice', 5, 12, 'Grand Canal Heritage Room', 'Romantic Lagoon Breakfast', 'https://images.unsplash.com/photo-1514890547357-a9ee2887ad8e?q=80&w=1000&auto=format&fit=crop', 38000.00),
(249, 249, 'Belmond Hotel Cipriani', 'Venice', 5, 15, 'Garden View Oasis', 'Venetian Elite Breakfast', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?q=80&w=1000&auto=format&fit=crop', 42000.00),
(250, 250, 'Gritti Palace', 'Venice', 5, 10, 'Venetian Grand Suite', 'Doges Level Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 48000.00),
(251, 251, 'Andronis Luxury Suites', 'Santorini', 5, 8, 'Infinity Pool Suite - Caldera View', 'Aegean Gourmet Breakfast', 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000&auto=format&fit=crop', 49000.00),
(252, 252, 'Katikies Santorini', 'Santorini', 5, 10, 'Superior Cave Room', 'Cycladic Artisan Breakfast', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?q=80&w=1000&auto=format&fit=crop', 32000.00),
(253, 253, 'Canaves Oia Luxury Villa', 'Santorini', 5, 5, 'Master Villa - Private Pool', 'Royal Island Breakfast', 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000&auto=format&fit=crop', 48000.00),
(254, 254, 'Four Seasons Hotel Ritz Lisbon', 'Lisbon', 5, 20, 'Tejo Riverside View Room', 'Past is de Bel m Buffet', 'https://images.unsplash.com/photo-1585208798174-6cedd862099b?q=80&w=1000&auto=format&fit=crop', 22000.00),
(255, 255, 'Tivoli Avenida Liberdade Lisboa', 'Lisbon', 5, 25, 'Premium Avenue Room', 'Artisan Portuguese Breakfast', 'https://images.unsplash.com/photo-1566665797739-1674de7a421a?q=80&w=1000&auto=format&fit=crop', 16000.00),
(256, 256, 'Four Seasons Hotel Gresham Palace', 'Budapest', 5, 15, 'Danube River View Room', 'Gresham Royal Breakfast', 'https://images.unsplash.com/photo-1551816230-ef5deaed4a28?q=80&w=1000&auto=format&fit=crop', 28000.00),
(257, 257, 'Aria Hotel Budapest', 'Budapest', 5, 18, 'Music Legend Suite', 'Artisan Hungarian Breakfast', 'https://images.unsplash.com/photo-1520542099817-0d19524eccca?q=80&w=1000&auto=format&fit=crop', 15000.00) ON CONFLICT (h_id) DO NOTHING;

INSERT INTO public.hotel (h_id, p_id, hotel_name, hotel_city, hotel_stars, total_room, room_type, meal_plan, hotel_img, price) VALUES
(97, 97, 'The Himalayan', 'Manali', 5, 20, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 12000.00) ON CONFLICT (h_id) DO NOTHING;

-- 3. EUROPE ACTIVITIES (Representative Activities)
INSERT INTO public.activity (activity_name, description, city, location, start_time, end_time, duration, price, image_url) VALUES
('Colosseum & Forum Guided Tour', 'Walk in the footsteps of gladiators and senators at Rome s most iconic landmarks.', 'Rome', 'Colosseum', '09:00:00', '12:00:00', '3 Hours', 2500.00, 'https://images.unsplash.com/photo-1552832230-c0197dd3ef03?q=80&w=1000&auto=format&fit=crop'),
('Amsterdam Canal Dinner Cruise', 'Enjoy a gourmet 4-course meal as you glide past the twinkling lights of Amsterdam s canals.', 'Amsterdam', 'Central Station', '19:30:00', '22:00:00', '2.5 Hours', 6500.00, 'https://images.unsplash.com/photo-1534351590666-13e3e96b5017?q=80&w=1000&auto=format&fit=crop'),
('Berlin Wall & East Side Gallery Walk', 'Discover the history of the divided city through the world s largest open-air gallery.', 'Berlin', 'M hlenstra e', '15:00:00', '17:00:00', '2 Hours', 1200.00, 'https://images.unsplash.com/photo-1560969184-10fe8719e047?q=80&w=1000&auto=format&fit=crop'),
('Sagrada Famlia Fast-Track Entry', 'Marvel at Gaudi s unfinished masterpiece with a skip-the-line guided audio tour.', 'Barcelona', 'Carrer de Mallorca', '10:00:00', '12:00:00', '2 Hours', 2200.00, 'https://images.unsplash.com/photo-1583422409516-2895a77efded?q=80&w=1000&auto=format&fit=crop'),
('Prague Castle Medieval Quest', 'Explore the halls, cathedrals and gardens of the largest ancient castle in the world.', 'Prague', 'Hradcany', '11:00:00', '14:00:00', '3 Hours', 1800.00, 'https://images.unsplash.com/photo-1519677100203-a0e668cdd030?q=80&w=1000&auto=format&fit=crop'),
('Vienna State Opera Backstage', 'Go behind the scenes of one of the world s leading opera houses.', 'Vienna', 'Opernring', '14:00:00', '15:00:00', '1 Hour', 1500.00, 'https://images.unsplash.com/photo-1516550893923-42d28e5677af?q=80&w=1000&auto=format&fit=crop'),
('Venice Grand Canal Gondola Ride', 'The quintessential Venetian experience: a private gondola ride past historic palaces.', 'Venice', 'San Marco', '18:00:00', '18:30:00', '30 Mins', 8500.00, 'https://images.unsplash.com/photo-1514890547357-a9ee2887ad8e?q=80&w=1000&auto=format&fit=crop'),
('Santorini Caldera Sunset Cruise', 'Sail across the turquoise waters of the caldera as the sun dips below the horizon in Oia.', 'Santorini', 'Ammoudi Bay', '16:00:00', '20:00:00', '4 Hours', 12000.00, 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000&auto=format&fit=crop'),
('Lisbon Tram 28 Heritage Ride', 'Cycle through the steep narrow streets of the Alfama district on the iconic yellow tram.', 'Lisbon', 'Martim Moniz', '09:00:00', '11:00:00', '2 Hours', 800.00, 'https://images.unsplash.com/photo-1585208798174-6cedd862099b?q=80&w=1000&auto=format&fit=crop'),
('Budapest Thermal Bath Day Pass', 'Relax and rejuvenate in the grand Sz chenyi Thermal Baths, the largest in Europe.', 'Budapest', ' llatkerti krt.', '10:00:00', '20:00:00', 'Full Day', 3500.00, 'https://images.unsplash.com/photo-1551816230-ef5deaed4a28?q=80&w=1000&auto=format&fit=crop');

-- 4. EUROPE FAMOUS PLACES (One per city)
INSERT INTO public.toure_city_places (place_name, city, description, place_type, place_location, image_url) VALUES
('The Colosseum', 'Rome', 'A giant amphitheatre in the centre of the city of Rome, a symbol of the Roman Empire.', 'Historical/Landmark', 'Piazza del Colosseo', 'https://images.unsplash.com/photo-1552832230-c0197dd3ef03?q=80&w=1000&auto=format&fit=crop'),
('Anne Frank House', 'Amsterdam', 'A biographical museum dedicated to Jewish wartime diarist Anne Frank.', 'Historical/Museum', 'Prinsengracht', 'https://images.unsplash.com/photo-1534351590666-13e3e96b5017?q=80&w=1000&auto=format&fit=crop'),
('Brandenburg Gate', 'Berlin', 'An 18th-century neoclassical monument in Berlin, a symbol of European unity and peace.', 'Historical/Landmark', 'Pariser Platz', 'https://images.unsplash.com/photo-1560969184-10fe8719e047?q=80&w=1000&auto=format&fit=crop'),
('Sagrada Famlia', 'Barcelona', 'A large unfinished Roman Catholic minor basilica in Barcelona, designed by Antoni Gaud .', 'Historical/Religious', 'Mallorca Street', 'https://images.unsplash.com/photo-1583422409516-2895a77efded?q=80&w=1000&auto=format&fit=crop'),
('Charles Bridge', 'Prague', 'A medieval stone arch bridge that crosses the Vltava river in Prague.', 'Historical/Landmark', 'Old Town', 'https://images.unsplash.com/photo-1519677100203-a0e668cdd030?q=80&w=1000&auto=format&fit=crop'),
('Sch nbrunn Palace', 'Vienna', 'The main summer residence of the Habsburg rulers, known for its rococo interior.', 'Historical/Palace', 'Sch nbrunner Schlo stra e', 'https://images.unsplash.com/photo-1516550893923-42d28e5677af?q=80&w=1000&auto=format&fit=crop'),
('St. Mark s Basilica', 'Venice', 'The cathedral church of the Roman Catholic Archdiocese of Venice, northern Italy.', 'Historical/Religious', 'Piazza San Marco', 'https://images.unsplash.com/photo-1514890547357-a9ee2887ad8e?q=80&w=1000&auto=format&fit=crop'),
('Oia Sunset Point', 'Santorini', 'The most famous spot on the island to witness the spectacular Aegean sunset.', 'Nature/Landmark', 'Oia', 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000&auto=format&fit=crop'),
('Bel m Tower', 'Lisbon', 'A 16th-century fortification located in Lisbon that served as a point of embarkation and disembarkation.', 'Historical/Landmark', 'Bel m', 'https://images.unsplash.com/photo-1585208798174-6cedd862099b?q=80&w=1000&auto=format&fit=crop'),
('Hungarian Parliament Building', 'Budapest', 'The seat of the National Assembly of Hungary, a notable landmark on the bank of the Danube.', 'Historical/Landmark', 'Kossuth Lajos t r', 'https://images.unsplash.com/photo-1551816230-ef5deaed4a28?q=80&w=1000&auto=format&fit=crop');

-- =========================================================================
-- SANDBOX USER DATA (50 USERS)
-- =========================================================================

INSERT INTO public.user (u_id, full_name, email, password, phone, role, dob, gender, age, address, city, state, aadhaar_number, pan_number, passport_number, passport_expiry) VALUES
('admin-001', 'Admin User', 'admin@tripzza.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9999999999', 'admin', '1980-01-01', 'Other', 40, 'Admin HQ', 'Mumbai', 'Maharashtra', '000000000000', 'ADMIN1234A', 'P0000000', '2030-01-01'),
('ui-101', 'Arjun Mehta', 'arjun.mehta@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9876543210', 'user', '1990-05-15', 'Male', 33, '102, Skyline Towers, Andheri West', 'Mumbai', 'Maharashtra', '123456789012', 'ABCDE1234A', 'P1234567', '2030-12-31'),
('ui-102', 'Priya Sharma', 'priya.sharma@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9812345678', 'user', '1992-08-20', 'Female', 31, '45, Rose Garden Layout, Koramangala', 'Bengaluru', 'Karnataka', '234567890123', 'BCDEF2345B', 'P2345678', '2031-06-15'),
('ui-103', 'Karan Iyer', 'karan.iyer@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9823456789', 'user', '1988-11-10', 'Male', 35, 'Sector 15, Near Metro Station', 'Gurugram', 'Haryana', '345678901234', 'CDEFG3456C', 'P3456789', '2029-10-20'),
('ui-104', 'Anjali Nair', 'anjali.nair@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9834567890', 'user', '1995-02-28', 'Female', 28, 'Green View Apartment, Thiruvananthapuram', 'Trivandrum', 'Kerala', '456789012345', 'DEFGH4567D', 'P4567890', '2032-03-12'),
('ui-105', 'Rohan Gupta', 'rohan.gupta@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9845678901', 'user', '1985-07-04', 'Male', 38, 'Chowringhee Lane', 'Kolkata', 'West Bengal', '567890123456', 'EFGHI5678E', 'P5678901', '2028-09-05'),
('ui-106', 'Sanya Malhotra', 'sanya.m@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9856789012', 'user', '1993-12-12', 'Female', 30, 'Civil Lines', 'Jaipur', 'Rajasthan', '678901234567', 'FGHIJ6789F', 'P6789012', '2033-01-10'),
('ui-107', 'Vikram Singh', 'vikram.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9867890123', 'user', '1982-03-25', 'Male', 41, 'Model Town', 'Ludhiana', 'Punjab', '789012345678', 'GHIJK7890G', 'P7890123', '2027-05-22'),
('ui-108', 'Meera Reddy', 'meera.r@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9878901234', 'user', '1991-09-18', 'Female', 32, 'Banjara Hills', 'Hyderabad', 'Telangana', '890123456789', 'HIJKL8901H', 'P8901234', '2031-11-30'),
('ui-109', 'Aditya Verma', 'aditya.v@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9889012345', 'user', '1987-06-30', 'Male', 36, 'Gomti Nagar', 'Lucknow', 'Uttar Pradesh', '901234567890', 'IJKLM9012I', 'P9012345', '2029-08-14'),
('ui-110', 'Sneha Patil', 'sneha.p@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9890123456', 'user', '1994-01-05', 'Female', 29, 'Shivaji Nagar', 'Pune', 'Maharashtra', '012345678901', 'JKLMN0123J', 'P0123456', '2032-07-19'),
('ui-111', 'Rahul Deshmukh', 'rahul.d@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9801234567', 'user', '1989-04-12', 'Male', 34, 'Deccan Gymkhana', 'Pune', 'Maharashtra', '123409876543', 'KLMNO1234K', 'P1122334', '2030-05-20'),
('ui-112', 'Ishani Bose', 'ishani.b@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9812457890', 'user', '1996-10-31', 'Female', 27, 'Salt Lake Sector 5', 'Kolkata', 'West Bengal', '234510987654', 'LMNOP2345L', 'P2233445', '2034-02-14'),
('ui-113', 'Zayed Khan', 'zayed.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9823568901', 'user', '1984-02-14', 'Male', 39, 'Colaba Causeway', 'Mumbai', 'Maharashtra', '345621098765', 'MNOPQ3456M', 'P3344556', '2028-11-11'),
('ui-114', 'Tanvi Joshi', 'tanvi.j@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9834679012', 'user', '1992-05-22', 'Female', 31, 'Ellis Bridge', 'Ahmedabad', 'Gujarat', '456732109876', 'NOPQR4567N', 'P4455667', '2031-09-09'),
('ui-115', 'Abhishek Mani', 'abhishek.m@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9845780123', 'user', '1986-08-30', 'Male', 37, 'Anna Nagar', 'Chennai', 'Tamil Nadu', '567843210987', 'OPQRS5678O', 'P5566778', '2029-12-25'),
('ui-116', 'Ritika Kapoor', 'ritika.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9856891234', 'user', '1997-03-15', 'Female', 26, 'Vasant Kunj', 'New Delhi', 'Delhi', '678954321098', 'PQRST6789P', 'P6677889', '2035-06-30'),
('ui-117', 'Siddharth Malotra', 'sid.m@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9867902345', 'user', '1990-11-20', 'Male', 33, 'Indira Nagar', 'Bengaluru', 'Karnataka', '789065432109', 'QRSTU7890Q', 'P7788990', '2030-08-15'),
('ui-118', 'Kavita Saini', 'kavita.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9878013456', 'user', '1988-01-10', 'Female', 35, 'Chandni Chowk', 'Delhi', 'Delhi', '890176543210', 'RSTUV8901R', 'P8899001', '2029-01-05'),
('ui-119', 'Manish Pandey', 'manish.p@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9889124567', 'user', '1983-12-25', 'Male', 40, 'Civil Lines', 'Nainital', 'Uttarakhand', '901287654321', 'STUVW9012S', 'P9900112', '2028-05-30'),
('ui-120', 'Pooja Hegde', 'pooja.h@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9890235678', 'user', '1995-10-13', 'Female', 28, 'Marine Drive', 'Kochi', 'Kerala', '012398765432', 'TUVWX0123T', 'P0011223', '2032-12-24'),
('ui-121', 'Akash Mishra', 'akash.m@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9801346789', 'user', '1991-04-22', 'Male', 32, 'Gomti Nagar', 'Lucknow', 'Uttar Pradesh', '123456543210', 'UVWXY1234U', 'P1122445', '2031-07-22'),
('ui-122', 'Sushmita Sen', 'sush.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9812457891', 'user', '1985-11-19', 'Female', 38, 'Bandra West', 'Mumbai', 'Maharashtra', '234567654321', 'VWXYZ2345V', 'P2233556', '2028-02-10'),
('ui-123', 'Varun Dhavan', 'varun.d@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9823568902', 'user', '1987-04-24', 'Male', 36, 'Andheri East', 'Mumbai', 'Maharashtra', '345678765432', 'WXYZA3456W', 'P3344667', '2029-06-18'),
('ui-124', 'Kriti Sanon', 'kriti.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9834679013', 'user', '1990-07-27', 'Female', 33, 'Vasant Vihar', 'New Delhi', 'Delhi', '456789876543', 'XYZAB4567X', 'P4455778', '2030-10-05'),
('ui-125', 'Tiger Shroff', 'tiger.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9845780124', 'user', '1992-03-02', 'Male', 31, 'Juhu Vile Parle', 'Mumbai', 'Maharashtra', '567890987654', 'YZABC5678Y', 'P5566889', '2031-04-12'),
('ui-126', 'Shraddha Kapoor', 'shraddha.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9856891235', 'user', '1989-03-03', 'Female', 34, 'Lokhandwala', 'Mumbai', 'Maharashtra', '678901098765', 'ZABCD6789Z', 'P6677990', '2030-01-20'),
('ui-127', 'Ranbir Kapoor', 'ranbir.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9867902346', 'user', '1982-09-28', 'Male', 41, 'Pali Hill', 'Mumbai', 'Maharashtra', '789012109876', 'ABCDE7890A', 'P7788001', '2027-12-15'),
('ui-128', 'Alia Bhatt', 'alia.b@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9878013457', 'user', '1993-03-15', 'Female', 30, 'Silver Beach', 'Mumbai', 'Maharashtra', '890123210987', 'BCDEF8901B', 'P8899112', '2033-05-18'),
('ui-129', 'Ayushmann Khurrana', 'ayush.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9889124568', 'user', '1984-09-14', 'Male', 39, 'Sector 10', 'Chandigarh', 'Punjab', '901234321098', 'CDEFG9012C', 'P9900223', '2028-09-25'),
('ui-130', 'Bhumi Pednekar', 'bhumi.p@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9890235679', 'user', '1989-07-18', 'Female', 34, 'Andheri West', 'Mumbai', 'Maharashtra', '012345432109', 'DEFGH0123D', 'P0011334', '2031-02-14'),
('ui-131', 'Vicky Kaushal', 'vicky.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9801346790', 'user', '1988-05-16', 'Male', 35, 'Seven Bungalows', 'Mumbai', 'Maharashtra', '123456543211', 'EFGHI1234E', 'P1122556', '2029-08-30'),
('ui-132', 'Katrina Kaif', 'kat.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9812457892', 'user', '1983-07-16', 'Female', 40, 'Imperial Heights', 'Mumbai', 'Maharashtra', '234567654322', 'FGHIJ2345F', 'P2233667', '2027-11-20'),
('ui-133', 'Rajkummar Rao', 'raj.r@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9823568903', 'user', '1984-08-31', 'Male', 39, 'Sushant Lok', 'Gurugram', 'Haryana', '345678765433', 'GHIJK3456G', 'P3344778', '2028-10-12'),
('ui-134', 'Janhvi Kapoor', 'janhvi.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9834679014', 'user', '1997-03-06', 'Female', 26, 'Lokhandwala', 'Mumbai', 'Maharashtra', '456789876544', 'HIJKL4567H', 'P4455889', '2035-12-31'),
('ui-135', 'Kartik Aaryan', 'kartik.a@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9845780125', 'user', '1990-11-22', 'Male', 33, 'Versova', 'Mumbai', 'Maharashtra', '567890987655', 'IJKLM5678I', 'P5566990', '2030-05-15'),
('ui-136', 'Sara Ali Khan', 'sara.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9856891236', 'user', '1995-08-12', 'Female', 28, 'Bandra Kurla', 'Mumbai', 'Maharashtra', '678901098766', 'JKLMN6789J', 'P6677001', '2032-09-20'),
('ui-137', 'Ranveer Singh', 'ranveer.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9867902347', 'user', '1985-07-06', 'Male', 38, 'Sea Springs', 'Mumbai', 'Maharashtra', '789012109877', 'KLMNO7890K', 'P7788112', '2028-06-18'),
('ui-138', 'Deepika Padukone', 'deepika.p@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9878013458', 'user', '1986-01-05', 'Female', 37, 'Beauchamps', 'Mumbai', 'Maharashtra', '890123210988', 'LMNOP8901L', 'P8899223', '2029-03-30'),
('ui-139', 'Shahid Kapoor', 'shahid.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9889124569', 'user', '1981-02-25', 'Male', 42, 'Versova Beach', 'Mumbai', 'Maharashtra', '901234321099', 'MNOPQ9012M', 'P9900334', '2026-12-31'),
('ui-140', 'Kareena Kapoor', 'kareena.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9890235680', 'user', '1980-09-21', 'Female', 43, 'Fortune Heights', 'Mumbai', 'Maharashtra', '012345432111', 'NOPQR0123N', 'P0011445', '2026-05-20'),
('ui-141', 'Hrithik Roshan', 'hrithik.r@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9801346791', 'user', '1974-01-10', 'Male', 50, 'Lotus Residency', 'Mumbai', 'Maharashtra', '123456543222', 'OPQRS1234O', 'P1122667', '2025-10-15'),
('ui-142', 'Priyanka Chopra', 'priyanka.c@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9812457893', 'user', '1982-07-18', 'Female', 41, 'Sky Vistas', 'Mumbai', 'Maharashtra', '234567654333', 'PQRST2345P', 'P2233778', '2027-04-12'),
('ui-143', 'Anushka Sharma', 'anushka.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9823568904', 'user', '1988-05-01', 'Female', 35, 'Worli Sea Face', 'Mumbai', 'Maharashtra', '345678765444', 'QRSTU3456Q', 'P3344889', '2029-12-05'),
('ui-144', 'Virat Kohli', 'virat.k@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9834679015', 'user', '1988-11-05', 'Male', 35, 'Emirates Towers', 'Gurugram', 'Haryana', '456789876555', 'RSTUV4567R', 'P4455990', '2029-02-28'),
('ui-145', 'M.S. Dhoni', 'ms.dhoni@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9845780126', 'user', '1981-07-07', 'Male', 42, 'Ranchi Estate', 'Ranchi', 'Jharkhand', '567890987666', 'STUVW5678S', 'P5566001', '2026-09-15'),
('ui-146', 'Rohit Sharma', 'rohit.s@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9856891237', 'user', '1987-04-30', 'Male', 36, 'Ahuja Towers', 'Mumbai', 'Maharashtra', '678901098777', 'TUVWX6789T', 'P6677112', '2029-01-20'),
('ui-147', 'Hardik Pandya', 'hardik.p@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9867902348', 'user', '1993-10-11', 'Male', 30, 'Pandya House', 'Baroda', 'Gujarat', '789012109888', 'UVWXY7890U', 'P7788223', '2033-03-31'),
('ui-148', 'Jasprit Bumrah', 'jasprit.b@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9878013459', 'user', '1993-12-06', 'Male', 30, 'Navrangpura', 'Ahmedabad', 'Gujarat', '890123210999', 'VWXYZ8901V', 'P8899334', '2033-12-12'),
('ui-149', 'K.L. Rahul', 'kl.rahul@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9889124570', 'user', '1992-04-18', 'Male', 31, 'Indiranagar', 'Bengaluru', 'Karnataka', '901234321111', 'WXYZA9012W', 'P9900445', '2032-06-30'),
('ui-150', 'Rishabh Pant', 'rishabh.p@example.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', '9890235681', 'user', '1997-10-04', 'Male', 26, 'Roorkee Town', 'Roorkee', 'Uttarakhand', '012345432222', 'XYZAB0123X', 'P0011556', '2035-10-04') ON CONFLICT (u_id) DO NOTHING;

SELECT setval('hotel_h_id_seq', (SELECT MAX(h_id) FROM public.hotel));

-- =========================================================================
-- PHOTO GALLERY DATA (150 IMAGES)
-- =========================================================================

INSERT INTO public.photo_gallery (title, description, img_url, category, city_name, uploaded_by, u_id) VALUES
('Sun-kissed Baga', 'Early morning vibes at Baga beach.', 'https://images.unsplash.com/photo-1614082242765-7c98ca0f3df3?q=80&w=1000&auto=format&fit=crop', 'Beach', 'Goa', 'Admin', 'admin-001'),
('Heritage of Old Goa', 'The majestic Basilica of Bom Jesus.', 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Goa', 'Arjun Mehta', 'ui-101'),
('South Goa Serenity', 'Unspoiled white sands of Palolem.', 'https://images.unsplash.com/photo-1506461883276-594a12b11cf3?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Goa', 'Priya Sharma', 'ui-102'),
('Calangute Sunset', 'A vibrant evening at the Queen of Beaches.', 'https://images.unsplash.com/photo-1515238152791-8216bfdf89a7?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Goa', 'Karan Iyer', 'ui-103'),
('Dudhsagar Falls', 'Witnessing the milk-like waterfall.', 'https://images.unsplash.com/photo-1589136140057-a8323946e1cc?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Goa', 'Anjali Nair', 'ui-104'),
('Red Fort Grandeur', 'The iconic Mughal fortress of Delhi.', 'https://images.unsplash.com/photo-1598333104727-91544a04e334?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Delhi', 'Admin', 'admin-001'),
('India Gate at Night', 'Honoring the heroes under the lights.', 'https://images.unsplash.com/photo-1587474260584-1f35a74a8b46?q=80&w=1000&auto=format&fit=crop', 'Monument', 'Delhi', 'Rohan Gupta', 'ui-105'),
('Lotus Temple Peace', 'Finding tranquility in the heart of the city.', 'https://images.unsplash.com/photo-1548013146-72479768bbaa?q=80&w=1000&auto=format&fit=crop', 'Religious', 'Delhi', 'Sanya Malhotra', 'ui-110'),
('Humayuns Garden', 'The precursor to the Taj Mahal.', 'https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?q=80&w=1000&auto=format&fit=crop', 'Historical', 'Delhi', 'Vikram Singh', 'ui-107'),
('Old Delhi Spices', 'The aromatic markets of Chandni Chowk.', 'https://images.unsplash.com/photo-1523315222047-9759ad26233d?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Delhi', 'Meera Reddy', 'ui-108'),
('Taj Mahal Sunrise', 'The ultimate symbol of love in the morning light.', 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Agra', 'Admin', 'admin-001'),
('Agra Fort Walls', 'Walking through the red stone fortress.', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?q=80&w=1000&auto=format&fit=crop', 'Historical', 'Agra', 'Aditya Verma', 'ui-109'),
('Mehtab Bagh View', 'Reflection of the Taj on the Yamuna.', 'https://images.unsplash.com/photo-1524312739316-29853408c5bf?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Agra', 'Sneha Patil', 'ui-110'),
('Itimad-ud-Daulah', 'The Baby Taj of Agra.', 'https://images.unsplash.com/photo-1582234372722-50d7ccc30e5b?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Agra', 'Rahul Deshmukh', 'ui-111'),
('Fatehpur Sikri', 'The abandoned Mughal capital.', 'https://images.unsplash.com/photo-1563855589-9a2d33e507b1?q=80&w=1000&auto=format&fit=crop', 'Historical', 'Agra', 'Ishani Bose', 'ui-112'),
('Gateway of India', 'Mumbai s iconic welcome arch.', 'https://images.unsplash.com/photo-1566552881560-0be862a7c445?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Mumbai', 'Admin', 'admin-001'),
('Marine Drive Lights', 'The Queens Necklace at night.', 'https://images.unsplash.com/photo-1570160897040-d828d1162cc4?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Mumbai', 'Zayed Khan', 'ui-113'),
('Elephanta Caves', 'Ancient rock-cut temples.', 'https://images.unsplash.com/photo-1624633215997-e85df6495b6c?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Mumbai', 'Tanvi Joshi', 'ui-114'),
('Bandra-Worli Sea Link', 'Modern engineering marvel.', 'https://images.unsplash.com/photo-1562613531-72901377721c?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Mumbai', 'Abhishek Mani', 'ui-115'),
('Colaba Streets', 'The bustling vibe of South Mumbai.', 'https://images.unsplash.com/photo-1596402184320-417d7178b2cd?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Mumbai', 'Ritika Kapoor', 'ui-116'),
('Lalbagh Botanics', 'Green escape in the Garden City.', 'https://images.unsplash.com/photo-1597051761611-d9777f98c8c6?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Bengaluru', 'Admin', 'admin-001'),
('Bangalore Palace', 'Indo-Islamic and Scottish Gothic architecture.', 'https://images.unsplash.com/photo-1492571350019-22de08371fd3?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Bengaluru', 'Siddharth Malotra', 'ui-117'),
('Cubbon Park Mornings', 'Jogging through the lung of Bangalore.', 'https://images.unsplash.com/photo-1627440439609-b68140228795?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Bengaluru', 'Kavita Saini', 'ui-118'),
('Vidhana Soudha Statehood', 'The seat of Karantaka power.', 'https://images.unsplash.com/photo-1523730205962-6b99e747ef05?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Bengaluru', 'Manish Pandey', 'ui-119'),
('Indiranagar Cafes', 'Socializing in the trendy suburb.', 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Bengaluru', 'Pooja Hegde', 'ui-120'),
('Howrah Bridge Glow', 'The pride of Kolkata over the Hooghly.', 'https://images.unsplash.com/photo-1558416075-8ec661645347?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Kolkata', 'Admin', 'admin-001'),
('Victoria Memorial', 'Stunning white marble in the sun.', 'https://images.unsplash.com/photo-1588096344314-72929e0dc434?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Kolkata', 'Akash Mishra', 'ui-121'),
('Park Street Evenings', 'The heart of Kolkata nightlife.', 'https://images.unsplash.com/photo-1582234372722-50d7ccc30e5b?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Kolkata', 'Sushmita Sen', 'ui-122'),
('Dakshineswar Kali', 'Peaceful temple on the river bank.', 'https://images.unsplash.com/photo-1518837695029-7ca65691069c?q=80&w=1000&auto=format&fit=crop', 'Religious', 'Kolkata', 'Varun Dhavan', 'ui-123'),
('Kolkata Tram Ride', 'A nostalgic journey through history.', 'https://images.unsplash.com/photo-1570535311090-f5a6b57905f1?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Kolkata', 'Kriti Sanon', 'ui-124'),
('Hawa Mahal Breezes', 'The Palace of Winds in the Pink City.', 'https://images.unsplash.com/photo-1602643163983-ed0babc39797?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Jaipur', 'Admin', 'admin-001'),
('Amber Fort Majesty', 'Climbing high above Jaipur.', 'https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Jaipur', 'Tiger Shroff', 'ui-125'),
('City Palace Royalty', 'Exploring the heart of the Maharaja.', 'https://images.unsplash.com/photo-1602643163983-ed0babc39797?q=80&w=1000&auto=format&fit=crop', 'History', 'Jaipur', 'Shraddha Kapoor', 'ui-126'),
('Jaipur Blue Pottery', 'Traditional craft of Rajasthan.', 'https://images.unsplash.com/photo-1582234372722-50d7ccc30e5b?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Jaipur', 'Ranbir Kapoor', 'ui-127'),
('Jantar Mantar Stars', 'Enormous astronomical instruments.', 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop', 'History', 'Jaipur', 'Alia Bhatt', 'ui-128'),
('Charminar Heritage', 'The four minarets of Hyderabad.', 'https://images.unsplash.com/photo-1614082242765-7c98ca0f3df3?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Hyderabad', 'Admin', 'admin-001'),
('Golconda Fort Echoes', 'The diamond capital of the world.', 'https://images.unsplash.com/photo-1566552881560-0be862a7c445?q=80&w=1000&auto=format&fit=crop', 'History', 'Hyderabad', 'Ayushmann Khurrana', 'ui-129'),
('Hussain Sagar Lake', 'The Buddha statue in the middle of water.', 'https://images.unsplash.com/photo-1570160897040-d828d1162cc4?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Hyderabad', 'Bhumi Pednekar', 'ui-130'),
('Banjara Hills Sunset', 'Vibrant city life in Hyderabad.', 'https://images.unsplash.com/photo-1624633215997-e85df6495b6c?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Hyderabad', 'Vicky Kaushal', 'ui-131'),
('Hyderabad Biryani Vibe', 'The culinary soul of the city.', 'https://images.unsplash.com/photo-1562613531-72901377721c?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Hyderabad', 'Katrina Kaif', 'ui-132'),
('Shaniwar Wada Spirit', 'The historic fort of the Peshwas.', 'https://images.unsplash.com/photo-1566885881534-399ca93874b6?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Pune', 'Admin', 'admin-001'),
('Aga Khan Palace', 'Where history meets non-violence.', 'https://images.unsplash.com/photo-1596402184320-417d7178b2cd?q=80&w=1000&auto=format&fit=crop', 'History', 'Pune', 'Rajkummar Rao', 'ui-133'),
('Pune Hills Greenery', 'Lush landscapes of the Sahyadris.', 'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Pune', 'Janhvi Kapoor', 'ui-134'),
('Osho Teerth Park', 'Finding Zen in Pune.', 'https://images.unsplash.com/photo-1627440439609-b68140228795?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Pune', 'Kartik Aaryan', 'ui-135'),
('Pune Street Food', 'Misal Pav and Vada Pav galore.', 'https://images.unsplash.com/photo-1562778612-e1e0cda9915c?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Pune', 'Sara Ali Khan', 'ui-136'),
('Sabarmati Ashram', 'The soul of Ahmedabad.', 'https://images.unsplash.com/photo-1605333118944-ef291f09623e?q=80&w=1000&auto=format&fit=crop', 'History', 'Ahmedabad', 'Admin', 'admin-001'),
('Adalaj Stepwell', 'Intricate carvings beneath the surface.', 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Ahmedabad', 'Ranveer Singh', 'ui-137'),
('Ahmedabad Pols', 'Walking through traditional neighborhoods.', 'https://images.unsplash.com/photo-1562613531-72901377721c?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Ahmedabad', 'Deepika Padukone', 'ui-138'),
('Kankaria Lake Fun', 'Evening outing with the family.', 'https://images.unsplash.com/photo-1570160897040-d828d1162cc4?q=80&w=1000&auto=format&fit=crop', 'Lifestyle', 'Ahmedabad', 'Shahid Kapoor', 'ui-139'),
('Gujarat Textiles', 'Rich fabrics of Ahmedabad.', 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=1000&auto=format&fit=crop', 'Shopping', 'Ahmedabad', 'Kareena Kapoor', 'ui-140'),
('Alleppey Backwaters', 'Cruising through the Venice of the East.', 'https://images.unsplash.com/photo-1593693397690-362af96667a9?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Kerala', 'Rahul Deshmukh', 'ui-111'),
('Munnar Tea Gardens', 'Emerald hills of Munnar.', 'https://images.unsplash.com/photo-1516750484197-6b28d10c91ea?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Kerala', 'Ishani Bose', 'ui-112'),
('Wayanad Forests', 'Deep in the Western Ghats.', 'https://images.unsplash.com/photo-1589136140057-a8323946e1cc?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Kerala', 'Zayed Khan', 'ui-113'),
('Varkala Cliff', 'Unique coastal landscape of Kerala.', 'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?q=80&w=1000&auto=format&fit=crop', 'Beach', 'Kerala', 'Tanvi Joshi', 'ui-114'),
('Kochi Chinese Nets', 'Iconic fishing nets at Fort Kochi.', 'https://images.unsplash.com/photo-1585123334904-845d60e97b29?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Kerala', 'Abhishek Mani', 'ui-115'),
('Shimla Ridge View', 'The heart of the Hill Station.', 'https://images.unsplash.com/photo-1566885881534-399ca93874b6?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Shimla', 'Ritika Kapoor', 'ui-116'),
('Mall Road Shimla', 'Evening stroll in the mountains.', 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Shimla', 'Siddharth Malotra', 'ui-117'),
('Shimla Christ Church', 'Gothic architecture in the colonial capital.', 'https://images.unsplash.com/photo-1541310588484-90992770327f?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Shimla', 'Kavita Saini', 'ui-118'),
('Jakhoo Temple Monkeys', 'Climbing to the highest peak.', 'https://images.unsplash.com/photo-1589062145341-2856f68a649d?q=80&w=1000&auto=format&fit=crop', 'Religious', 'Shimla', 'Manish Pandey', 'ui-119'),
('Shimla Toy Train', 'A UNESCO World Heritage ride.', 'https://images.unsplash.com/photo-1541310588484-90992770327f?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Shimla', 'Pooja Hegde', 'ui-120'),
('Manali Snow Peaks', 'Majestic views from Solang Valley.', 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Manali', 'Akash Mishra', 'ui-121'),
('Beas River Flow', 'Crystal clear waters of Manali.', 'https://images.unsplash.com/photo-1505761671935-60b3a7427bad?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Manali', 'Sushmita Sen', 'ui-122'),
('Hadimba Temple', 'Ancient wooden temple in the woods.', 'https://images.unsplash.com/photo-1564507592333-c60657eaa0ae?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Manali', 'Varun Dhavan', 'ui-123'),
('Manali Old Town', 'Quaint vibes and stone houses.', 'https://images.unsplash.com/photo-1588096344314-72929e0dc434?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Manali', 'Kriti Sanon', 'ui-124'),
('Rohtang Pass Snow', 'Gateway to Lahaul and Spiti.', 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Manali', 'Tiger Shroff', 'ui-125'),
('Gulmarg Meadows', 'Lush green fields of Kashmir.', 'https://images.unsplash.com/photo-1566885881534-399ca93874b6?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Gulmarg', 'Shraddha Kapoor', 'ui-126'),
('Gulmarg Gondola', 'Highest cable car in the world.', 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Gulmarg', 'Ranbir Kapoor', 'ui-127'),
('Kashmiri Wazwan', 'A feast for the senses.', 'https://images.unsplash.com/photo-1562778612-e1e0cda9915c?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Gulmarg', 'Alia Bhatt', 'ui-128'),
('Dal Lake Shikara', 'Peace on the waters of Srinagar.', 'https://images.unsplash.com/photo-1593693397690-362af96667a9?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Gulmarg', 'Ayushmann Khurrana', 'ui-129'),
('Gulmarg Golf Course', 'Greenest high-altitude course.', 'https://images.unsplash.com/photo-1548013146-72479768bbaa?q=80&w=1000&auto=format&fit=crop', 'Lifestyle', 'Gulmarg', 'Bhumi Pednekar', 'ui-130'),
('Matterhorn Peak', 'Iconic Swiss Alps landmark.', 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Swiss Alps', 'Vicky Kaushal', 'ui-131'),
('Lake Lucerne Blue', 'Pristine waters in Switzerland.', 'https://images.unsplash.com/photo-1506461883276-594a12b11cf3?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Swiss Alps', 'Katrina Kaif', 'ui-132'),
('Swiss Chalet Life', 'Cozy nights in the mountains.', 'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Swiss Alps', 'Rajkummar Rao', 'ui-133'),
('Interlaken Adventure', 'Paragliding over the valleys.', 'https://images.unsplash.com/photo-1526481280693-3bfa75ac88b1?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Swiss Alps', 'Janhvi Kapoor', 'ui-134'),
('Jungfraujoch Snow', 'The Top of Europe.', 'https://images.unsplash.com/photo-1492571350019-22de08371fd3?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Swiss Alps', 'Kartik Aaryan', 'ui-135'),
('Hokkaido Snow Bloom', 'Cherry blossoms in the snow.', 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Hokkaido', 'Sara Ali Khan', 'ui-136'),
('Otaru Canal Night', 'Romantic lights of Japan.', 'https://images.unsplash.com/photo-1492571350019-22de08371fd3?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Hokkaido', 'Ranveer Singh', 'ui-137'),
('Sapporo Ramen Vibe', 'Warming up with local delights.', 'https://images.unsplash.com/photo-1523730205962-6b99e747ef05?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Hokkaido', 'Deepika Padukone', 'ui-138'),
('Lavender Fields', 'Summer colors of Hokkaido.', 'https://images.unsplash.com/photo-1505761671935-60b3a7427bad?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Hokkaido', 'Shahid Kapoor', 'ui-139'),
('Hakodate Night View', 'One of the best city views in Japan.', 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Hokkaido', 'Kareena Kapoor', 'ui-140'),
('Rome Colosseum', 'Ancient gladiatorial arena.', 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Rome', 'Hrithik Roshan', 'ui-141'),
('Trevi Fountain Coins', 'Make a wish in Roma.', 'https://images.unsplash.com/photo-1525874684015-58379d421a52?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Rome', 'Priyanka Chopra', 'ui-142'),
('Vatican Museums', 'Art through the ages.', 'https://images.unsplash.com/photo-1531572753322-ad063cecc140?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Rome', 'Anushka Sharma', 'ui-143'),
('Roman Forum Ruins', 'The heart of the empire.', 'https://images.unsplash.com/photo-1558486012-817176f84c6d?q=80&w=1000&auto=format&fit=crop', 'History', 'Rome', 'Virat Kohli', 'ui-144'),
('Piazza Navona Life', 'Street performers and cafes.', 'https://images.unsplash.com/photo-1533929736458-ca588d08c8be?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Rome', 'M.S. Dhoni', 'ui-145'),
('Eiffel Tower Glow', 'The Iron Lady at night.', 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Paris', 'Rohit Sharma', 'ui-146'),
('Louvre Pyramid', 'Modern meets Classical in Paris.', 'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Paris', 'Hardik Pandya', 'ui-147'),
('Seine River Cruise', 'Seeing Paris from the water.', 'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?q=80&w=1000&auto=format&fit=crop', 'Lifestyle', 'Paris', 'Jasprit Bumrah', 'ui-148'),
('Montmartre Artists', 'The creative soul of Paris.', 'https://images.unsplash.com/photo-1431274172761-fca41d930114?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Paris', 'K.L. Rahul', 'ui-149'),
('Notre Dame Cathedral', 'Resilient symbol of France.', 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Paris', 'Rishabh Pant', 'ui-150'),
('London Big Ben', 'The iconic clock tower.', 'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'London', 'Arjun Mehta', 'ui-101'),
('Tower Bridge Open', 'Modern life in historic London.', 'https://images.unsplash.com/photo-1533929736458-ca588d08c8be?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'London', 'Priya Sharma', 'ui-102'),
('London Eye View', 'Birds-eye view of the Thames.', 'https://images.unsplash.com/photo-1505761671935-60b3a7427bad?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'London', 'Karan Iyer', 'ui-103'),
('Buckingham Guards', 'Royal tradition and ceremony.', 'https://images.unsplash.com/photo-1549911516-ec08d13262d2?q=80&w=1000&auto=format&fit=crop', 'Culture', 'London', 'Anjali Nair', 'ui-104'),
('Venice Grand Canal', 'The main street made of water.', 'https://images.unsplash.com/photo-1523906834658-6e24ef23a6f8?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Venice', 'Rohan Gupta', 'ui-105'),
('Gondola Romance', 'A must-do in Venice.', 'https://images.unsplash.com/photo-1514890547357-a9ee2887ad8e?q=80&w=1000&auto=format&fit=crop', 'Lifestyle', 'Venice', 'Sanya Malhotra', 'ui-106'),
('St. Marks Square', 'Pigeons and Palazzos.', 'https://images.unsplash.com/photo-1534113414509-0eec2bfb493f?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Venice', 'Vikram Singh', 'ui-107'),
('Burano Colors', 'The most vibrant island of Italy.', 'https://images.unsplash.com/photo-1513267048331-5611cad62e41?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Venice', 'Meera Reddy', 'ui-108'),
('Rialto Bridge Steps', 'Busy markets in Venice.', 'https://images.unsplash.com/photo-1523906834658-6e24ef23a6f8?q=80&w=1000&auto=format&fit=crop', 'History', 'Venice', 'Aditya Verma', 'ui-109'),
('Amsterdam Canals', 'Bicycles and bridges in the Dutch capital.', 'https://images.unsplash.com/photo-1512470876302-972faa2aa9a4?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Amsterdam', 'Sneha Patil', 'ui-110'),
('Dutch Tulips Bloom', 'Vibrant colors in the spring.', 'https://images.unsplash.com/photo-1526392060635-9d6019884377?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Amsterdam', 'Admin', 'admin-001'),
('Anne Frank House', 'A somber reminder of history.', 'https://images.unsplash.com/photo-1512470876302-972faa2aa9a4?q=80&w=1000&auto=format&fit=crop', 'History', 'Amsterdam', 'Arjun Mehta', 'ui-101'),
('Amsterdam Nightlife', 'Lights of the Red Light District.', 'https://images.unsplash.com/photo-1513267048331-5611cad62e41?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Amsterdam', 'Priya Sharma', 'ui-102'),
('Rijksmuseum Grandeur', 'Art of the Dutch Masters.', 'https://images.unsplash.com/photo-1512470876302-972faa2aa9a4?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Amsterdam', 'Karan Iyer', 'ui-103'),
('Sagrada Familia', 'Gaudis unfinished masterpiece.', 'https://images.unsplash.com/photo-1583779791512-eeccdee5c3be?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Barcelona', 'Admin', 'admin-001'),
('Park Guell Colors', 'Mosaic magic in Barcelona.', 'https://images.unsplash.com/photo-1558642084-3323089d7b4b?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Barcelona', 'Anjali Nair', 'ui-104'),
('La Rambla Vibe', 'Street performers and flower stalls.', 'https://images.unsplash.com/photo-1583779791512-eeccdee5c3be?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Barcelona', 'Rohan Gupta', 'ui-105'),
('Barceloneta Beach', 'Sun and surf in the Mediterranean.', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1000&auto=format&fit=crop', 'Beach', 'Barcelona', 'Sanya Malhotra', 'ui-106'),
('Gothic Quarter Alley', 'Stepping back into medieval times.', 'https://images.unsplash.com/photo-1558642084-3323089d7b4b?q=80&w=1000&auto=format&fit=crop', 'History', 'Barcelona', 'Vikram Singh', 'ui-107'),
('Santorini Sunset', 'The most famous view in the world.', 'https://images.unsplash.com/photo-1469041797191-50ace28483c3?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Santorini', 'Admin', 'admin-001'),
('Oia Blue Domes', 'Iconic Greek island architecture.', 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Santorini', 'Meera Reddy', 'ui-108'),
('Santorini Caldera', 'Dramatic cliffs and blue seas.', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Santorini', 'Aditya Verma', 'ui-109'),
('Greek Cuisine Vibe', 'Fresh seafood and feta.', 'https://images.unsplash.com/photo-1506084868730-197be593a8ee?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Santorini', 'Sneha Patil', 'ui-110'),
('Santorini Luxury', 'Private pools and endless views.', 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?q=80&w=1000&auto=format&fit=crop', 'Lifestyle', 'Santorini', 'Rahul Deshmukh', 'ui-111'),
('Charles Bridge Dawn', 'Walking across the Vltava in Prague.', 'https://images.unsplash.com/photo-1519677100203-ad03822ef255?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Prague', 'Admin', 'admin-001'),
('Prague Castle Hill', 'Historic seat of Czech kings.', 'https://images.unsplash.com/photo-1541310588484-90992770327f?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Prague', 'Ishani Bose', 'ui-112'),
('Old Town Square Watch', 'The Astronomical Clock striking.', 'https://images.unsplash.com/photo-1590089415225-401ed6f9db8e?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Prague', 'Zayed Khan', 'ui-113'),
('Prague Rooftops', 'Red tiles as far as the eye can see.', 'https://images.unsplash.com/photo-1541310588484-90992770327f?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Prague', 'Tanvi Joshi', 'ui-114'),
('Czech Beer Culture', 'Enjoying a local brew in Prague.', 'https://images.unsplash.com/photo-1519677100203-ad03822ef255?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Prague', 'Abhishek Mani', 'ui-115'),
('Uluwatu Sunset', 'Clifftop temple and traditional dance.', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Bali', 'Admin', 'admin-001'),
('Tegalalang Terraces', 'The iconic rice fields of Ubud.', 'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Bali', 'Ritika Kapoor', 'ui-116'),
('Bali Beach Bliss', 'Surfing in Seminyak waves.', 'https://images.unsplash.com/photo-1537953391402-da97f70c3131?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Bali', 'Siddharth Malotra', 'ui-117'),
('Sacred Monkey Forest', 'Guarding the temples of Ubud.', 'https://images.unsplash.com/photo-1540206351-d6465b3ac5c1?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Bali', 'Kavita Saini', 'ui-118'),
('Bali Spa Retreat', 'Total relaxation in a jungle villa.', 'https://images.unsplash.com/photo-1544124499-58912cbddaad?q=80&w=1000&auto=format&fit=crop', 'Lifestyle', 'Bali', 'Manish Pandey', 'ui-119'),
('Maldives Overwater', 'Luxury living on the lagoon.', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Maldives', 'Admin', 'admin-001'),
('Coral Reef Snorkel', 'Underwater paradise in the Maldives.', 'https://images.unsplash.com/photo-1544551763-47a0159f9234?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Maldives', 'Pooja Hegde', 'ui-120'),
('Private Island Picnic', 'Eating lunch on a sandbank.', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop', 'Lifestyle', 'Maldives', 'Akash Mishra', 'ui-121'),
('Maldives Dolphin Tour', 'Spotting pods in the Indian Ocean.', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Maldives', 'Sushmita Sen', 'ui-122'),
('Maldives Sunset Sail', 'Endless horizon of gold.', 'https://images.unsplash.com/photo-1506929916170-682054fb101a?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Maldives', 'Varun Dhavan', 'ui-123'),
('Burj Khalifa Heights', 'Looking down from the world s tallest building.', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Dubai', 'Admin', 'admin-001'),
('Dubai Desert Safari', 'Dune bashing at sunset.', 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Dubai', 'Kriti Sanon', 'ui-124'),
('Palm Jumeirah View', 'The man-made island from above.', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Dubai', 'Tiger Shroff', 'ui-125'),
('Dubai Mall Fountains', 'Water and light show extraordinaire.', 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Dubai', 'Shraddha Kapoor', 'ui-126'),
('Old Dubai Creek', 'The traditional side of the metropolis.', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?q=80&w=1000&auto=format&fit=crop', 'Culture', 'Dubai', 'Ranbir Kapoor', 'ui-127'),
('Grand Mosque Glow', 'The sheer beauty of Abu Dhabi.', 'https://images.unsplash.com/photo-1512632571866-da8bd80164c3?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Abu Dhabi', 'Admin', 'admin-001'),
('Louvre Abu Dhabi', 'Rain of light in the dome.', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Abu Dhabi', 'Alia Bhatt', 'ui-128'),
('Ferrari World Thrills', 'Speed in the heart of Abu Dhabi.', 'https://images.unsplash.com/photo-1512632571866-da8bd80164c3?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Abu Dhabi', 'Ayushmann Khurrana', 'ui-129'),
('Yas Island Nights', 'The ultimate entertainment hub.', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop', 'Nightlife', 'Abu Dhabi', 'Bhumi Pednekar', 'ui-130'),
('Abu Dhabi Skyline', 'Modernity in the desert.', 'https://images.unsplash.com/photo-1512632571866-da8bd80164c3?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Abu Dhabi', 'Vicky Kaushal', 'ui-131'),
('Sydney Opera House', 'The architectural icon of Australia.', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', 'Architecture', 'Sydney', 'Admin', 'admin-001'),
('Bondi Beach Surf', 'Catching waves in Sydney.', 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=1000&auto=format&fit=crop', 'Beach', 'Sydney', 'Katrina Kaif', 'ui-132'),
('Sydney Harbour Bridge', 'Climbing the Coathanger.', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', 'Adventure', 'Sydney', 'Rajkummar Rao', 'ui-133'),
('Darling Harbour Night', 'Lights and boats in Sydney.', 'https://images.unsplash.com/photo-1505761671935-60b3a7427bad?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Sydney', 'Janhvi Kapoor', 'ui-134'),
('The Great Ocean Road', 'Spectacular coastal drive in Melbourne.', 'https://images.unsplash.com/photo-1541310588484-90992770327f?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Melbourne', 'Admin', 'admin-001'),
('Melbourne Lane Art', 'Graffiti and alleys of the coffee city.', 'https://images.unsplash.com/photo-1545044846-351ba102b4d5?q=80&w=1000&auto=format&fit=crop', 'Street Photography', 'Melbourne', 'Kartik Aaryan', 'ui-135'),
('Eureka Skydeck View', 'Looking over the Yarra river.', 'https://images.unsplash.com/photo-1545044846-351ba102b4d5?q=80&w=1000&auto=format&fit=crop', 'Cityscape', 'Melbourne', 'Sara Ali Khan', 'ui-136'),
('Melbourne Cricket Ground', 'The spiritual home of sport.', 'https://images.unsplash.com/photo-1514360334412-f076f237bd7c?q=80&w=1000&auto=format&fit=crop', 'Sports', 'Melbourne', 'Ranveer Singh', 'ui-137'),
('St. Kilda Penguins', 'Wildlife in the heart of the city.', 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?q=80&w=1000&auto=format&fit=crop', 'Nature', 'Melbourne', 'Deepika Padukone', 'ui-138');

-- =========================================================================
-- SAMPLE BOOKING DATA (JANUARY 2025)


-- =========================================================================
-- SAMPLE BOOKING DATA (JANUARY 2025)
-- =========================================================================

-- 1. BOOKINGS (5 Records)

-- LEAVE NO ID BEHIND: AUTOMATICALLY GENERATED MISSING DATA --
-- Generating missing USERS
INSERT INTO public.user (u_id, full_name, email, mo_no, state, city, gender, password, image_url) VALUES
('ui-101', 'Missing User ui-101', 'missing_ui-101@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-102', 'Missing User ui-102', 'missing_ui-102@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-103', 'Missing User ui-103', 'missing_ui-103@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-104', 'Missing User ui-104', 'missing_ui-104@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-105', 'Missing User ui-105', 'missing_ui-105@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-106', 'Missing User ui-106', 'missing_ui-106@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-107', 'Missing User ui-107', 'missing_ui-107@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-108', 'Missing User ui-108', 'missing_ui-108@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-109', 'Missing User ui-109', 'missing_ui-109@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-110', 'Missing User ui-110', 'missing_ui-110@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-111', 'Missing User ui-111', 'missing_ui-111@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-112', 'Missing User ui-112', 'missing_ui-112@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-113', 'Missing User ui-113', 'missing_ui-113@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-114', 'Missing User ui-114', 'missing_ui-114@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-115', 'Missing User ui-115', 'missing_ui-115@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-116', 'Missing User ui-116', 'missing_ui-116@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-117', 'Missing User ui-117', 'missing_ui-117@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-118', 'Missing User ui-118', 'missing_ui-118@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-119', 'Missing User ui-119', 'missing_ui-119@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-120', 'Missing User ui-120', 'missing_ui-120@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-121', 'Missing User ui-121', 'missing_ui-121@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-122', 'Missing User ui-122', 'missing_ui-122@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-123', 'Missing User ui-123', 'missing_ui-123@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-124', 'Missing User ui-124', 'missing_ui-124@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-125', 'Missing User ui-125', 'missing_ui-125@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-126', 'Missing User ui-126', 'missing_ui-126@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-127', 'Missing User ui-127', 'missing_ui-127@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-128', 'Missing User ui-128', 'missing_ui-128@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-129', 'Missing User ui-129', 'missing_ui-129@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-130', 'Missing User ui-130', 'missing_ui-130@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-131', 'Missing User ui-131', 'missing_ui-131@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-132', 'Missing User ui-132', 'missing_ui-132@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-133', 'Missing User ui-133', 'missing_ui-133@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-134', 'Missing User ui-134', 'missing_ui-134@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-135', 'Missing User ui-135', 'missing_ui-135@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-136', 'Missing User ui-136', 'missing_ui-136@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-137', 'Missing User ui-137', 'missing_ui-137@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-138', 'Missing User ui-138', 'missing_ui-138@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-139', 'Missing User ui-139', 'missing_ui-139@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-140', 'Missing User ui-140', 'missing_ui-140@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-141', 'Missing User ui-141', 'missing_ui-141@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-142', 'Missing User ui-142', 'missing_ui-142@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-143', 'Missing User ui-143', 'missing_ui-143@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-144', 'Missing User ui-144', 'missing_ui-144@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-145', 'Missing User ui-145', 'missing_ui-145@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-146', 'Missing User ui-146', 'missing_ui-146@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-147', 'Missing User ui-147', 'missing_ui-147@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-148', 'Missing User ui-148', 'missing_ui-148@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-149', 'Missing User ui-149', 'missing_ui-149@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-150', 'Missing User ui-150', 'missing_ui-150@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-101', 'Missing User ui-101', 'missing_ui-101@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-102', 'Missing User ui-102', 'missing_ui-102@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-103', 'Missing User ui-103', 'missing_ui-103@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-104', 'Missing User ui-104', 'missing_ui-104@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-105', 'Missing User ui-105', 'missing_ui-105@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-106', 'Missing User ui-106', 'missing_ui-106@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-107', 'Missing User ui-107', 'missing_ui-107@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-108', 'Missing User ui-108', 'missing_ui-108@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-109', 'Missing User ui-109', 'missing_ui-109@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-110', 'Missing User ui-110', 'missing_ui-110@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-111', 'Missing User ui-111', 'missing_ui-111@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-112', 'Missing User ui-112', 'missing_ui-112@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-113', 'Missing User ui-113', 'missing_ui-113@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-114', 'Missing User ui-114', 'missing_ui-114@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-115', 'Missing User ui-115', 'missing_ui-115@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-116', 'Missing User ui-116', 'missing_ui-116@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-117', 'Missing User ui-117', 'missing_ui-117@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-118', 'Missing User ui-118', 'missing_ui-118@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-119', 'Missing User ui-119', 'missing_ui-119@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-120', 'Missing User ui-120', 'missing_ui-120@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-121', 'Missing User ui-121', 'missing_ui-121@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-122', 'Missing User ui-122', 'missing_ui-122@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-123', 'Missing User ui-123', 'missing_ui-123@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-124', 'Missing User ui-124', 'missing_ui-124@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-125', 'Missing User ui-125', 'missing_ui-125@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-126', 'Missing User ui-126', 'missing_ui-126@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-127', 'Missing User ui-127', 'missing_ui-127@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-128', 'Missing User ui-128', 'missing_ui-128@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-129', 'Missing User ui-129', 'missing_ui-129@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-130', 'Missing User ui-130', 'missing_ui-130@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-131', 'Missing User ui-131', 'missing_ui-131@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-132', 'Missing User ui-132', 'missing_ui-132@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-133', 'Missing User ui-133', 'missing_ui-133@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-134', 'Missing User ui-134', 'missing_ui-134@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150'),
('ui-135', 'Missing User ui-135', 'missing_ui-135@example.com', '9999999999', 'Unknown', 'Unknown', 'Others', 'password123', 'https://via.placeholder.com/150') ON CONFLICT (u_id) DO NOTHING;


























INSERT INTO public.booking (b_id, u_id, p_id, h_id, s_date, e_date, amount, tax, total_amount, final_amount, booking_status, payment_status, number_of_adults, number_of_children, num_of_person, number_of_rooms, room_type, meal_plan, transport_type, description, day_wise_plan, created_at) VALUES
(1, 'ui-101', 97, 97, '2025-01-05', '2025-01-10', 198996.00, 9949.80, 208945.80, 208945.80, 'Confirmed', 'Paid', 3, 1, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Flight', 'Package: Manali Snow Adventure
Total Pax: 4 (3A, 1C)

💰 Price Summary:
- Base Price: ₹131,996
- Hotel (The Himalayan): ₹37,000
- Activities: ₹12,000
- Transport: ₹18,000
- GST (5%): ₹9,950
-------------------
₹ Grand Total: ₹208,946', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-01 10:00:00+00'),
(2, 'ui-102', 1, 1, '2025-01-12', '2025-01-16', 37398.00, 1869.90, 39267.90, 39267.90, 'Confirmed', 'Paid', 1, 1, 2, 1, 'Deluxe Room', 'Breakfast Included', 'Bus', 'Package: Goa Sun & Sand Holiday
Total Pax: 2 (1A, 1C)

💰 Price Summary:
- Base Price: ₹17,998
- Hotel (Baga Beach Resort): ₹13,500
- Activities: ₹3,500
- Transport: ₹2,400
- GST (5%): ₹1,870
-------------------
₹ Grand Total: ₹39,268', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-02 11:30:00+00'),
(3, 'ui-103', 10, 10, '2025-01-18', '2025-01-23', 402495.00, 20124.75, 422619.75, 422619.75, 'Confirmed', 'Paid', 2, 3, 5, 2, 'Royal Club Room', 'All Inclusive', 'Flight', 'Package: Imperial Delhi Luxury Stay
Total Pax: 5 (2A, 3C)

💰 Price Summary:
- Base Price: ₹229,995
- Hotel (The Leela Palace Delhi): ₹100,000
- Activities: ₹12,500
- Transport: ₹60,000
- GST (5%): ₹20,125
-------------------
₹ Grand Total: ₹422,620', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-05 09:15:00+00'),
(4, 'ui-104', 17, 17, '2025-01-20', '2025-01-22', 9799.00, 489.95, 10288.95, 10288.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹500
- Transport: ₹800
- GST (5%): ₹490
-------------------
₹ Grand Total: ₹10,289', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-03 14:00:00+00'),
(5, 'ui-105', 57, 57, '2025-01-25', '2025-01-30', 65497.00, 3274.85, 68771.85, 68771.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Fariyas Hotel Colaba): ₹25,500
- Activities: ₹5,500
- Transport: ₹10,500
- GST (5%): ₹3,275
-------------------
₹ Grand Total: ₹68,772', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-10 16:45:00+00');

-- 2. TRAVELERS (For the above bookings)
INSERT INTO public.travelers (b_id, full_name, gender, age, id_proof_type, id_proof_num, contact_phone, contact_email, created_at) VALUES
(1, 'Arjun Mehta', 'Male', 33, 'Aadhar Card', '123456789012', '9876543210', 'arjun.mehta@example.com', '2025-01-01 10:00:00+00'),
(1, 'Sanjana Mehta', 'Female', 30, 'Aadhar Card', '987654321098', '9876543211', 'sanjana.m@example.com', '2025-01-01 10:00:00+00'),
(1, 'Rahul Mehta', 'Male', 8, 'Birth Certificate', 'BC-12345', '9876543210', 'arjun.mehta@example.com', '2025-01-01 10:00:00+00'),
(1, 'Vivek Mehta', 'Male', 35, 'Aadhar Card', '112233445566', '9876543212', 'vivek.m@example.com', '2025-01-01 10:00:00+00'),
(2, 'Priya Sharma', 'Female', 31, 'Passport', 'P2345678', '9812345678', 'priya.sharma@example.com', '2025-01-02 11:30:00+00'),
(2, 'Ishita Sharma', 'Female', 6, 'Aadhar Card', '987612345678', '9812345678', 'priya.sharma@example.com', '2025-01-02 11:30:00+00'),
(3, 'Karan Iyer', 'Male', 35, 'Aadhar Card', '345678901234', '9823456789', 'karan.iyer@example.com', '2025-01-05 09:15:00+00'),
(3, 'Lata Iyer', 'Female', 32, 'Aadhar Card', '432109876543', '9823456780', 'lata.iyer@example.com', '2025-01-05 09:15:00+00'),
(3, 'Arav Iyer', 'Male', 10, 'Aadhar Card', '123498765432', '9823456789', 'karan.iyer@example.com', '2025-01-05 09:15:00+00'),
(3, 'Diya Iyer', 'Female', 7, 'Aadhar Card', '564738291012', '9823456789', 'karan.iyer@example.com', '2025-01-05 09:15:00+00'),
(3, 'Riya Iyer', 'Female', 4, 'Birth Certificate', 'BC-98765', '9823456789', 'karan.iyer@example.com', '2025-01-05 09:15:00+00'),
(4, 'Anjali Nair', 'Female', 28, 'Passport', 'P4567890', '9834567890', 'anjali.nair@example.com', '2025-01-03 14:00:00+00'),
(5, 'Rohan Gupta', 'Male', 38, 'Aadhar Card', '567890123456', '9845678901', 'rohan.gupta@example.com', '2025-01-10 16:45:00+00'),
(5, 'Meera Gupta', 'Female', 35, 'Aadhar Card', '654321098765', '9845678902', 'meera.g@example.com', '2025-01-10 16:45:00+00'),
(5, 'Suresh Gupta', 'Male', 40, 'Aadhar Card', '778899001122', '9845678903', 'suresh.g@example.com', '2025-01-10 16:45:00+00');

-- 3. TRANSPORT
INSERT INTO public.transport (b_id, transport_type, transport_name, transport_number, travel_class, seat_numbers, price, departure_city, destination_city, departure_date, created_at) VALUES
(1, 'Flight', 'IndiGo', '6E-123', 'Economy', '12A, 12B, 12C, 12D', 18000.00, 'Mumbai', 'Manali', '2025-01-05', '2025-01-01 10:00:00+00'),
(2, 'Bus', 'Neeta Travels', 'MH-01-AV-1234', 'Volvo AC', 'Seat 5, 6', 2400.00, 'Pune', 'Goa', '2025-01-12', '2025-01-02 11:30:00+00'),
(3, 'Flight', 'Air India', 'AI-456', 'Business', '1A, 1B, 2A, 2B, 3A', 60000.00, 'Bengaluru', 'Delhi', '2025-01-18', '2025-01-05 09:15:00+00'),
(4, 'Train', 'Shatabdi Express', '12002', 'CC', 'B4-45', 800.00, 'Delhi', 'Agra', '2025-01-20', '2025-01-03 14:00:00+00'),
(5, 'Flight', 'Vistara', 'UK-789', 'Economy', '15F, 16F, 17F', 10500.00, 'Delhi', 'Mumbai', '2025-01-25', '2025-01-10 16:45:00+00');

-- 4. PAYMENTS / TRANSACTIONS
INSERT INTO public.payments_transactions (u_id, b_id, booking_type, payment_method, amount, tax, status, transaction_id, payer_name, payer_email, created_at) VALUES
('ui-101', 1, 'package', 'UPI', 198996.00, 9949.80, 'Success', 'TXN1735725600', 'Arjun Mehta', 'arjun.mehta@example.com', '2025-01-01 10:00:00+00'),
('ui-102', 2, 'package', 'Credit Card', 37398.00, 1869.90, 'Success', 'TXN1735812000', 'Priya Sharma', 'priya.sharma@example.com', '2025-01-02 11:30:00+00'),
('ui-103', 3, 'package', 'Net Banking', 402495.00, 20124.75, 'Success', 'TXN1736071200', 'Karan Iyer', 'karan.iyer@example.com', '2025-01-05 09:15:00+00'),
('ui-104', 4, 'package', 'UPI', 9799.00, 489.95, 'Success', 'TXN1735916400', 'Anjali Nair', 'anjali.nair@example.com', '2025-01-03 14:00:00+00'),
('ui-105', 5, 'package', 'UPI', 65497.00, 3274.85, 'Success', 'TXN1736521200', 'Rohan Gupta', 'rohan.gupta@example.com', '2025-01-10 16:45:00+00');

-- =========================================================================
-- SAMPLE BOOKING DATA (FEBRUARY - MARCH 2025)
-- =========================================================================

-- 1. BOOKINGS (FEBRUARY: 6-12, MARCH: 13-20)
INSERT INTO public.booking (b_id, u_id, p_id, h_id, s_date, e_date, amount, tax, total_amount, final_amount, booking_status, payment_status, number_of_adults, number_of_children, num_of_person, number_of_rooms, room_type, meal_plan, transport_type, description, day_wise_plan, created_at) VALUES
(6, 'ui-106', 2, 2, '2025-02-10', '2025-02-15', 78998.00, 3949.90, 82947.90, 82947.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹34,999
- Hotel (The Leela Goa): ₹25,000
- Activities: ₹5,000
- Transport: ₹14,000
- GST (5%): ₹3,950
-------------------
₹ Grand Total: ₹82,948', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-10 10:00:00+00'),
(7, 'ui-107', 59, 59, '2025-02-14', '2025-02-19', 42998.00, 2149.90, 45147.90, 45147.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Executive Club Room', 'Breakfast & Dinner', 'Train', 'Package: Mumbai Heritage & Culture
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,499
- Hotel (Fariyas Hotel Colaba): ₹17,000
- Activities: ₹6,000
- Transport: ₹1,500
- GST (5%): ₹2,150
-------------------
₹ Grand Total: ₹45,148', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-01 11:30:00+00'),
(8, 'ui-108', 66, 66, '2025-02-20', '2025-02-24', 68999.00, 3449.95, 72448.95, 72448.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Mountain View Suite', 'Full Board', 'Flight', 'Package: Mussoorie Queen of Hills
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹24,999
- Hotel (JW Marriott Walnut Grove): ₹36,000
- Activities: ₹4,000
- Transport: ₹4,000
- GST (5%): ₹3,450
-------------------
₹ Grand Total: ₹72,449', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-05 14:00:00+00'),
(9, 'ui-109', 11, 11, '2025-02-05', '2025-02-09', 105998.00, 5299.90, 111297.90, 111297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Flight', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹29,999
- Hotel (ITC Maurya): ₹54,000
- Activities: ₹12,000
- Transport: ₹10,000
- GST (5%): ₹5,300
-------------------
₹ Grand Total: ₹111,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-10 11:00:00+00'),
(10, 'ui-110', 41, 41, '2025-02-12', '2025-02-15', 38497.00, 1924.85, 40421.85, 40421.85, 'Confirmed', 'Paid', 2, 1, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Bus', 'Package: Lion Safari Adventure
Total Pax: 3 (2A, 1C)

💰 Price Summary:
- Base Price: ₹8,499
- Hotel (Gir Jungle Lodge): ₹13,500
- Activities: ₹12,000
- Transport: ₹4,500
- GST (5%): ₹1,925
-------------------
₹ Grand Total: ₹40,422', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-01 08:30:00+00'),
(11, 'ui-111', 17, 17, '2025-02-18', '2025-02-20', 10299.00, 514.95, 10813.95, 10813.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹800
- GST (5%): ₹515
-------------------
₹ Grand Total: ₹10,814', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-03 16:00:00+00'),
(12, 'ui-112', 33, 33, '2025-02-25', '2025-02-28', 115998.00, 5799.90, 121797.90, 121797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹29,999
- Hotel (The Oberoi Udaivilas): ₹70,000
- Activities: ₹6,000
- Transport: ₹10,000
- GST (5%): ₹5,800
-------------------
₹ Grand Total: ₹121,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-10 12:00:00+00'),
(13, 'ui-113', 25, 25, '2025-03-05', '2025-03-08', 30998.00, 1549.90, 32547.90, 32547.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Train', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹8,999
- Hotel (Jai Mahal Palace): ₹16,000
- Activities: ₹5,000
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-15 10:00:00+00'),
(14, 'ui-114', 35, 35, '2025-03-10', '2025-03-15', 265996.00, 13299.80, 279295.80, 279295.80, 'Confirmed', 'Paid', 2, 2, 4, 1, 'Royal Palace Suite', 'All Inclusive', 'Flight', 'Package: Udaipur Royal Luxury Retreat
Total Pax: 4 (2A, 2C)

💰 Price Summary:
- Base Price: ₹49,999
- Hotel (Taj Lake Palace): ₹192,000
- Activities: ₹12,000
- Transport: ₹12,000
- GST (5%): ₹13,300
-------------------
₹ Grand Total: ₹279,296', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-01 11:30:00+00'),
(15, 'ui-115', 49, 49, '2025-03-12', '2025-03-15', 54998.00, 2749.90, 57747.90, 57747.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premium AC Tent', 'Full Board', 'Flight', 'Package: White Rann Salt Desert Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹8,999
- Hotel (Rann Utsav Tent City): ₹24,000
- Activities: ₹4,000
- Transport: ₹18,000
- GST (5%): ₹2,750
-------------------
₹ Grand Total: ₹57,748', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-05 09:15:00+00'),
(16, 'ui-116', 73, 73, '2025-03-18', '2025-03-21', 48999.00, 2449.95, 51448.95, 51448.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Luxury AC Houseboat', 'Kerala Traditional Full Board', 'Flight', 'Package: Alleppey Houseboat Serenity
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹12,999
- Hotel (Spice Coast Houseboats): ₹24,000
- Activities: ₹3,500
- Transport: ₹8,500
- GST (5%): ₹2,450
-------------------
₹ Grand Total: ₹51,449', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-01 14:00:00+00'),
(17, 'ui-117', 81, 81, '2025-03-22', '2025-03-25', 104998.00, 5249.90, 110247.90, 110247.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Flight', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹8,999
- Hotel (Taj Falaknuma Palace): ₹90,000
- Activities: ₹2,000
- Transport: ₹4,000
- GST (5%): ₹5,250
-------------------
₹ Grand Total: ₹110,248', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-08 16:45:00+00'),
(18, 'ui-118', 1, 1, '2025-03-02', '2025-03-06', 25998.00, 1299.90, 27297.90, 27297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Deluxe Room', 'Breakfast Included', 'Bus', 'Package: Goa Sun & Sand Holiday
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹17,998
- Hotel (Baga Beach Resort): ₹4,500
- Activities: ₹1,500
- Transport: ₹2,000
- GST (5%): ₹1,300
-------------------
₹ Grand Total: ₹27,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-15 10:00:00+00'),
(19, 'ui-119', 97, 97, '2025-03-05', '2025-03-10', 161996.00, 8099.80, 170095.80, 170095.80, 'Confirmed', 'Paid', 3, 1, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Flight', 'Package: Manali Snow Adventure
Total Pax: 4 (3A, 1C)

💰 Price Summary:
- Base Price: ₹131,996
- Hotel (The Himalayan): ₹12,000
- Activities: ₹0
- Transport: ₹18,000
- GST (5%): ₹8,100
-------------------
₹ Grand Total: ₹170,096', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-02-28 11:30:00+00'),
(20, 'ui-120', 57, 57, '2025-03-25', '2025-03-30', 44497.00, 2224.85, 46721.85, 46721.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹10,000
- Activities: ₹0
- Transport: ₹10,500
- GST (5%): ₹2,225
-------------------
₹ Grand Total: ₹46,722', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-20 14:00:00+00');

-- 2. TRAVELERS (FEBRUARY - MARCH)
INSERT INTO public.travelers (b_id, full_name, gender, age, id_proof_type, id_proof_num, contact_phone, contact_email, created_at) VALUES
(6, 'Vikram Singh', 'Male', 29, 'Passport', 'P9876543', '9876543213', 'vikram.s@example.com', '2025-02-01 10:00:00+00'),
(6, 'Neha Singh', 'Female', 27, 'Aadhar Card', '111122223333', '9876543214', 'neha.s@example.com', '2025-02-01 10:00:00+00'),
(7, 'Sameer Khan', 'Male', 35, 'Aadhar Card', '444455556666', '9876543215', 'sameer.k@example.com', '2025-02-05 11:30:00+00'),
(7, 'Zoya Khan', 'Female', 32, 'Aadhar Card', '777788889999', '9876543216', 'zoya.k@example.com', '2025-02-05 11:30:00+00'),
(8, 'Aditi Rao', 'Female', 28, 'Passport', 'P5432109', '9876543217', 'aditi.r@example.com', '2025-02-10 14:00:00+00'),
(9, 'Kunal Kapoor', 'Male', 31, 'Aadhar Card', '121234345656', '9876543218', 'kunal.k@example.com', '2025-02-01 11:00:00+00'),
(9, 'Ritu Kapoor', 'Female', 29, 'Passport', 'P0987654', '9876543219', 'ritu.k@example.com', '2025-02-01 11:00:00+00'),
(10, 'Ishaan Verma', 'Male', 40, 'Aadhar Card', '998877665544', '9876543220', 'ishaan.v@example.com', '2025-02-03 08:30:00+00'),
(10, 'Sarla Verma', 'Female', 38, 'Aadhar Card', '334455667788', '9876543221', 'sarla.v@example.com', '2025-02-03 08:30:00+00'),
(10, 'Chintu Verma', 'Male', 12, 'Birth Certificate', 'BC-54321', '9876543220', 'ishaan.v@example.com', '2025-02-03 08:30:00+00'),
(11, 'Tanvi Shah', 'Female', 25, 'Passport', 'P1233211', '9876543222', 'tanvi.s@example.com', '2025-02-10 16:00:00+00'),
(12, 'Manav Joshi', 'Male', 33, 'Aadhar Card', '565678789090', '9876543223', 'manav.j@example.com', '2025-02-15 12:00:00+00'),
(12, 'Kavita Joshi', 'Female', 31, 'Aadhar Card', '909012123434', '9876543224', 'kavita.j@example.com', '2025-02-15 12:00:00+00'),
(13, 'Rajesh Khanna', 'Male', 45, 'Aadhar Card', '112233445566', '9876543225', 'rajesh.k@example.com', '2025-03-01 10:00:00+00'),
(13, 'Sunita Khanna', 'Female', 42, 'Aadhar Card', '665544332211', '9876543226', 'sunita.k@example.com', '2025-03-01 10:00:00+00'),
(14, 'Nitin Gadkari', 'Male', 50, 'Aadhar Card', '123412341234', '9876543227', 'nitin.g@example.com', '2025-03-05 11:30:00+00'),
(14, 'Kanchan Gadkari', 'Female', 48, 'Aadhar Card', '432143214321', '9876543228', 'kanchan.g@example.com', '2025-03-05 11:30:00+00'),
(14, 'Om Gadkari', 'Male', 15, 'Aadhar Card', '111111111111', '9876543227', 'nitin.g@example.com', '2025-03-05 11:30:00+00'),
(14, 'Sai Gadkari', 'Female', 10, 'Aadhar Card', '222222222222', '9876543227', 'nitin.g@example.com', '2025-03-05 11:30:00+00'),
(15, 'Abhishek Bachchan', 'Male', 44, 'Passport', 'P7788990', '9876543229', 'abhishek.b@example.com', '2025-03-01 09:15:00+00'),
(15, 'Aishwarya Rai', 'Female', 42, 'Passport', 'P0099887', '9876543230', 'aishwarya.r@example.com', '2025-03-01 09:15:00+00'),
(16, 'Deepika Padukone', 'Female', 34, 'Passport', 'P5566778', '9876543231', 'deepika.p@example.com', '2025-03-08 14:00:00+00'),
(17, 'Ranbir Kapoor', 'Male', 36, 'Passport', 'P1122334', '9876543232', 'ranbir.k@example.com', '2025-03-15 16:45:00+00'),
(17, 'Alia Bhatt', 'Female', 28, 'Passport', 'P4433221', '9876543233', 'alia.b@example.com', '2025-03-15 16:45:00+00'),
(18, 'Varun Dhawan', 'Male', 31, 'Aadhar Card', '998800776655', '9876543234', 'varun.d@example.com', '2025-02-28 10:00:00+00'),
(18, 'Natasha Dalal', 'Female', 29, 'Aadhar Card', '556644332211', '9876543235', 'natasha.d@example.com', '2025-02-28 10:00:00+00'),
(19, 'Siddharth Malhotra', 'Male', 33, 'Passport', 'P8877665', '9876543236', 'sid.m@example.com', '2025-03-01 11:30:00+00'),
(19, 'Kiara Advani', 'Female', 29, 'Passport', 'P5544332', '9876543237', 'kiara.a@example.com', '2025-03-01 11:30:00+00'),
(19, 'Ishaan Advani', 'Male', 10, 'Aadhar Card', '123456781234', '9876543236', 'sid.m@example.com', '2025-03-01 11:30:00+00'),
(19, 'Maya Advani', 'Female', 7, 'Aadhar Card', '432187654321', '9876543236', 'sid.m@example.com', '2025-03-01 11:30:00+00'),
(20, 'Kartik Aaryan', 'Male', 30, 'Aadhar Card', '009988112233', '9876543238', 'kartik.a@example.com', '2025-03-10 14:00:00+00'),
(20, 'Sara Ali Khan', 'Female', 26, 'Passport', 'P1100229', '9876543239', 'sara.k@example.com', '2025-03-10 14:00:00+00'),
(20, 'Janhvi Kapoor', 'Female', 24, 'Passport', 'P9900118', '9876543240', 'janhvi.k@example.com', '2025-03-10 14:00:00+00');

-- 3. TRANSPORT (FEBRUARY - MARCH)
INSERT INTO public.transport (b_id, transport_type, transport_name, transport_number, travel_class, seat_numbers, price, departure_city, destination_city, departure_date, created_at) VALUES
(6, 'Flight', 'Air India', 'AI-101', 'Economy', '15A, 15B', 14000.00, 'Delhi', 'Goa', '2025-02-10', '2025-02-01 10:00:00+00'),
(7, 'Train', 'Tejas Express', '22119', 'CC', 'C1-12, C1-13', 1500.00, 'Ahmedabad', 'Mumbai', '2025-02-14', '2025-02-05 11:30:00+00'),
(8, 'Flight', 'IndiGo', '6E-456', 'Economy', '22F', 4000.00, 'Mumbai', 'Dehradun', '2025-02-20', '2025-02-10 14:00:00+00'),
(9, 'Flight', 'Vistara', 'UK-123', 'Premium Economy', '8A, 8B', 10000.00, 'Mumbai', 'Delhi', '2025-02-05', '2025-02-01 11:00:00+00'),
(10, 'Bus', 'Gujarat Travels', 'GJ-01-GT-9999', 'Sleeper AC', 'L1, L2, L3', 4500.00, 'Ahmedabad', 'Sasan Gir', '2025-02-12', '2025-02-03 08:30:00+00'),
(11, 'Train', 'Gatimaan Express', '12050', 'EC', 'E1-22', 800.00, 'Delhi', 'Agra', '2025-02-18', '2025-02-10 16:00:00+00'),
(12, 'Flight', 'AirAsia', 'I5-789', 'Economy', '18D, 18E', 10000.00, 'Bengaluru', 'Udaipur', '2025-02-25', '2025-02-15 12:00:00+00'),
(13, 'Train', 'Pink City Express', '12015', 'CC', 'C5-1, C5-2', 1000.00, 'Delhi', 'Jaipur', '2025-03-05', '2025-03-01 10:00:00+00'),
(14, 'Flight', 'IndiGo', '6E-789', 'Economy', '10A, 10B, 10C, 11A', 12000.00, 'Mumbai', 'Udaipur', '2025-03-10', '2025-03-05 11:30:00+00'),
(15, 'Flight', 'SpiceJet', 'SG-123', 'Economy', '12A, 12B', 18000.00, 'Mumbai', 'Bhuj', '2025-03-12', '2025-03-01 09:15:00+00'),
(16, 'Flight', 'AirAsia', 'I5-101', 'Economy', '15F', 8500.00, 'Bengaluru', 'Kochi', '2025-03-18', '2025-03-08 14:00:00+00'),
(17, 'Flight', 'IndiGo', '6E-444', 'Economy', '18A, 18B', 4000.00, 'Bengaluru', 'Hyderabad', '2025-03-22', '2025-03-15 16:45:00+00'),
(18, 'Bus', 'MSRTC AC Shivneri', 'MH-12-SN-1234', 'Luxury AC', '1A, 1B', 2000.00, 'Pune', 'Goa', '2025-03-02', '2025-02-28 10:00:00+00'),
(19, 'Flight', 'IndiGo', '6E-999', 'Economy', '22A, 22B, 22C, 22D', 18000.00, 'Mumbai', 'Manali', '2025-03-05', '2025-03-01 11:30:00+00'),
(20, 'Flight', 'Vistara', 'UK-555', 'Economy', '15A, 15B, 15C', 10500.00, 'Ahmedabad', 'Mumbai', '2025-03-25', '2025-03-15 14:00:00+00');

-- 4. PAYMENTS (FEBRUARY - MARCH)
INSERT INTO public.payments_transactions (u_id, b_id, booking_type, payment_method, amount, tax, status, transaction_id, payer_name, payer_email, created_at) VALUES
('ui-106', 6, 'package', 'UPI', 78998.00, 3949.90, 'Success', 'TXN-FEB-001', 'Vikram Singh', 'vikram.s@example.com', '2025-02-01 10:00:00+00'),
('ui-107', 7, 'package', 'Credit Card', 42998.00, 2149.90, 'Success', 'TXN-FEB-002', 'Sameer Khan', 'sameer.k@example.com', '2025-02-05 11:30:00+00'),
('ui-108', 8, 'package', 'UPI', 68999.00, 3449.95, 'Success', 'TXN-FEB-003', 'Aditi Rao', 'aditi.r@example.com', '2025-02-10 14:00:00+00'),
('ui-109', 9, 'package', 'Net Banking', 105998.00, 5299.90, 'Success', 'TXN-FEB-004', 'Kunal Kapoor', 'kunal.k@example.com', '2025-02-01 11:00:00+00'),
('ui-110', 10, 'package', 'UPI', 38497.00, 1924.85, 'Success', 'TXN-FEB-005', 'Ishaan Verma', 'ishaan.v@example.com', '2025-02-03 08:30:00+00'),
('ui-111', 11, 'package', 'Credit Card', 10299.00, 514.95, 'Success', 'TXN-FEB-006', 'Tanvi Shah', 'tanvi.s@example.com', '2025-02-10 16:00:00+00'),
('ui-112', 12, 'package', 'UPI', 115998.00, 5799.90, 'Success', 'TXN-FEB-007', 'Manav Joshi', 'manav.j@example.com', '2025-02-15 12:00:00+00'),
('ui-113', 13, 'package', 'UPI', 30998.00, 1549.90, 'Success', 'TXN-MAR-001', 'Rajesh Khanna', 'rajesh.k@example.com', '2025-03-01 10:00:00+00'),
('ui-114', 14, 'package', 'Credit Card', 265996.00, 13299.80, 'Success', 'TXN-MAR-002', 'Nitin Gadkari', 'nitin.g@example.com', '2025-03-05 11:30:00+00'),
('ui-115', 15, 'package', 'UPI', 54998.00, 2749.90, 'Success', 'TXN-MAR-003', 'Abhishek Bachchan', 'abhishek.b@example.com', '2025-03-01 09:15:00+00'),
('ui-116', 16, 'package', 'Net Banking', 48999.00, 2449.95, 'Success', 'TXN-MAR-004', 'Deepika Padukone', 'deepika.p@example.com', '2025-03-08 14:00:00+00'),
('ui-117', 17, 'package', 'UPI', 104998.00, 5249.90, 'Success', 'TXN-MAR-005', 'Ranbir Kapoor', 'ranbir.k@example.com', '2025-03-15 16:45:00+00'),
('ui-118', 18, 'package', 'Credit Card', 25998.00, 1299.90, 'Success', 'TXN-MAR-006', 'Varun Dhawan', 'varun.d@example.com', '2025-02-28 10:00:00+00'),
('ui-119', 19, 'package', 'UPI', 161996.00, 8099.80, 'Success', 'TXN-MAR-007', 'Siddharth Malhotra', 'sid.m@example.com', '2025-03-01 11:30:00+00'),
('ui-120', 20, 'package', 'UPI', 44497.00, 2224.85, 'Success', 'TXN-MAR-008', 'Kartik Aaryan', 'kartik.a@example.com', '2025-03-15 14:00:00+00');

-- APRIL - JUNE 2025 (22 Bookings: 21-42)
INSERT INTO public.booking (b_id, u_id, p_id, h_id, s_date, e_date, amount, tax, total_amount, final_amount, booking_status, payment_status, number_of_adults, number_of_children, num_of_person, number_of_rooms, room_type, meal_plan, transport_type, description, day_wise_plan, created_at) VALUES
(21, 'ui-121', 57, 57, '2025-04-05', '2025-04-08', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹5,500
- Activities: ₹3,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-01 10:00:00+00'),
(22, 'ui-122', 81, 81, '2025-04-12', '2025-04-15', 30999.00, 1549.95, 32548.95, 32548.95, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Train', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,999
- Hotel (Taj Falaknuma Palace): ₹12,000
- Activities: ₹4,000
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,549', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-15 11:30:00+00'),
(23, 'ui-123', 9, 9, '2025-04-20', '2025-04-23', 18999.00, 949.95, 19948.95, 19948.95, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Heritage Suite', 'Continental Breakfast', 'Bus', 'Package: Delhi Heritage Discovery
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹11,999
- Hotel (The Imperial Hotel): ₹4,000
- Activities: ₹2,000
- Transport: ₹1,000
- GST (5%): ₹950
-------------------
₹ Grand Total: ₹19,949', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-04-01 14:00:00+00'),
(24, 'ui-124', 41, 41, '2025-04-01', '2025-04-04', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Flight', 'Package: Lion Safari Adventure
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Gir Jungle Lodge): ₹5,500
- Activities: ₹3,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-04-05 09:00:00+00'),
(25, 'ui-125', 17, 17, '2025-04-15', '2025-04-17', 9799.00, 489.95, 10288.95, 10288.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹800
- Transport: ₹500
- GST (5%): ₹490
-------------------
₹ Grand Total: ₹10,289', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-04-10 11:30:00+00'),
(26, 'ui-126', 25, 25, '2025-04-22', '2025-04-25', 24999.00, 1249.95, 26248.95, 26248.95, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Bus', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹12,999
- Hotel (Jai Mahal Palace): ₹9,000
- Activities: ₹2,000
- Transport: ₹1,000
- GST (5%): ₹1,250
-------------------
₹ Grand Total: ₹26,249', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-03-25 14:00:00+00'),
(27, 'ui-127', 33, 33, '2025-04-28', '2025-05-02', 115998.00, 5799.90, 121797.90, 121797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (The Oberoi Udaivilas): ₹40,000
- Activities: ₹12,000
- Transport: ₹8,000
- GST (5%): ₹5,800
-------------------
₹ Grand Total: ₹121,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-04-10 16:45:00+00'),
(28, 'ui-128', 73, 73, '2025-05-05', '2025-05-08', 52998.00, 2649.90, 55647.90, 55647.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury AC Houseboat', 'Kerala Traditional Full Board', 'Flight', 'Package: Alleppey Houseboat Serenity
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹23,998
- Hotel (Spice Coast Houseboats): ₹18,000
- Activities: ₹5,000
- Transport: ₹6,000
- GST (5%): ₹2,650
-------------------
₹ Grand Total: ₹55,648', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-04-15 09:00:00+00'),
(29, 'ui-129', 97, 97, '2025-05-12', '2025-05-17', 204996.00, 10249.80, 215245.80, 215245.80, 'Confirmed', 'Paid', 2, 2, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Flight', 'Package: Manali Snow Adventure
Total Pax: 4 (2A, 2C)

💰 Price Summary:
- Base Price: ₹125,996
- Hotel (The Himalayan): ₹40,000
- Activities: ₹21,000
- Transport: ₹18,000
- GST (5%): ₹10,250
-------------------
₹ Grand Total: ₹215,246', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-04-20 10:30:00+00'),
(30, 'ui-130', 66, 66, '2025-05-20', '2025-05-24', 68999.00, 3449.95, 72448.95, 72448.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Mountain View Suite', 'Full Board', 'Flight', 'Package: Mussoorie Queen of Hills
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹24,999
- Hotel (JW Marriott Walnut Grove): ₹36,000
- Activities: ₹4,000
- Transport: ₹4,000
- GST (5%): ₹3,450
-------------------
₹ Grand Total: ₹72,449', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-01 14:00:00+00'),
(31, 'ui-131', 2, 2, '2025-05-01', '2025-05-06', 105998.00, 5299.90, 111297.90, 111297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹64,998
- Hotel (The Leela Goa): ₹25,000
- Activities: ₹10,000
- Transport: ₹6,000
- GST (5%): ₹5,300
-------------------
₹ Grand Total: ₹111,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-03 11:00:00+00'),
(32, 'ui-132', 49, 49, '2025-05-15', '2025-05-18', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premium AC Tent', 'Full Board', 'Flight', 'Package: White Rann Salt Desert Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Rann Utsav Tent City): ₹15,000
- Activities: ₹4,500
- Transport: ₹4,000
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-10 16:00:00+00'),
(33, 'ui-133', 11, 11, '2025-05-22', '2025-05-26', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Flight', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹54,998
- Hotel (ITC Maurya): ₹18,000
- Activities: ₹7,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-04-25 12:00:00+00'),
(34, 'ui-134', 59, 59, '2025-05-28', '2025-06-02', 45497.00, 2274.85, 47771.85, 47771.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Executive Club Room', 'Breakfast & Dinner', 'Train', 'Package: Mumbai Heritage & Culture
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Fariyas Hotel Colaba): ₹13,000
- Activities: ₹7,000
- Transport: ₹1,500
- GST (5%): ₹2,275
-------------------
₹ Grand Total: ₹47,772', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-08 09:30:00+00'),
(35, 'ui-135', 17, 17, '2025-05-05', '2025-05-07', 10299.00, 514.95, 10813.95, 10813.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹800
- GST (5%): ₹515
-------------------
₹ Grand Total: ₹10,814', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-15 14:00:00+00'),
(36, 'ui-136', 74, 74, '2025-06-05', '2025-06-09', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Executive Suite', 'Breakfast & High Tea', 'Flight', 'Package: Munnar Tea Garden Escape
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹24,998
- Hotel (The Panoramic Getaway Munnar): ₹12,000
- Activities: ₹1,500
- Transport: ₹4,000
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-20 10:00:00+00'),
(37, 'ui-137', 1, 1, '2025-06-12', '2025-06-16', 32498.00, 1624.90, 34122.90, 34122.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Deluxe Room', 'Breakfast Included', 'Bus', 'Package: Goa Sun & Sand Holiday
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹21,998
- Hotel (Baga Beach Resort): ₹4,500
- Activities: ₹4,000
- Transport: ₹2,000
- GST (5%): ₹1,625
-------------------
₹ Grand Total: ₹34,123', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-01 11:30:00+00'),
(38, 'ui-138', 9, 9, '2025-06-20', '2025-06-23', 25998.00, 1299.90, 27297.90, 27297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Heritage Suite', 'Continental Breakfast', 'Train', 'Package: Delhi Heritage Discovery
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,998
- Hotel (The Imperial Hotel): ₹6,000
- Activities: ₹5,000
- Transport: ₹1,000
- GST (5%): ₹1,300
-------------------
₹ Grand Total: ₹27,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-06-01 14:00:00+00'),
(39, 'ui-139', 25, 25, '2025-06-02', '2025-06-05', 30998.00, 1549.90, 32547.90, 32547.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Bus', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹4,000
- Activities: ₹7,000
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-06-05 09:15:00+00'),
(40, 'ui-140', 81, 81, '2025-06-15', '2025-06-18', 55998.00, 2799.90, 58797.90, 58797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Flight', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹23,998
- Hotel (Taj Falaknuma Palace): ₹20,000
- Activities: ₹4,000
- Transport: ₹8,000
- GST (5%): ₹2,800
-------------------
₹ Grand Total: ₹58,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-06-10 16:45:00+00'),
(41, 'ui-141', 57, 57, '2025-06-25', '2025-06-28', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹20,997
- Hotel (Hotel Marine Plaza): ₹6,500
- Activities: ₹5,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-05-28 14:00:00+00'),
(42, 'ui-142', 33, 33, '2025-06-10', '2025-06-13', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹38,998
- Hotel (The Oberoi Udaivilas): ₹30,000
- Activities: ₹11,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-01 11:30:00+00');

-- 2. TRAVELERS (APRIL - JUNE)
INSERT INTO public.travelers (b_id, full_name, gender, age, id_proof_type, id_proof_num, contact_phone, contact_email, created_at) VALUES
(21, 'Rahul Roy', 'Male', 35, 'Aadhar Card', '111100002222', '9876543241', 'rahul.r@example.com', '2025-04-01 10:00:00+00'),
(21, 'Riya Roy', 'Female', 32, 'Aadhar Card', '222200001111', '9876543242', 'riya.r@example.com', '2025-04-01 10:00:00+00'),
(21, 'Sony Roy', 'Female', 5, 'Birth Certificate', 'BC-11223', '9876543241', 'rahul.r@example.com', '2025-04-01 10:00:00+00'),
(22, 'Amitabh Shah', 'Male', 55, 'Passport', 'P0000001', '9876543243', 'amit.s@example.com', '2025-04-05 11:30:00+00'),
(22, 'Jaya Shah', 'Female', 52, 'Passport', 'P0000002', '9876543244', 'jaya.s@example.com', '2025-04-05 11:30:00+00'),
(23, 'Sanjay Dutt', 'Male', 60, 'Aadhar Card', '999988887777', '9876543245', 'sanjay.d@example.com', '2025-04-10 14:00:00+00'),
(23, 'Manyata Dutt', 'Female', 40, 'Aadhar Card', '888877776666', '9876543246', 'manyata.d@example.com', '2025-04-10 14:00:00+00'),
(24, 'Tiger Shroff', 'Male', 30, 'Passport', 'P1231231', '9876543247', 'tiger.s@example.com', '2025-03-25 09:00:00+00'),
(24, 'Disha Patani', 'Female', 28, 'Passport', 'P3213213', '9876543248', 'disha.p@example.com', '2025-03-25 09:00:00+00'),
(24, 'Jackie Shroff', 'Male', 62, 'Passport', 'P4444555', '9876543249', 'jackie.s@example.com', '2025-03-25 09:00:00+00'),
(25, 'Kriti Sanon', 'Female', 29, 'Passport', 'P5555666', '9876543250', 'kriti.s@example.com', '2025-04-10 11:30:00+00'),
(26, 'Ayushmann Khurrana', 'Male', 35, 'Passport', 'P6666777', '9876543251', 'ayush.k@example.com', '2025-04-15 14:00:00+00'),
(26, 'Tahira Kashyap', 'Female', 34, 'Passport', 'P7777888', '9876543252', 'tahira.k@example.com', '2025-04-15 14:00:00+00'),
(27, 'Rajkummar Rao', 'Male', 36, 'Passport', 'P8888999', '9876543253', 'raj.r@example.com', '2025-04-20 16:45:00+00'),
(27, 'Patralekha Paul', 'Female', 32, 'Passport', 'P9999000', '9876543254', 'patra.p@example.com', '2025-04-20 16:45:00+00'),
(28, 'Vicky Kaushal', 'Male', 32, 'Passport', 'P1111111', '9876543255', 'vicky.k@example.com', '2025-05-01 09:00:00+00'),
(28, 'Katrina Kaif', 'Female', 37, 'Passport', 'P2222222', '9876543256', 'katrina.k@example.com', '2025-05-01 09:00:00+00'),
(29, 'Ranveer Singh', 'Male', 35, 'Passport', 'P3333333', '9876543257', 'ranveer.s@example.com', '2025-05-03 10:30:00+00'),
(29, 'Deepika Singh', 'Female', 34, 'Passport', 'P4444444', '9876543258', 'deepika.s@example.com', '2025-05-03 10:30:00+00'),
(29, 'Anisha Singh', 'Female', 12, 'Birth Certificate', 'BC-88776', '9876543257', 'ranveer.s@example.com', '2025-05-03 10:30:00+00'),
(29, 'Ujjala Singh', 'Female', 8, 'Birth Certificate', 'BC-44332', '9876543257', 'ranveer.s@example.com', '2025-05-03 10:30:00+00'),
(30, 'Hrithik Roshan', 'Male', 46, 'Passport', 'P5555555', '9876543259', 'hrithik.r@example.com', '2025-05-10 14:00:00+00'),
(31, 'Shahrukh Khan', 'Male', 55, 'Passport', 'P6666666', '9876543260', 'srk.k@example.com', '2025-04-25 11:00:00+00'),
(31, 'Gauri Khan', 'Female', 50, 'Passport', 'P7777777', '9876543261', 'gauri.k@example.com', '2025-04-25 11:00:00+00'),
(32, 'Aamir Khan', 'Male', 56, 'Passport', 'P8888888', '9876543262', 'aamir.k@example.com', '2025-05-08 16:00:00+00'),
(32, 'Kiran Rao', 'Female', 48, 'Passport', 'P9999999', '9876543263', 'kiran.r@example.com', '2025-05-08 16:00:00+00'),
(33, 'Salman Khan', 'Male', 55, 'Passport', 'P1010101', '9876543264', 'salman.k@example.com', '2025-05-15 12:00:00+00'),
(33, 'Arbaaz Khan', 'Male', 52, 'Passport', 'P2020202', '9876543265', 'arbaaz.k@example.com', '2025-05-15 12:00:00+00'),
(34, 'Saif Ali Khan', 'Male', 50, 'Passport', 'P3030303', '9876543266', 'saif.k@example.com', '2025-05-20 09:30:00+00'),
(34, 'Kareena Kapoor', 'Female', 40, 'Passport', 'P4040404', '9876543267', 'kareena.k@example.com', '2025-05-20 09:30:00+00'),
(34, 'Taimur Khan', 'Male', 4, 'Birth Certificate', 'BC-00001', '9876543266', 'saif.k@example.com', '2025-05-20 09:30:00+00'),
(35, 'Akshay Kumar', 'Male', 53, 'Passport', 'P5050505', '9876543268', 'akshay.k@example.com', '2025-05-01 14:00:00+00'),
(36, 'Ajay Devgn', 'Male', 52, 'Passport', 'P6060606', '9876543269', 'ajay.d@example.com', '2025-06-01 10:00:00+00'),
(36, 'Kajol Devgn', 'Female', 46, 'Passport', 'P7070707', '9876543270', 'kajol.d@example.com', '2025-06-01 10:00:00+00'),
(37, 'Sanjay Singh', 'Male', 42, 'Aadhar Card', '555544443322', '9876543271', 'sanjay.s@example.com', '2025-06-05 11:30:00+00'),
(37, 'Manju Singh', 'Female', 38, 'Aadhar Card', '223344556677', '9876543272', 'manju.s@example.com', '2025-06-05 11:30:00+00'),
(38, 'Rajesh Jain', 'Male', 38, 'Aadhar Card', '112288773344', '9876543273', 'rajesh.j@example.com', '2025-06-10 14:00:00+00'),
(38, 'Neha Jain', 'Female', 35, 'Aadhar Card', '443377882211', '9876543274', 'neha.j@example.com', '2025-06-10 14:00:00+00'),
(39, 'Manoj Tiwary', 'Male', 33, 'Aadhar Card', '001122334455', '9876543275', 'manoj.t@example.com', '2025-05-28 09:15:00+00'),
(39, 'Preeti Tiwary', 'Female', 31, 'Aadhar Card', '554433221100', '9876543276', 'preeti.t@example.com', '2025-05-28 09:15:00+00'),
(40, 'Ritesh Deshmukh', 'Male', 42, 'Passport', 'P8080808', '9876543277', 'ritesh.d@example.com', '2025-06-08 16:45:00+00'),
(40, 'Genelia Deshmukh', 'Female', 33, 'Passport', 'P9090909', '9876543278', 'genelia.d@example.com', '2025-06-08 16:45:00+00'),
(41, 'John Abraham', 'Male', 48, 'Passport', 'P1212121', '9876543279', 'john.a@example.com', '2025-06-15 14:00:00+00'),
(41, 'Priya Runchal', 'Female', 36, 'Passport', 'P2323232', '9876543280', 'priya.r@example.com', '2025-06-15 14:00:00+00'),
(41, 'Sarah Runchal', 'Female', 10, 'Birth Certificate', 'BC-99887', '9876543279', 'john.a@example.com', '2025-06-15 14:00:00+00'),
(42, 'Emraan Hashmi', 'Male', 42, 'Passport', 'P3434343', '9876543281', 'emraan.h@example.com', '2025-06-01 11:30:00+00'),
(42, 'Parveen Shahani', 'Female', 40, 'Passport', 'P4545454', '9876543282', 'parveen.s@example.com', '2025-06-01 11:30:00+00');

-- 3. TRANSPORT (APRIL - JUNE)
INSERT INTO public.transport (b_id, transport_type, transport_name, transport_number, travel_class, seat_numbers, price, departure_city, destination_city, departure_date, created_at) VALUES
(21, 'Flight', 'IndiGo', '6E-201', 'Economy', '11C, 11D, 11E', 3000.00, 'Ahmedabad', 'Mumbai', '2025-04-05', '2025-04-01 10:00:00+00'),
(22, 'Train', 'Tejas Express', '22119', 'CC', 'C2-40, C2-41', 1000.00, 'Mumbai', 'Hyderabad', '2025-04-12', '2025-04-05 11:30:00+00'),
(23, 'Bus', 'Shivner AC', 'MH-01-SN-5555', 'Volvo', 'Seat 10, 11', 1000.00, 'Pune', 'Delhi', '2025-04-20', '2025-04-10 14:00:00+00'),
(24, 'Flight', 'Vistara', 'UK-999', 'Business', '2A, 2B, 3A', 3000.00, 'Mumbai', 'Sasan Gir', '2025-04-01', '2025-03-25 09:00:00+00'),
(25, 'Train', 'Shatabdi', '12002', 'CC', 'B1-12', 500.00, 'Delhi', 'Agra', '2025-04-15', '2025-04-10 11:30:00+00'),
(26, 'Bus', 'Rajasthan Travels', 'RJ-01-RT-7777', 'AC Sleeper', 'U5, U6', 1000.00, 'Ahmedabad', 'Jaipur', '2025-04-22', '2025-04-15 14:00:00+00'),
(27, 'Flight', 'IndiGo', '6E-456', 'Economy', '18A, 18B', 8000.00, 'Delhi', 'Udaipur', '2025-04-28', '2025-04-20 16:45:00+00'),
(28, 'Flight', 'AirAsia', 'I5-111', 'Economy', '22C, 22D', 6000.00, 'Bengaluru', 'Kochi', '2025-05-05', '2025-05-01 09:00:00+00'),
(29, 'Flight', 'Vistara', 'UK-222', 'Premium Economy', '8A, 8B, 8C, 8D', 18000.00, 'Mumbai', 'Manali', '2025-05-12', '2025-05-03 10:30:00+00'),
(30, 'Flight', 'Air India', 'AI-333', 'Economy', '15F', 4000.00, 'Mumbai', 'Dehradun', '2025-05-20', '2025-05-10 14:00:00+00'),
(31, 'Flight', 'IndiGo', '6E-444', 'Economy', '10A, 10B', 6000.00, 'Delhi', 'Goa', '2025-05-01', '2025-04-25 11:00:00+00'),
(32, 'Flight', 'SpiceJet', 'SG-555', 'Economy', '12A, 12B', 4000.00, 'Mumbai', 'Bhuj', '2025-05-15', '2025-05-08 16:00:00+00'),
(33, 'Flight', 'IndiGo', '6E-666', 'Economy', '14A, 14B', 6000.00, 'Mumbai', 'Delhi', '2025-05-22', '2025-05-15 12:00:00+00'),
(34, 'Train', 'Tejas Express', '22119', 'CC', 'C3-1, C3-2, C3-3', 1500.00, 'Ahmedabad', 'Mumbai', '2025-05-28', '2025-05-20 09:30:00+00'),
(35, 'Train', 'Gatimaan', '12050', 'EC', 'E1-10', 800.00, 'Delhi', 'Agra', '2025-05-05', '2025-05-01 14:00:00+00'),
(36, 'Flight', 'Air India', 'AI-777', 'Economy', '11A, 11B', 4000.00, 'Bengaluru', 'Kochi', '2025-06-05', '2025-06-01 10:00:00+00'),
(37, 'Bus', 'MSRTC Shivneri', 'MH-12-SN-8888', 'Volvo AC', 'Seat 22, 23', 2000.00, 'Pune', 'Goa', '2025-06-12', '2025-06-05 11:30:00+00'),
(38, 'Train', 'Shatabdi', '12015', 'CC', 'B2-44, B2-45', 1000.00, 'Amritsar', 'Delhi', '2025-06-20', '2025-06-10 14:00:00+00'),
(39, 'Bus', 'Rajasthan Travels', 'RJ-01-RT-4444', 'AC', 'L10, L11', 1000.00, 'Ahmedabad', 'Jaipur', '2025-06-02', '2025-05-28 09:15:00+00'),
(40, 'Flight', 'Vistara', 'UK-888', 'Economy', '18E, 18F', 8000.00, 'Mumbai', 'Hyderabad', '2025-06-15', '2025-06-08 16:45:00+00'),
(41, 'Flight', 'IndiGo', '6E-555', 'Economy', '22A, 22B, 22C', 3000.00, 'Ahmedabad', 'Mumbai', '2025-06-25', '2025-06-15 14:00:00+00'),
(42, 'Flight', 'Air India', 'AI-999', 'Economy', '15D, 15E', 6000.00, 'Mumbai', 'Udaipur', '2025-06-10', '2025-06-01 11:30:00+00');

-- 4. PAYMENTS (APRIL - JUNE)
INSERT INTO public.payments_transactions (u_id, b_id, booking_type, payment_method, amount, tax, status, transaction_id, payer_name, payer_email, created_at) VALUES
('ui-121', 21, 'package', 'UPI', 35497.00, 1774.85, 'Success', 'TXN-APR-001', 'Rahul Roy', 'rahul.r@example.com', '2025-04-01 10:00:00+00'),
('ui-122', 22, 'package', 'Credit Card', 30999.00, 1549.95, 'Success', 'TXN-APR-002', 'Amitabh Shah', 'amit.s@example.com', '2025-04-05 11:30:00+00'),
('ui-123', 23, 'package', 'Net Banking', 18999.00, 949.95, 'Success', 'TXN-APR-003', 'Sanjay Dutt', 'sanjay.d@example.com', '2025-04-10 14:00:00+00'),
('ui-124', 24, 'package', 'UPI', 35497.00, 1774.85, 'Success', 'TXN-APR-004', 'Tiger Shroff', 'tiger.s@example.com', '2025-03-25 09:00:00+00'),
('ui-125', 25, 'package', 'UPI', 9799.00, 489.95, 'Success', 'TXN-APR-005', 'Kriti Sanon', 'kriti.s@example.com', '2025-04-10 11:30:00+00'),
('ui-126', 26, 'package', 'Credit Card', 24999.00, 1249.95, 'Success', 'TXN-APR-006', 'Ayushmann Khurrana', 'ayush.k@example.com', '2025-04-15 14:00:00+00'),
('ui-127', 27, 'package', 'UPI', 115998.00, 5799.90, 'Success', 'TXN-APR-007', 'Rajkummar Rao', 'raj.r@example.com', '2025-04-20 16:45:00+00'),
('ui-128', 28, 'package', 'UPI', 52998.00, 2649.90, 'Success', 'TXN-MAY-001', 'Vicky Kaushal', 'vicky.k@example.com', '2025-05-01 09:00:00+00'),
('ui-129', 29, 'package', 'Credit Card', 204996.00, 10249.80, 'Success', 'TXN-MAY-002', 'Ranveer Singh', 'ranveer.s@example.com', '2025-05-03 10:30:00+00'),
('ui-130', 30, 'package', 'Net Banking', 68999.00, 3449.95, 'Success', 'TXN-MAY-003', 'Hrithik Roshan', 'hrithik.r@example.com', '2025-05-10 14:00:00+00'),
('ui-131', 31, 'package', 'UPI', 105998.00, 5299.90, 'Success', 'TXN-MAY-004', 'Shahrukh Khan', 'srk.k@example.com', '2025-04-25 11:00:00+00'),
('ui-132', 32, 'package', 'UPI', 42498.00, 2124.90, 'Success', 'TXN-MAY-005', 'Aamir Khan', 'aamir.k@example.com', '2025-05-08 16:00:00+00'),
('ui-133', 33, 'package', 'Credit Card', 85998.00, 4299.90, 'Success', 'TXN-MAY-006', 'Salman Khan', 'salman.k@example.com', '2025-05-15 12:00:00+00'),
('ui-134', 34, 'package', 'UPI', 45497.00, 2274.85, 'Success', 'TXN-MAY-007', 'Saif Ali Khan', 'saif.k@example.com', '2025-05-20 09:30:00+00'),
('ui-135', 35, 'package', 'UPI', 10299.00, 514.95, 'Success', 'TXN-MAY-008', 'Akshay Kumar', 'akshay.k@example.com', '2025-05-01 14:00:00+00'),
('ui-136', 36, 'package', 'Credit Card', 42498.00, 2124.90, 'Success', 'TXN-JUN-001', 'Ajay Devgn', 'ajay.d@example.com', '2025-06-01 10:00:00+00'),
('ui-137', 37, 'package', 'UPI', 32498.00, 1624.90, 'Success', 'TXN-JUN-002', 'Sanjay Singh', 'sanjay.s@example.com', '2025-06-05 11:30:00+00'),
('ui-138', 38, 'package', 'Net Banking', 25998.00, 1299.90, 'Success', 'TXN-JUN-003', 'Rajesh Jain', 'rajesh.j@example.com', '2025-06-10 14:00:00+00'),
('ui-139', 39, 'package', 'UPI', 30998.00, 1549.90, 'Success', 'TXN-JUN-004', 'Manoj Tiwary', 'manoj.t@example.com', '2025-05-28 09:15:00+00'),
('ui-140', 40, 'package', 'UPI', 55998.00, 2799.90, 'Success', 'TXN-JUN-005', 'Ritesh Deshmukh', 'ritesh.d@example.com', '2025-06-08 16:45:00+00'),
('ui-141', 41, 'package', 'Credit Card', 35497.00, 1774.85, 'Success', 'TXN-JUN-006', 'John Abraham', 'john.a@example.com', '2025-06-15 14:00:00+00'),
('ui-142', 42, 'package', 'UPI', 85998.00, 4299.90, 'Success', 'TXN-JUN-007', 'Emraan Hashmi', 'emraan.h@example.com', '2025-06-01 11:30:00+00');

-- JULY - SEPTEMBER 2025 (22 Bookings: 43-64)
INSERT INTO public.booking (b_id, u_id, p_id, h_id, s_date, e_date, amount, tax, total_amount, final_amount, booking_status, payment_status, number_of_adults, number_of_children, num_of_person, number_of_rooms, room_type, meal_plan, transport_type, description, day_wise_plan, created_at) VALUES
(43, 'ui-143', 59, 59, '2025-07-10', '2025-07-15', 38497.00, 1924.85, 40421.85, 40421.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Executive Club Room', 'Breakfast & Dinner', 'Train', 'Package: Mumbai Heritage & Culture
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹18,999
- Hotel (Fariyas Hotel Colaba): ₹15,000
- Activities: ₹3,000
- Transport: ₹1,500
- GST (5%): ₹1,925
-------------------
₹ Grand Total: ₹40,422', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-06-08 10:00:00+00'),
(44, 'ui-144', 66, 66, '2025-07-20', '2025-07-24', 68999.00, 3449.95, 72448.95, 72448.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Mountain View Suite', 'Full Board', 'Flight', 'Package: Mussoorie Queen of Hills
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹24,999
- Hotel (JW Marriott Walnut Grove): ₹36,000
- Activities: ₹4,000
- Transport: ₹4,000
- GST (5%): ₹3,450
-------------------
₹ Grand Total: ₹72,449', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-06-15 11:30:00+00'),
(45, 'ui-145', 2, 2, '2025-07-05', '2025-07-10', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (The Leela Goa): ₹20,000
- Activities: ₹4,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-06-01 09:15:00+00'),
(46, 'ui-146', 49, 49, '2025-07-15', '2025-07-18', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premium AC Tent', 'Full Board', 'Flight', 'Package: White Rann Salt Desert Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹28,998
- Hotel (Rann Utsav Tent City): ₹11,000
- Activities: ₹0
- Transport: ₹2,500
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-01 14:00:00+00'),
(47, 'ui-147', 11, 11, '2025-07-25', '2025-07-29', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Flight', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹50,998
- Hotel (ITC Maurya): ₹25,000
- Activities: ₹4,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-05 16:45:00+00'),
(48, 'ui-148', 41, 41, '2025-07-01', '2025-07-04', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Flight', 'Package: Lion Safari Adventure
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Gir Jungle Lodge): ₹5,500
- Activities: ₹3,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-01 10:00:00+00'),
(49, 'ui-149', 17, 17, '2025-07-12', '2025-07-14', 10299.00, 514.95, 10813.95, 10813.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹800
- GST (5%): ₹515
-------------------
₹ Grand Total: ₹10,814', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-08 11:30:00+00'),
(50, 'ui-150', 25, 25, '2025-07-28', '2025-08-01', 30998.00, 1549.90, 32547.90, 32547.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Bus', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹11,000
- Activities: ₹0
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-15 14:00:00+00'),
(51, 'ui-150', 33, 33, '2025-08-05', '2025-08-10', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹38,998
- Hotel (The Oberoi Udaivilas): ₹30,000
- Activities: ₹11,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-06-25 10:00:00+00'),
(52, 'ui-102', 81, 81, '2025-08-15', '2025-08-18', 35998.00, 1799.90, 37797.90, 37797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Train', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹15,998
- Hotel (Taj Falaknuma Palace): ₹15,000
- Activities: ₹3,000
- Transport: ₹2,000
- GST (5%): ₹1,800
-------------------
₹ Grand Total: ₹37,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-05 11:30:00+00'),
(53, 'ui-103', 57, 57, '2025-08-20', '2025-08-23', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹5,500
- Activities: ₹5,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-20 14:00:00+00'),
(54, 'ui-104', 1, 1, '2025-08-02', '2025-08-06', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Deluxe Room', 'Breakfast Included', 'Bus', 'Package: Goa Sun & Sand Holiday
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹24,998
- Hotel (Baga Beach Resort): ₹13,500
- Activities: ₹2,000
- Transport: ₹2,000
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-08-01 09:15:00+00'),
(55, 'ui-105', 74, 74, '2025-08-10', '2025-08-13', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Executive Suite', 'Breakfast & High Tea', 'Flight', 'Package: Munnar Tea Garden Escape
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹24,998
- Hotel (The Panoramic Getaway Munnar): ₹13,500
- Activities: ₹2,000
- Transport: ₹2,000
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-08-05 16:45:00+00'),
(56, 'ui-106', 97, 97, '2025-08-25', '2025-08-30', 204996.00, 10249.80, 215245.80, 215245.80, 'Confirmed', 'Paid', 4, 0, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Flight', 'Package: Manali Snow Adventure
Total Pax: 4 (4A, 0C)

💰 Price Summary:
- Base Price: ₹131,996
- Hotel (The Himalayan): ₹40,000
- Activities: ₹15,000
- Transport: ₹18,000
- GST (5%): ₹10,250
-------------------
₹ Grand Total: ₹215,246', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-08-10 14:00:00+00'),
(57, 'ui-107', 17, 17, '2025-08-18', '2025-08-20', 10299.00, 514.95, 10813.95, 10813.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹800
- GST (5%): ₹515
-------------------
₹ Grand Total: ₹10,814', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-07-25 11:30:00+00'),
(58, 'ui-108', 59, 59, '2025-09-05', '2025-09-10', 45497.00, 2274.85, 47771.85, 47771.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Executive Club Room', 'Breakfast & Dinner', 'Train', 'Package: Mumbai Heritage & Culture
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Fariyas Hotel Colaba): ₹18,000
- Activities: ₹2,000
- Transport: ₹1,500
- GST (5%): ₹2,275
-------------------
₹ Grand Total: ₹47,772', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-08-01 10:00:00+00'),
(59, 'ui-109', 2, 2, '2025-09-12', '2025-09-17', 105998.00, 5299.90, 111297.90, 111297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹64,998
- Hotel (The Leela Goa): ₹25,000
- Activities: ₹10,000
- Transport: ₹6,000
- GST (5%): ₹5,300
-------------------
₹ Grand Total: ₹111,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-08-15 11:30:00+00'),
(60, 'ui-110', 11, 11, '2025-09-20', '2025-09-24', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Flight', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹50,998
- Hotel (ITC Maurya): ₹25,000
- Activities: ₹4,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-08-10 14:00:00+00'),
(61, 'ui-111', 25, 25, '2025-09-01', '2025-09-04', 30998.00, 1549.90, 32547.90, 32547.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Bus', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹11,000
- Activities: ₹0
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-09-01 09:15:00+00'),
(62, 'ui-112', 81, 81, '2025-09-15', '2025-09-18', 35998.00, 1799.90, 37797.90, 37797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Train', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹15,998
- Hotel (Taj Falaknuma Palace): ₹15,000
- Activities: ₹3,000
- Transport: ₹2,000
- GST (5%): ₹1,800
-------------------
₹ Grand Total: ₹37,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-09-03 16:45:00+00'),
(63, 'ui-113', 57, 57, '2025-09-25', '2025-09-28', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹5,500
- Activities: ₹5,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-09-10 14:00:00+00'),
(64, 'ui-114', 33, 33, '2025-09-10', '2025-09-13', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹38,998
- Hotel (The Oberoi Udaivilas): ₹30,000
- Activities: ₹11,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-01 11:30:00+00');

-- 2. TRAVELERS (JULY - SEPTEMBER)
INSERT INTO public.travelers (b_id, full_name, gender, age, id_proof_type, id_proof_num, contact_phone, contact_email, created_at) VALUES
(43, 'Aamir Khan', 'Male', 56, 'Passport', 'P9999990', '9876543283', 'aamir.k@example.com', '2025-07-01 10:00:00+00'),
(43, 'Kiran Rao', 'Female', 48, 'Passport', 'P9999991', '9876543284', 'kiran.r@example.com', '2025-07-01 10:00:00+00'),
(43, 'Azad Khan', 'Male', 10, 'Birth Certificate', 'BC-77777', '9876543283', 'aamir.k@example.com', '2025-07-01 10:00:00+00'),
(44, 'Siddharth Malhotra', 'Male', 36, 'Passport', 'P8888880', '9876543285', 'sid.m@example.com', '2025-07-05 11:30:00+00'),
(45, 'Kiara Advani', 'Female', 32, 'Passport', 'P7777770', '9876543286', 'kiara.a@example.com', '2025-07-01 09:15:00+00'),
(45, 'Juhi Chawla', 'Female', 53, 'Passport', 'P6666660', '9876543287', 'juhi.c@example.com', '2025-07-01 09:15:00+00'),
(46, 'Arjun Kapoor', 'Male', 35, 'Passport', 'P5555550', '9876543288', 'arjun.k@example.com', '2025-07-08 14:00:00+00'),
(46, 'Malaika Arora', 'Female', 47, 'Passport', 'P4444440', '9876543289', 'malaika.a@example.com', '2025-07-08 14:00:00+00'),
(47, 'Varun Dhawan', 'Male', 34, 'Passport', 'P3333330', '9876543290', 'varun.d@example.com', '2025-07-15 16:45:00+00'),
(47, 'Natasha Dalal', 'Female', 32, 'Passport', 'P2222220', '9876543291', 'natasha.d@example.com', '2025-07-15 16:45:00+00'),
(48, 'Tiger Shroff', 'Male', 31, 'Passport', 'P1111110', '9876543292', 'tiger.s@example.com', '2025-06-25 10:00:00+00'),
(48, 'Disha Patani', 'Female', 29, 'Passport', 'P0000000', '9876543293', 'disha.p@example.com', '2025-06-25 10:00:00+00'),
(48, 'Krishna Shroff', 'Female', 28, 'Passport', 'P1010100', '9876543294', 'krishna.s@example.com', '2025-06-25 10:00:00+00'),
(49, 'Kartik Aaryan', 'Male', 30, 'Aadhar Card', '555566667777', '9876543295', 'kartik.a@example.com', '2025-07-05 11:30:00+00'),
(50, 'Sara Ali Khan', 'Female', 26, 'Passport', 'P2020200', '9876543296', 'sara.k@example.com', '2025-07-20 14:00:00+00'),
(50, 'Ibrahim Ali Khan', 'Male', 20, 'Passport', 'P3030300', '9876543297', 'ibrahim.k@example.com', '2025-07-20 14:00:00+00'),
(51, 'Ananya Panday', 'Female', 22, 'Passport', 'P4040400', '9876543298', 'ananya.p@example.com', '2025-08-01 10:00:00+00'),
(51, 'Ishaan Khatter', 'Male', 25, 'Passport', 'P5050500', '9876543299', 'ishaan.k@example.com', '2025-08-01 10:00:00+00'),
(52, 'Janhvi Kapoor', 'Female', 24, 'Passport', 'P6060600', '9876543300', 'janhvi.k@example.com', '2025-08-05 11:30:00+00'),
(52, 'Khushi Kapoor', 'Female', 21, 'Passport', 'P7070700', '9876543301', 'khushi.k@example.com', '2025-08-05 11:30:00+00'),
(53, 'Shahrukh Khan', 'Male', 55, 'Passport', 'P8080800', '9876543302', 'srk.k@example.com', '2025-08-10 14:00:00+00'),
(53, 'Aryan Khan', 'Male', 23, 'Passport', 'P9090900', '9876543303', 'aryan.k@example.com', '2025-08-10 14:00:00+00'),
(53, 'Suhana Khan', 'Female', 21, 'Passport', 'P1212120', '9876543304', 'suhana.k@example.com', '2025-08-10 14:00:00+00'),
(54, 'Akshay Kumar', 'Male', 53, 'Passport', 'P2323230', '9876543305', 'akshay.k@example.com', '2025-07-25 09:15:00+00'),
(54, 'Twinkle Khanna', 'Female', 47, 'Passport', 'P3434340', '9876543306', 'twinkle.k@example.com', '2025-07-25 09:15:00+00'),
(55, 'Ajay Devgn', 'Male', 52, 'Passport', 'P4545450', '9876543307', 'ajay.d@example.com', '2025-08-01 16:45:00+00'),
(55, 'Kajol Devgn', 'Female', 46, 'Passport', 'P5656560', '9876543308', 'kajol.d@example.com', '2025-08-01 16:45:00+00'),
(56, 'Saif Ali Khan', 'Male', 50, 'Passport', 'P6767670', '9876543309', 'saif.k@example.com', '2025-08-15 14:00:00+00'),
(56, 'Kareena Kapoor', 'Female', 40, 'Passport', 'P7878780', '9876543310', 'kareena.k@example.com', '2025-08-15 14:00:00+00'),
(56, 'Taimur Khan', 'Male', 4, 'Birth Certificate', 'BC-11111', '9876543309', 'saif.k@example.com', '2025-08-15 14:00:00+00'),
(56, 'Jeh Ali Khan', 'Male', 1, 'Birth Certificate', 'BC-22222', '9876543309', 'saif.k@example.com', '2025-08-15 14:00:00+00'),
(57, 'Hema Malini', 'Female', 72, 'Passport', 'P8989890', '9876543311', 'hema.m@example.com', '2025-08-10 11:30:00+00'),
(58, 'Dharmendra Deol', 'Male', 85, 'Passport', 'P9090901', '9876543312', 'dharmendra.d@example.com', '2025-09-01 10:00:00+00'),
(58, 'Sunny Deol', 'Male', 64, 'Passport', 'P1212122', '9876543313', 'sunny.d@example.com', '2025-09-01 10:00:00+00'),
(58, 'Bobby Deol', 'Male', 52, 'Passport', 'P2323233', '9876543314', 'bobby.d@example.com', '2025-09-01 10:00:00+00'),
(59, 'Amitabh Bachchan', 'Male', 78, 'Passport', 'P3434344', '9876543315', 'amitabh.b@example.com', '2025-09-03 11:30:00+00'),
(59, 'Jaya Bachchan', 'Female', 73, 'Passport', 'P4545455', '9876543316', 'jaya.b@example.com', '2025-09-03 11:30:00+00'),
(60, 'Abhishek Bachchan', 'Male', 45, 'Passport', 'P5656566', '9876543317', 'abhishek.b@example.com', '2025-09-10 14:00:00+00'),
(60, 'Aishwarya Rai', 'Female', 47, 'Passport', 'P6767677', '9876543318', 'aishwarya.r@example.com', '2025-09-10 14:00:00+00'),
(61, 'Aradhya Bachchan', 'Female', 9, 'Birth Certificate', 'BC-33333', '9876543317', 'abhishek.b@example.com', '2025-08-25 09:15:00+00'),
(61, 'Shweta Bachchan', 'Female', 47, 'Passport', 'P7878788', '9876543319', 'shweta.b@example.com', '2025-08-25 09:15:00+00'),
(62, 'Rishi Kapoor', 'Male', 67, 'Passport', 'P8989899', '9876543320', 'rishi.k@example.com', '2025-09-08 16:45:00+00'),
(62, 'Neetu Kapoor', 'Female', 62, 'Passport', 'P9090902', '9876543321', 'neetu.k@example.com', '2025-09-08 16:45:00+00'),
(63, 'Ranbir Kapoor', 'Male', 38, 'Passport', 'P1212123', '9876543322', 'ranbir.k@example.com', '2025-09-15 14:00:00+00'),
(63, 'Alia Bhatt', 'Female', 28, 'Passport', 'P2323234', '9876543323', 'alia.b@example.com', '2025-09-15 14:00:00+00'),
(63, 'Raha Kapoor', 'Female', 1, 'Birth Certificate', 'BC-44444', '9876543322', 'ranbir.k@example.com', '2025-09-15 14:00:00+00'),
(64, 'Kareena Kapoor', 'Female', 40, 'Passport', 'P3434345', '9876543324', 'kareena.k@example.com', '2025-09-01 11:30:00+00'),
(64, 'Karisma Kapoor', 'Female', 46, 'Passport', 'P4545456', '9876543325', 'karisma.k@example.com', '2025-09-01 11:30:00+00');

-- 3. TRANSPORT (JULY - SEPTEMBER)
INSERT INTO public.transport (b_id, transport_type, transport_name, transport_number, travel_class, seat_numbers, price, departure_city, destination_city, departure_date, created_at) VALUES
(43, 'Train', 'Tejas Express', '22119', 'CC', 'C4-1, C4-2, C4-3', 1500.00, 'Ahmedabad', 'Mumbai', '2025-07-10', '2025-07-01 10:00:00+00'),
(44, 'Flight', 'IndiGo', '6E-301', 'Economy', '15A', 4000.00, 'Mumbai', 'Dehradun', '2025-07-20', '2025-07-05 11:30:00+00'),
(45, 'Flight', 'Air India', 'AI-401', 'Economy', '10A, 10B', 6000.00, 'Delhi', 'Goa', '2025-07-05', '2025-07-01 09:15:00+00'),
(46, 'Flight', 'SpiceJet', 'SG-501', 'Economy', '12F, 12E', 2500.00, 'Mumbai', 'Bhuj', '2025-07-15', '2025-07-08 14:00:00+00'),
(47, 'Flight', 'Vistara', 'UK-601', 'Economy', '18B, 18C', 6000.00, 'Mumbai', 'Delhi', '2025-07-25', '2025-07-15 16:45:00+00'),
(48, 'Flight', 'IndiGo', '6E-701', 'Economy', '22A, 22B, 22C', 3000.00, 'Mumbai', 'Sasan Gir', '2025-07-01', '2025-06-25 10:00:00+00'),
(49, 'Train', 'Gatimaan Express', '12050', 'CC', 'C1-15', 800.00, 'Delhi', 'Agra', '2025-07-12', '2025-07-05 11:30:00+00'),
(50, 'Bus', 'Rajasthan Travels', 'RJ-01-RT-2222', 'AC', 'L5, L6', 1000.00, 'Ahmedabad', 'Jaipur', '2025-07-28', '2025-07-20 14:00:00+00'),
(51, 'Flight', 'AirAsia', 'I5-801', 'Economy', '14D, 14E', 6000.00, 'Bengaluru', 'Udaipur', '2025-08-05', '2025-08-01 10:00:00+00'),
(52, 'Train', 'Tejas Express', '22119', 'CC', 'C2-10, C2-11', 2000.00, 'Ahmedabad', 'Mumbai', '2025-08-15', '2025-08-05 11:30:00+00'),
(53, 'Flight', 'Vistara', 'UK-901', 'Economy', '11A, 11B, 11C', 3000.00, 'Ahmedabad', 'Mumbai', '2025-08-20', '2025-08-10 14:00:00+00'),
(54, 'Bus', 'MSRTC Shivneri', 'MH-12-SN-4444', 'AC', 'Seat 5, 6', 2000.00, 'Pune', 'Goa', '2025-08-02', '2025-07-25 09:15:00+00'),
(55, 'Flight', 'Air India', 'AI-111', 'Economy', '18A, 18B', 2000.00, 'Bengaluru', 'Kochi', '2025-08-10', '2025-08-01 16:45:00+00'),
(56, 'Flight', 'IndiGo', '6E-222', 'Economy', '22A, 22B, 22C, 22D', 18000.00, 'Mumbai', 'Manali', '2025-08-25', '2025-08-15 14:00:00+00'),
(57, 'Train', 'Shatabdi', '12015', 'CC', 'B1-1', 800.00, 'Delhi', 'Agra', '2025-08-18', '2025-08-10 11:30:00+00'),
(58, 'Train', 'Gujarat Mail', '12902', 'CC', 'C1-10, C1-11, C1-12', 1500.00, 'Ahmedabad', 'Mumbai', '2025-09-05', '2025-09-01 10:00:00+00'),
(59, 'Flight', 'Air India', 'AI-333', 'Economy', '15A, 15B', 6000.00, 'Delhi', 'Goa', '2025-09-12', '2025-09-03 11:30:00+00'),
(60, 'Flight', 'IndiGo', '6E-444', 'Economy', '10C, 10D', 6000.00, 'Mumbai', 'Delhi', '2025-09-20', '2025-09-10 14:00:00+00'),
(61, 'Bus', 'Rajasthan Travels', 'RJ-01-RT-1111', 'AC', 'Seat 12, 13', 1000.00, 'Ahmedabad', 'Jaipur', '2025-09-01', '2025-08-25 09:15:00+00'),
(62, 'Train', 'Tejas Express', '22119', 'CC', 'C2-22, C2-23', 2000.00, 'Ahmedabad', 'Mumbai', '2025-09-15', '2025-09-08 16:45:00+00'),
(63, 'Flight', 'Vistara', 'UK-555', 'Economy', '12A, 12B, 12C', 3000.00, 'Ahmedabad', 'Mumbai', '2025-09-25', '2025-09-15 14:00:00+00'),
(64, 'Flight', 'Air India', 'AI-666', 'Economy', '18D, 18E', 6000.00, 'Mumbai', 'Udaipur', '2025-09-10', '2025-09-01 11:30:00+00');

-- 4. PAYMENTS (JULY - SEPTEMBER)
INSERT INTO public.payments_transactions (u_id, b_id, booking_type, payment_method, amount, tax, status, transaction_id, payer_name, payer_email, created_at) VALUES
('ui-143', 43, 'package', 'UPI', 38497.00, 1924.85, 'Success', 'TXN-JUL-001', 'Aamir Khan', 'aamir.k@example.com', '2025-07-01 10:00:00+00'),
('ui-144', 44, 'package', 'Credit Card', 68999.00, 3449.95, 'Success', 'TXN-JUL-002', 'Siddharth Malhotra', 'sid.m@example.com', '2025-07-05 11:30:00+00'),
('ui-145', 45, 'package', 'Net Banking', 85998.00, 4299.90, 'Success', 'TXN-JUL-003', 'Kiara Advani', 'kiara.a@example.com', '2025-07-01 09:15:00+00'),
('ui-146', 46, 'package', 'UPI', 42498.00, 2124.90, 'Success', 'TXN-JUL-004', 'Arjun Kapoor', 'arjun.k@example.com', '2025-07-08 14:00:00+00'),
('ui-147', 47, 'package', 'UPI', 85998.00, 4299.90, 'Success', 'TXN-JUL-005', 'Varun Dhawan', 'varun.d@example.com', '2025-07-15 16:45:00+00'),
('ui-148', 48, 'package', 'Credit Card', 35497.00, 1774.85, 'Success', 'TXN-JUL-006', 'Tiger Shroff', 'tiger.s@example.com', '2025-06-25 10:00:00+00'),
('ui-149', 49, 'package', 'UPI', 10299.00, 514.95, 'Success', 'TXN-JUL-007', 'Kartik Aaryan', 'kartik.a@example.com', '2025-07-05 11:30:00+00'),
('ui-150', 50, 'package', 'UPI', 30998.00, 1549.90, 'Success', 'TXN-JUL-008', 'Sara Ali Khan', 'sara.k@example.com', '2025-07-20 14:00:00+00'),
('ui-150', 51, 'package', 'UPI', 85998.00, 4299.90, 'Success', 'TXN-AUG-001', 'Ananya Panday', 'ananya.p@example.com', '2025-08-01 10:00:00+00'),
('ui-102', 52, 'package', 'Credit Card', 35998.00, 1799.90, 'Success', 'TXN-AUG-002', 'Janhvi Kapoor', 'janhvi.k@example.com', '2025-08-05 11:30:00+00'),
('ui-103', 53, 'package', 'Net Banking', 35497.00, 1774.85, 'Success', 'TXN-AUG-003', 'Shahrukh Khan', 'srk.k@example.com', '2025-08-10 14:00:00+00'),
('ui-104', 54, 'package', 'UPI', 42498.00, 2124.90, 'Success', 'TXN-AUG-004', 'Akshay Kumar', 'akshay.k@example.com', '2025-07-25 09:15:00+00'),
('ui-105', 55, 'package', 'UPI', 42498.00, 2124.90, 'Success', 'TXN-AUG-005', 'Ajay Devgn', 'ajay.d@example.com', '2025-08-01 16:45:00+00'),
('ui-106', 56, 'package', 'Credit Card', 204996.00, 10249.80, 'Success', 'TXN-AUG-006', 'Saif Ali Khan', 'saif.k@example.com', '2025-08-15 14:00:00+00'),
('ui-107', 57, 'package', 'UPI', 10299.00, 514.95, 'Success', 'TXN-AUG-007', 'Hema Malini', 'hema.m@example.com', '2025-08-10 11:30:00+00'),
('ui-108', 58, 'package', 'UPI', 45497.00, 2274.85, 'Success', 'TXN-SEP-001', 'Dharmendra Deol', 'dharmendra.d@example.com', '2025-09-01 10:00:00+00'),
('ui-109', 59, 'package', 'Credit Card', 105998.00, 5299.90, 'Success', 'TXN-SEP-002', 'Amitabh Bachchan', 'amitabh.b@example.com', '2025-09-03 11:30:00+00'),
('ui-110', 60, 'package', 'Net Banking', 85998.00, 4299.90, 'Success', 'TXN-SEP-003', 'Abhishek Bachchan', 'abhishek.b@example.com', '2025-09-10 14:00:00+00'),
('ui-111', 61, 'package', 'UPI', 30998.00, 1549.90, 'Success', 'TXN-SEP-004', 'Aradhya Bachchan', 'abhishek.b@example.com', '2025-08-25 09:15:00+00'),
('ui-112', 62, 'package', 'UPI', 35998.00, 1799.90, 'Success', 'TXN-SEP-005', 'Rishi Kapoor', 'rishi.k@example.com', '2025-09-08 16:45:00+00'),
('ui-113', 63, 'package', 'Credit Card', 35497.00, 1774.85, 'Success', 'TXN-SEP-006', 'Ranbir Kapoor', 'ranbir.k@example.com', '2025-09-15 14:00:00+00'),
('ui-114', 64, 'package', 'UPI', 85998.00, 4299.90, 'Success', 'TXN-SEP-007', 'Kareena Kapoor', 'kreena.k@example.com', '2025-09-01 11:30:00+00');

-- OCTOBER - DECEMBER 2025 (21 Bookings: 65-85)
INSERT INTO public.booking (b_id, u_id, p_id, h_id, s_date, e_date, amount, tax, total_amount, final_amount, booking_status, payment_status, number_of_adults, number_of_children, num_of_person, number_of_rooms, room_type, meal_plan, transport_type, description, day_wise_plan, created_at) VALUES
(65, 'ui-115', 57, 57, '2025-10-05', '2025-10-08', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹5,500
- Activities: ₹3,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-08-25 10:00:00+00'),
(66, 'ui-116', 81, 81, '2025-10-12', '2025-10-15', 30999.00, 1549.95, 32548.95, 32548.95, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Train', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,999
- Hotel (Taj Falaknuma Palace): ₹12,000
- Activities: ₹4,000
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,549', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-09-08 11:30:00+00'),
(67, 'ui-117', 9, 9, '2025-10-20', '2025-10-23', 18999.00, 949.95, 19948.95, 19948.95, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Heritage Suite', 'Continental Breakfast', 'Bus', 'Package: Delhi Heritage Discovery
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹11,999
- Hotel (The Imperial Hotel): ₹4,000
- Activities: ₹2,000
- Transport: ₹1,000
- GST (5%): ₹950
-------------------
₹ Grand Total: ₹19,949', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-09-15 14:00:00+00'),
(68, 'ui-118', 41, 41, '2025-10-01', '2025-10-04', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Flight', 'Package: Lion Safari Adventure
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Gir Jungle Lodge): ₹5,500
- Activities: ₹3,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-09-01 09:00:00+00'),
(69, 'ui-119', 17, 17, '2025-10-15', '2025-10-17', 9799.00, 489.95, 10288.95, 10288.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹800
- Transport: ₹500
- GST (5%): ₹490
-------------------
₹ Grand Total: ₹10,289', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-10-01 11:30:00+00'),
(70, 'ui-120', 25, 25, '2025-10-22', '2025-10-25', 24999.00, 1249.95, 26248.95, 26248.95, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Bus', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹12,999
- Hotel (Jai Mahal Palace): ₹9,000
- Activities: ₹2,000
- Transport: ₹1,000
- GST (5%): ₹1,250
-------------------
₹ Grand Total: ₹26,249', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-10-05 14:00:00+00'),
(71, 'ui-121', 33, 33, '2025-10-28', '2025-11-02', 115998.00, 5799.90, 121797.90, 121797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (The Oberoi Udaivilas): ₹40,000
- Activities: ₹12,000
- Transport: ₹8,000
- GST (5%): ₹5,800
-------------------
₹ Grand Total: ₹121,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-10-10 16:45:00+00'),
(72, 'ui-122', 73, 73, '2025-11-05', '2025-11-08', 35998.00, 1799.90, 37797.90, 37797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury AC Houseboat', 'Kerala Traditional Full Board', 'Flight', 'Package: Alleppey Houseboat Serenity
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,998
- Hotel (Spice Coast Houseboats): ₹15,000
- Activities: ₹2,000
- Transport: ₹5,000
- GST (5%): ₹1,800
-------------------
₹ Grand Total: ₹37,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-09-25 09:00:00+00'),
(73, 'ui-123', 97, 97, '2025-11-12', '2025-11-17', 204996.00, 10249.80, 215245.80, 215245.80, 'Confirmed', 'Paid', 3, 1, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Flight', 'Package: Manali Snow Adventure
Total Pax: 4 (3A, 1C)

💰 Price Summary:
- Base Price: ₹131,996
- Hotel (The Himalayan): ₹40,000
- Activities: ₹15,000
- Transport: ₹18,000
- GST (5%): ₹10,250
-------------------
₹ Grand Total: ₹215,246', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-10-10 10:30:00+00'),
(74, 'ui-124', 66, 66, '2025-11-20', '2025-11-24', 68999.00, 3449.95, 72448.95, 72448.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Mountain View Suite', 'Full Board', 'Flight', 'Package: Mussoorie Queen of Hills
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹24,999
- Hotel (JW Marriott Walnut Grove): ₹36,000
- Activities: ₹4,000
- Transport: ₹4,000
- GST (5%): ₹3,450
-------------------
₹ Grand Total: ₹72,449', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-10-15 14:00:00+00'),
(75, 'ui-125', 2, 2, '2025-11-01', '2025-11-06', 78998.00, 3949.90, 82947.90, 82947.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹34,999
- Hotel (The Leela Goa): ₹20,000
- Activities: ₹10,000
- Transport: ₹14,000
- GST (5%): ₹3,950
-------------------
₹ Grand Total: ₹82,948', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-10-20 11:00:00+00'),
(76, 'ui-126', 49, 49, '2025-11-15', '2025-11-18', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premium AC Tent', 'Full Board', 'Flight', 'Package: White Rann Salt Desert Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Rann Utsav Tent City): ₹15,000
- Activities: ₹5,000
- Transport: ₹4,000
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-11-01 16:00:00+00'),
(77, 'ui-127', 11, 11, '2025-11-22', '2025-11-26', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Flight', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (ITC Maurya): ₹20,000
- Activities: ₹4,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-11-03 12:00:00+00'),
(78, 'ui-128', 59, 59, '2025-11-28', '2025-12-02', 45497.00, 2274.85, 47771.85, 47771.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Executive Club Room', 'Breakfast & Dinner', 'Train', 'Package: Mumbai Heritage & Culture
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Fariyas Hotel Colaba): ₹18,000
- Activities: ₹2,000
- Transport: ₹1,500
- GST (5%): ₹2,275
-------------------
₹ Grand Total: ₹47,772', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-11-10 09:30:00+00'),
(79, 'ui-129', 17, 17, '2025-12-05', '2025-12-07', 10299.00, 514.95, 10813.95, 10813.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹800
- GST (5%): ₹515
-------------------
₹ Grand Total: ₹10,814', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-10-25 14:00:00+00'),
(80, 'ui-130', 74, 74, '2025-12-10', '2025-12-14', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Executive Suite', 'Breakfast & High Tea', 'Flight', 'Package: Munnar Tea Garden Escape
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹24,998
- Hotel (The Panoramic Getaway Munnar): ₹12,000
- Activities: ₹1,500
- Transport: ₹4,000
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-11-08 10:00:00+00'),
(81, 'ui-131', 1, 1, '2025-12-12', '2025-12-16', 32498.00, 1624.90, 34122.90, 34122.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Deluxe Room', 'Breakfast Included', 'Bus', 'Package: Goa Sun & Sand Holiday
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹21,998
- Hotel (Baga Beach Resort): ₹4,500
- Activities: ₹4,000
- Transport: ₹2,000
- GST (5%): ₹1,625
-------------------
₹ Grand Total: ₹34,123', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-11-15 11:30:00+00'),
(82, 'ui-132', 9, 9, '2025-12-20', '2025-12-23', 25998.00, 1299.90, 27297.90, 27297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Heritage Suite', 'Continental Breakfast', 'Train', 'Package: Delhi Heritage Discovery
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,998
- Hotel (The Imperial Hotel): ₹6,000
- Activities: ₹5,000
- Transport: ₹1,000
- GST (5%): ₹1,300
-------------------
₹ Grand Total: ₹27,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-11-20 14:00:00+00'),
(83, 'ui-133', 25, 25, '2025-12-22', '2025-12-25', 30998.00, 1549.90, 32547.90, 32547.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Bus', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹4,000
- Activities: ₹7,000
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-01 09:15:00+00'),
(84, 'ui-134', 81, 81, '2025-12-28', '2026-01-02', 55998.00, 2799.90, 58797.90, 58797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Flight', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹23,998
- Hotel (Taj Falaknuma Palace): ₹20,000
- Activities: ₹4,000
- Transport: ₹8,000
- GST (5%): ₹2,800
-------------------
₹ Grand Total: ₹58,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-02 16:45:00+00'),
(85, 'ui-135', 57, 57, '2025-12-25', '2025-12-28', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Flight', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹20,997
- Hotel (Hotel Marine Plaza): ₹6,500
- Activities: ₹5,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-01 14:00:00+00');

-- 2. TRAVELERS (OCTOBER - DECEMBER)
INSERT INTO public.travelers (b_id, full_name, gender, age, id_proof_type, id_proof_num, contact_phone, contact_email, created_at) VALUES
(65, 'Sushant Singh', 'Male', 34, 'Passport', 'P9876541', '9876543326', 'sushant@example.com', '2025-10-01 10:00:00+00'),
(65, 'Ankita Lokhande', 'Female', 32, 'Aadhar Card', '111122223334', '9876543327', 'ankita@example.com', '2025-10-01 10:00:00+00'),
(65, 'Mahesh Singh', 'Male', 10, 'Birth Certificate', 'BC-55551', '9876543326', 'sushant@example.com', '2025-10-01 10:00:00+00'),
(66, 'Mithun Chakraborty', 'Male', 71, 'Passport', 'P8765432', '9876543328', 'mithun@example.com', '2025-10-05 11:30:00+00'),
(67, 'Govinda Ahuja', 'Male', 57, 'Passport', 'P7654321', '9876543329', 'govinda@example.com', '2025-10-10 14:00:00+00'),
(67, 'Sunita Ahuja', 'Female', 52, 'Passport', 'P6543210', '9876543330', 'sunita@example.com', '2025-10-10 14:00:00+00'),
(68, 'Suniel Shetty', 'Male', 60, 'Passport', 'P5432109', '9876543331', 'suniel@example.com', '2025-09-25 09:00:00+00'),
(68, 'Mana Shetty', 'Female', 55, 'Passport', 'P4321098', '9876543332', 'mana@example.com', '2025-09-25 09:00:00+00'),
(68, 'Ahan Shetty', 'Male', 25, 'Passport', 'P3210987', '9876543331', 'suniel@example.com', '2025-09-25 09:00:00+00'),
(69, 'Bhumi Pednekar', 'Female', 32, 'Passport', 'P2109876', '9876543333', 'bhumi@example.com', '2025-10-10 11:30:00+00'),
(70, 'Rajkumar Hirani', 'Male', 58, 'Passport', 'P1098765', '9876543334', 'rajkumar@example.com', '2025-10-15 14:00:00+00'),
(70, 'Manjeet Hirani', 'Female', 55, 'Passport', 'P0987654', '9876543335', 'manjeet@example.com', '2025-10-15 14:00:00+00'),
(71, 'Karan Johar', 'Male', 49, 'Passport', 'P9876540', '9876543336', 'karan@example.com', '2025-10-20 16:45:00+00'),
(71, 'Hiroo Johar', 'Female', 78, 'Passport', 'P8765431', '9876543337', 'hiroo@example.com', '2025-10-20 16:45:00+00'),
(72, 'Rekha Ganesan', 'Female', 66, 'Passport', 'P7654322', '9876543338', 'rekha@example.com', '2025-11-01 09:00:00+00'),
(72, 'Farzana Ganesan', 'Female', 60, 'Passport', 'P6543211', '9876543339', 'farzana@example.com', '2025-11-01 09:00:00+00'),
(73, 'Javed Akhtar', 'Male', 76, 'Passport', 'P5432101', '9876543340', 'javed@example.com', '2025-11-03 10:30:00+00'),
(73, 'Shabana Azmi', 'Female', 70, 'Passport', 'P4321091', '9876543341', 'shabana@example.com', '2025-11-03 10:30:00+00'),
(73, 'Zoya Akhtar', 'Female', 48, 'Passport', 'P3210981', '9876543342', 'zoya@example.com', '2025-11-03 10:30:00+00'),
(73, 'Farhan Akhtar', 'Male', 47, 'Passport', 'P2109871', '9876543343', 'farhan@example.com', '2025-11-03 10:30:00+00'),
(74, 'Anupam Kher', 'Male', 66, 'Passport', 'P1098761', '9876543344', 'anupam@example.com', '2025-11-10 14:00:00+00'),
(75, 'Boman Irani', 'Male', 61, 'Passport', 'P0987651', '9876543345', 'boman@example.com', '2025-10-25 11:00:00+00'),
(75, 'Zenobia Irani', 'Female', 58, 'Passport', 'P9876544', '9876543346', 'zenobia@example.com', '2025-10-25 11:00:00+00'),
(76, 'Paresh Rawal', 'Male', 66, 'Passport', 'P8765433', '9876543347', 'paresh@example.com', '2025-11-08 16:00:00+00'),
(76, 'Swaroop Sampat', 'Female', 62, 'Passport', 'P7654323', '9876543348', 'swaroop@example.com', '2025-11-08 16:00:00+00'),
(77, 'Naseeruddin Shah', 'Male', 71, 'Passport', 'P6543212', '9876543349', 'naseer@example.com', '2025-11-15 12:00:00+00'),
(77, 'Ratna Pathak Shah', 'Female', 64, 'Passport', 'P5432102', '9876543350', 'ratna@example.com', '2025-11-15 12:00:00+00'),
(78, 'Pankaj Kapur', 'Male', 67, 'Passport', 'P4321092', '9876543351', 'pankaj@example.com', '2025-11-20 09:30:00+00'),
(78, 'Supriya Pathak', 'Female', 60, 'Passport', 'P3210982', '9876543352', 'supriya@example.com', '2025-11-20 09:30:00+00'),
(78, 'Sanah Kapur', 'Female', 28, 'Passport', 'P2109872', '9876543351', 'pankaj@example.com', '2025-11-20 09:30:00+00'),
(79, 'Tabu Hashmi', 'Female', 50, 'Passport', 'P1098762', '9876543353', 'tabu@example.com', '2025-12-01 14:00:00+00'),
(80, 'Juhi Chawla', 'Female', 53, 'Passport', 'P0987652', '9876543354', 'juhi@example.com', '2025-12-02 10:00:00+00'),
(80, 'Jay Mehta', 'Male', 60, 'Passport', 'P9876545', '9876543355', 'jay@example.com', '2025-12-02 10:00:00+00'),
(81, 'Madhuri Dixit', 'Female', 54, 'Passport', 'P8765434', '9876543356', 'madhuri@example.com', '2025-12-05 11:30:00+00'),
(81, 'Sriram Nene', 'Male', 55, 'Passport', 'P7654324', '9876543357', 'sriram@example.com', '2025-12-05 11:30:00+00'),
(82, 'Sridevi Kapoor', 'Female', 54, 'Passport', 'P6543213', '9876543358', 'sridevi@example.com', '2025-12-10 14:00:00+00'),
(82, 'Boney Kapoor', 'Male', 65, 'Passport', 'P5432103', '9876543359', 'boney@example.com', '2025-12-10 14:00:00+00'),
(83, 'Rishi Kapoor', 'Male', 67, 'Passport', 'P4321093', '9876543360', 'rishi@example.com', '2025-12-15 09:15:00+00'),
(83, 'Neetu Kapoor', 'Female', 62, 'Passport', 'P3210983', '9876543361', 'neetu@example.com', '2025-12-15 09:15:00+00'),
(84, 'Jeetendra Kapoor', 'Male', 79, 'Passport', 'P2109873', '9876543362', 'jeetendra@example.com', '2025-12-20 16:45:00+00'),
(84, 'Shobha Kapoor', 'Female', 75, 'Passport', 'P1098763', '9876543363', 'shobha@example.com', '2025-12-20 16:45:00+00'),
(85, 'Rakesh Roshan', 'Male', 72, 'Passport', 'P0987653', '9876543364', 'rakesh@example.com', '2025-12-15 14:00:00+00'),
(85, 'Pinky Roshan', 'Female', 68, 'Passport', 'P9876546', '9876543365', 'pinky@example.com', '2025-12-15 14:00:00+00'),
(85, 'Sunaina Roshan', 'Female', 49, 'Passport', 'P8765435', '9876543364', 'rakesh@example.com', '2025-12-15 14:00:00+00');

-- 3. TRANSPORT (OCTOBER - DECEMBER)
INSERT INTO public.transport (b_id, transport_type, transport_name, transport_number, travel_class, seat_numbers, price, departure_city, destination_city, departure_date, created_at) VALUES
(65, 'Flight', 'IndiGo', '6E-801', 'Economy', '10C, 10D, 10E', 3000.00, 'Ahmedabad', 'Mumbai', '2025-10-05', '2025-10-01 10:00:00+00'),
(66, 'Train', 'Tejas Express', '22119', 'CC', 'C3-22, C3-23', 1000.00, 'Mumbai', 'Hyderabad', '2025-10-12', '2025-10-05 11:30:00+00'),
(67, 'Bus', 'Shivner AC', 'MH-01-SN-6666', 'Volvo', 'Seat 1, 2', 1000.00, 'Pune', 'Delhi', '2025-10-20', '2025-10-10 14:00:00+00'),
(68, 'Flight', 'Vistara', 'UK-101', 'Economy', '15A, 15B, 15C', 3000.00, 'Mumbai', 'Sasan Gir', '2025-10-01', '2025-09-25 09:00:00+00'),
(69, 'Train', 'Shatabdi', '12002', 'CC', 'B1-12', 500.00, 'Delhi', 'Agra', '2025-10-15', '2025-10-10 11:30:00+00'),
(70, 'Bus', 'Rajasthan Travels', 'RJ-01-RT-8888', 'AC', 'L1, L2', 1000.00, 'Ahmedabad', 'Jaipur', '2025-10-22', '2025-10-15 14:00:00+00'),
(71, 'Flight', 'IndiGo', '6E-456', 'Economy', '18A, 18B', 8000.00, 'Delhi', 'Udaipur', '2025-10-28', '2025-10-20 16:45:00+00'),
(72, 'Flight', 'AirAsia', 'I5-222', 'Economy', '22E, 22F', 5000.00, 'Bengaluru', 'Kochi', '2025-11-05', '2025-11-01 09:00:00+00'),
(73, 'Flight', 'Vistara', 'UK-333', 'Premium Economy', '8A, 8B, 8C, 8D', 18000.00, 'Mumbai', 'Manali', '2025-11-12', '2025-11-03 10:30:00+00'),
(74, 'Flight', 'Air India', 'AI-444', 'Economy', '15F', 4000.00, 'Mumbai', 'Dehradun', '2025-11-20', '2025-11-10 14:00:00+00'),
(75, 'Flight', 'IndiGo', '6E-555', 'Economy', '10A, 10B', 14000.00, 'Delhi', 'Goa', '2025-11-01', '2025-10-25 11:00:00+00'),
(76, 'Flight', 'SpiceJet', 'SG-666', 'Economy', '12A, 12B', 4000.00, 'Mumbai', 'Bhuj', '2025-11-15', '2025-11-08 16:00:00+00'),
(77, 'Flight', 'IndiGo', '6E-777', 'Economy', '14A, 14B', 6000.00, 'Mumbai', 'Delhi', '2025-11-22', '2025-11-15 12:00:00+00'),
(78, 'Train', 'Tejas Express', '22119', 'CC', 'C3-1, C3-2, C3-3', 1500.00, 'Ahmedabad', 'Mumbai', '2025-11-28', '2025-11-20 09:30:00+00'),
(79, 'Train', 'Gatimaan Express', '12050', 'EC', 'E1-1', 800.00, 'Delhi', 'Agra', '2025-12-05', '2025-12-01 14:00:00+00'),
(80, 'Flight', 'Air India', 'AI-999', 'Economy', '11C, 11D', 4000.00, 'Bengaluru', 'Kochi', '2025-12-10', '2025-12-02 10:00:00+00'),
(81, 'Bus', 'MSRTC Shivneri', 'MH-12-SN-1111', 'Volvo AC', 'Seat 10, 11', 2000.00, 'Pune', 'Goa', '2025-12-12', '2025-12-05 11:30:00+00'),
(82, 'Train', 'Shatabdi', '12015', 'CC', 'B2-20, B2-21', 1000.00, 'Amritsar', 'Delhi', '2025-12-20', '2025-12-10 14:00:00+00'),
(83, 'Bus', 'Rajasthan Travels', 'RJ-01-RT-5555', 'AC', 'L15, L16', 1000.00, 'Ahmedabad', 'Jaipur', '2025-12-22', '2025-12-15 09:15:00+00'),
(84, 'Flight', 'Vistara', 'UK-001', 'Economy', '18E, 18F', 8000.00, 'Mumbai', 'Hyderabad', '2025-12-28', '2025-12-20 16:45:00+00'),
(85, 'Flight', 'IndiGo', '6E-123', 'Economy', '22D, 22E, 22F', 3000.00, 'Ahmedabad', 'Mumbai', '2025-12-25', '2025-12-15 14:00:00+00');

-- 4. PAYMENTS (OCTOBER - DECEMBER)
INSERT INTO public.payments_transactions (u_id, b_id, booking_type, payment_method, amount, tax, status, transaction_id, payer_name, payer_email, created_at) VALUES
('ui-115', 65, 'package', 'UPI', 35497.00, 1774.85, 'Success', 'TXN-OCT-001', 'Sushant Singh', 'sushant@example.com', '2025-10-01 10:00:00+00'),
('ui-116', 66, 'package', 'Credit Card', 30999.00, 1549.95, 'Success', 'TXN-OCT-002', 'Mithun Chakraborty', 'mithun@example.com', '2025-10-05 11:30:00+00'),
('ui-117', 67, 'package', 'Net Banking', 18999.00, 949.95, 'Success', 'TXN-OCT-003', 'Govinda Ahuja', 'govinda@example.com', '2025-10-10 14:00:00+00'),
('ui-118', 68, 'package', 'UPI', 35497.00, 1774.85, 'Success', 'TXN-OCT-004', 'Suniel Shetty', 'suniel@example.com', '2025-09-25 09:00:00+00'),
('ui-119', 69, 'package', 'UPI', 9799.00, 489.95, 'Success', 'TXN-OCT-005', 'Bhumi Pednekar', 'bhumi@example.com', '2025-10-10 11:30:00+00'),
('ui-120', 70, 'package', 'Credit Card', 24999.00, 1249.95, 'Success', 'TXN-OCT-006', 'Rajkumar Hirani', 'rajkumar@example.com', '2025-10-15 14:00:00+00'),
('ui-121', 71, 'package', 'UPI', 115998.00, 5799.90, 'Success', 'TXN-OCT-007', 'Karan Johar', 'karan@example.com', '2025-10-20 16:45:00+00'),
('ui-122', 72, 'package', 'UPI', 35998.00, 1799.90, 'Success', 'TXN-NOV-001', 'Rekha Ganesan', 'rekha@example.com', '2025-11-01 09:00:00+00'),
('ui-123', 73, 'package', 'Credit Card', 204996.00, 10249.80, 'Success', 'TXN-NOV-002', 'Javed Akhtar', 'javed@example.com', '2025-11-03 10:30:00+00'),
('ui-124', 74, 'package', 'Net Banking', 68999.00, 3449.95, 'Success', 'TXN-NOV-003', 'Anupam Kher', 'anupam@example.com', '2025-11-10 14:00:00+00'),
('ui-125', 75, 'package', 'UPI', 78998.00, 3949.90, 'Success', 'TXN-NOV-004', 'Boman Irani', 'boman@example.com', '2025-10-25 11:00:00+00'),
('ui-126', 76, 'package', 'UPI', 42498.00, 2124.90, 'Success', 'TXN-NOV-005', 'Paresh Rawal', 'paresh@example.com', '2025-11-08 16:00:00+00'),
('ui-127', 77, 'package', 'Credit Card', 85998.00, 4299.90, 'Success', 'TXN-NOV-006', 'Naseeruddin Shah', 'naseer@example.com', '2025-11-15 12:00:00+00'),
('ui-128', 78, 'package', 'UPI', 45497.00, 2274.85, 'Success', 'TXN-NOV-007', 'Pankaj Kapur', 'pankaj@example.com', '2025-11-20 09:30:00+00'),
('ui-129', 79, 'package', 'UPI', 10299.00, 514.95, 'Success', 'TXN-DEC-001', 'Tabu Hashmi', 'tabu@example.com', '2025-12-01 14:00:00+00'),
('ui-130', 80, 'package', 'Credit Card', 42498.00, 2124.90, 'Success', 'TXN-DEC-002', 'Juhi Chawla', 'juhi@example.com', '2025-12-02 10:00:00+00'),
('ui-131', 81, 'package', 'UPI', 32498.00, 1624.90, 'Success', 'TXN-DEC-003', 'Madhuri Dixit', 'madhuri@example.com', '2025-12-05 11:30:00+00'),
('ui-132', 82, 'package', 'Net Banking', 25998.00, 1299.90, 'Success', 'TXN-DEC-004', 'Sridevi Kapoor', 'sridevi@example.com', '2025-12-10 14:00:00+00'),
('ui-133', 83, 'package', 'UPI', 30998.00, 1549.90, 'Success', 'TXN-DEC-005', 'Rishi Kapoor', 'rishi@example.com', '2025-12-15 09:15:00+00'),
('ui-134', 84, 'package', 'UPI', 55998.00, 2799.90, 'Success', 'TXN-DEC-006', 'Jeetendra Kapoor', 'jeetendra@example.com', '2025-12-20 16:45:00+00'),
('ui-135', 85, 'package', 'Credit Card', 35497.00, 1774.85, 'Success', 'TXN-DEC-007', 'Rakesh Roshan', 'rakesh@example.com', '2025-12-15 14:00:00+00');

-- =========================================================================
-- 2026 BOOKING DATA (JANUARY - FEBRUARY)
-- =========================================================================

-- 1. BOOKINGS (JANUARY: 86-98, FEBRUARY: 99-110)
INSERT INTO public.booking (b_id, u_id, p_id, h_id, s_date, e_date, amount, tax, total_amount, final_amount, booking_status, payment_status, number_of_adults, number_of_children, num_of_person, number_of_rooms, room_type, meal_plan, transport_type, description, day_wise_plan, created_at) VALUES
(86, 'ui-136', 50, 50, '2026-01-10', '2026-01-15', 54998.00, 2749.90, 57747.90, 57747.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Tent', 'Full Board', 'Flight', 'Package: Kutch Desert Festival
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,999
- Hotel (Tent City): ₹25,000
- Activities: ₹3,000
- Transport: ₹8,000
- GST (5%): ₹2,750
-------------------
₹ Grand Total: ₹57,748', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-05 10:00:00+00'),
(87, 'ui-137', 25, 25, '2026-01-15', '2026-01-18', 30998.00, 1549.90, 32547.90, 32547.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Train', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹11,000
- Activities: ₹0
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-10 11:30:00+00'),
(88, 'ui-138', 97, 97, '2026-01-20', '2026-01-25', 184996.00, 9249.80, 194245.80, 194245.80, 'Confirmed', 'Paid', 2, 2, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Flight', 'Package: Manali Snow Adventure
Total Pax: 4 (2A, 2C)

💰 Price Summary:
- Base Price: ₹125,996
- Hotel (The Himalayan): ₹28,000
- Activities: ₹19,000
- Transport: ₹12,000
- GST (5%): ₹9,250
-------------------
₹ Grand Total: ₹194,246', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-15 14:00:00+00'),
(89, 'ui-139', 2, 2, '2026-01-05', '2026-01-10', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (The Leela Goa): ₹20,000
- Activities: ₹4,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-20 09:15:00+00'),
(90, 'ui-140', 57, 57, '2026-01-12', '2026-01-15', 30497.00, 1524.85, 32021.85, 32021.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Train', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹3,500
- Activities: ₹1,500
- Transport: ₹1,500
- GST (5%): ₹1,525
-------------------
₹ Grand Total: ₹32,022', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-15 16:45:00+00'),
(91, 'ui-141', 11, 11, '2026-01-25', '2026-01-30', 95998.00, 4799.90, 100797.90, 100797.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Flight', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹50,998
- Hotel (ITC Maurya): ₹30,000
- Activities: ₹5,000
- Transport: ₹10,000
- GST (5%): ₹4,800
-------------------
₹ Grand Total: ₹100,798', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-01 10:00:00+00'),
(92, 'ui-142', 74, 74, '2026-01-01', '2026-01-05', 48498.00, 2424.90, 50922.90, 50922.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Executive Suite', 'Breakfast & High Tea', 'Flight', 'Package: Munnar Tea Garden Escape
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹24,998
- Hotel (The Panoramic Getaway Munnar): ₹15,000
- Activities: ₹4,500
- Transport: ₹4,000
- GST (5%): ₹2,425
-------------------
₹ Grand Total: ₹50,923', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-05 09:30:00+00'),
(93, 'ui-143', 81, 81, '2026-01-12', '2026-01-15', 30999.00, 1549.95, 32548.95, 32548.95, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Train', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,999
- Hotel (Taj Falaknuma Palace): ₹12,000
- Activities: ₹4,000
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,549', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-10 11:30:00+00'),
(94, 'ui-144', 33, 33, '2026-01-20', '2026-01-23', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹38,998
- Hotel (The Oberoi Udaivilas): ₹30,000
- Activities: ₹11,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-01 14:00:00+00'),
(95, 'ui-145', 41, 41, '2026-01-28', '2026-01-31', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Bus', 'Package: Lion Safari Adventure
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Gir Jungle Lodge): ₹5,500
- Activities: ₹3,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-08 09:15:00+00'),
(96, 'ui-146', 50, 50, '2026-01-05', '2026-01-08', 54998.00, 2749.90, 57747.90, 57747.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Tent', 'Full Board', 'Flight', 'Package: Kutch Desert Festival
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,999
- Hotel (Tent City): ₹25,000
- Activities: ₹3,000
- Transport: ₹8,000
- GST (5%): ₹2,750
-------------------
₹ Grand Total: ₹57,748', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-15 16:45:00+00'),
(97, 'ui-147', 17, 17, '2026-01-15', '2026-01-17', 10299.00, 514.95, 10813.95, 10813.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹800
- GST (5%): ₹515
-------------------
₹ Grand Total: ₹10,814', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-12-25 11:30:00+00'),
(98, 'ui-148', 1, 1, '2026-01-22', '2026-01-25', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Deluxe Room', 'Breakfast Included', 'Bus', 'Package: Goa Sun & Sand Holiday
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹24,998
- Hotel (Baga Beach Resort): ₹13,500
- Activities: ₹2,000
- Transport: ₹2,000
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-05 14:00:00+00'),
(99, 'ui-149', 59, 59, '2026-02-10', '2026-02-15', 38497.00, 1924.85, 40421.85, 40421.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Executive Club Room', 'Breakfast & Dinner', 'Train', 'Package: Mumbai Heritage & Culture
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹18,999
- Hotel (Fariyas Hotel Colaba): ₹15,000
- Activities: ₹3,000
- Transport: ₹1,500
- GST (5%): ₹1,925
-------------------
₹ Grand Total: ₹40,422', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-10 10:00:00+00'),
(100, 'ui-150', 66, 66, '2026-02-14', '2026-02-17', 68999.00, 3449.95, 72448.95, 72448.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Mountain View Suite', 'Full Board', 'Flight', 'Package: Mussoorie Queen of Hills
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹24,999
- Hotel (JW Marriott Walnut Grove): ₹36,000
- Activities: ₹4,000
- Transport: ₹4,000
- GST (5%): ₹3,450
-------------------
₹ Grand Total: ₹72,449', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-20 11:30:00+00'),
(101, 'ui-101', 2, 2, '2026-02-05', '2026-02-10', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (The Leela Goa): ₹20,000
- Activities: ₹4,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-01 09:15:00+00'),
(102, 'ui-102', 49, 49, '2026-02-15', '2026-02-18', 42498.00, 2124.90, 44622.90, 44622.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premium AC Tent', 'Full Board', 'Flight', 'Package: White Rann Salt Desert Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹28,998
- Hotel (Rann Utsav Tent City): ₹11,000
- Activities: ₹0
- Transport: ₹2,500
- GST (5%): ₹2,125
-------------------
₹ Grand Total: ₹44,623', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-10 14:00:00+00'),
(103, 'ui-103', 11, 11, '2026-02-20', '2026-02-24', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Flight', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹50,998
- Hotel (ITC Maurya): ₹25,000
- Activities: ₹4,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-15 16:45:00+00'),
(104, 'ui-104', 41, 41, '2026-02-01', '2026-02-04', 35497.00, 1774.85, 37271.85, 37271.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Flight', 'Package: Lion Safari Adventure
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Gir Jungle Lodge): ₹5,500
- Activities: ₹3,000
- Transport: ₹3,000
- GST (5%): ₹1,775
-------------------
₹ Grand Total: ₹37,272', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-01 10:00:00+00'),
(105, 'ui-105', 17, 17, '2026-02-12', '2026-02-14', 10299.00, 514.95, 10813.95, 10813.95, 'Confirmed', 'Paid', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Train', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹800
- GST (5%): ₹515
-------------------
₹ Grand Total: ₹10,814', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-05 11:30:00+00'),
(106, 'ui-106', 25, 25, '2026-02-22', '2026-02-25', 30998.00, 1549.90, 32547.90, 32547.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Bus', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹11,000
- Activities: ₹0
- Transport: ₹1,000
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-01 14:00:00+00'),
(107, 'ui-107', 33, 33, '2026-02-25', '2026-02-28', 85998.00, 4299.90, 90297.90, 90297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Flight', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹38,998
- Hotel (The Oberoi Udaivilas): ₹30,000
- Activities: ₹11,000
- Transport: ₹6,000
- GST (5%): ₹4,300
-------------------
₹ Grand Total: ₹90,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-08 10:00:00+00'),
(108, 'ui-108', 59, 59, '2026-02-05', '2026-02-10', 45497.00, 2274.85, 47771.85, 47771.85, 'Confirmed', 'Paid', 3, 0, 3, 1, 'Executive Club Room', 'Breakfast & Dinner', 'Train', 'Package: Mumbai Heritage & Culture
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Fariyas Hotel Colaba): ₹18,000
- Activities: ₹2,000
- Transport: ₹1,500
- GST (5%): ₹2,275
-------------------
₹ Grand Total: ₹47,772', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-15 11:30:00+00'),
(109, 'ui-109', 2, 2, '2026-02-18', '2026-02-23', 105998.00, 5299.90, 111297.90, 111297.90, 'Confirmed', 'Paid', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Flight', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹64,998
- Hotel (The Leela Goa): ₹25,000
- Activities: ₹10,000
- Transport: ₹6,000
- GST (5%): ₹5,300
-------------------
₹ Grand Total: ₹111,298', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-01-25 14:00:00+00'),
(110, 'ui-110', 97, 97, '2026-02-22', '2026-02-27', 204996.00, 10249.80, 215245.80, 215245.80, 'Confirmed', 'Paid', 4, 0, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Flight', 'Package: Manali Snow Adventure
Total Pax: 4 (4A, 0C)

💰 Price Summary:
- Base Price: ₹131,996
- Hotel (The Himalayan): ₹40,000
- Activities: ₹15,000
- Transport: ₹18,000
- GST (5%): ₹10,250
-------------------
₹ Grand Total: ₹215,246', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-01 09:15:00+00');

-- 2. TRAVELERS (JANUARY - FEBRUARY)
INSERT INTO public.travelers (b_id, full_name, gender, age, id_proof_type, id_proof_num, contact_phone, contact_email, created_at) VALUES
(86, 'Aditya Roy', 'Male', 35, 'Passport', 'P0000101', '9876543366', 'adi.roy@example.com', '2026-01-01 10:00:00+00'),
(86, 'Shraddha Roy', 'Female', 32, 'Aadhar Card', '111122223335', '9876543367', 'shraddha@example.com', '2026-01-01 10:00:00+00'),
(87, 'Rajesh Koothrappali', 'Male', 38, 'Passport', 'P0000102', '9876543368', 'rajesh.k@example.com', '2026-01-05 11:30:00+00'),
(87, 'Anu Koothrappali', 'Female', 35, 'Passport', 'P0000103', '9876543369', 'anu.k@example.com', '2026-01-05 11:30:00+00'),
(88, 'Howard Wolowitz', 'Male', 36, 'Passport', 'P0000104', '9876543370', 'howard.w@example.com', '2026-01-10 14:00:00+00'),
(88, 'Bernadette Wolowitz', 'Female', 34, 'Passport', 'P0000105', '9876543371', 'bernadette@example.com', '2026-01-10 14:00:00+00'),
(88, 'Hallie Wolowitz', 'Female', 5, 'Birth Certificate', 'BC-12345', '9876543370', 'howard.w@example.com', '2026-01-10 14:00:00+00'),
(88, 'Neil Wolowitz', 'Male', 3, 'Birth Certificate', 'BC-12346', '9876543370', 'howard.w@example.com', '2026-01-10 14:00:00+00'),
(89, 'Leonard Hofstadter', 'Male', 38, 'Passport', 'P0000106', '9876543372', 'leonard.h@example.com', '2026-01-01 09:15:00+00'),
(89, 'Penny Hofstadter', 'Female', 35, 'Passport', 'P0000107', '9876543373', 'penny@example.com', '2026-01-01 09:15:00+00'),
(90, 'Sheldon Cooper', 'Male', 38, 'Passport', 'P0000108', '9876543374', 'sheldon.c@example.com', '2026-01-08 16:45:00+00'),
(90, 'Amy Farrah Fowler', 'Female', 38, 'Passport', 'P0000109', '9876543375', 'amy.f@example.com', '2026-01-08 16:45:00+00'),
(90, 'Stuart Bloom', 'Male', 40, 'Aadhar Card', '444455556667', '9876543376', 'stuart@example.com', '2026-01-08 16:45:00+00'),
(91, 'Priya Singh', 'Female', 31, 'Passport', 'P0000110', '9876543377', 'priya.s@example.com', '2026-01-15 10:00:00+00'),
(91, 'Vikram Singh', 'Male', 33, 'Passport', 'P0000111', '9876543378', 'vikram.s@example.com', '2026-01-15 10:00:00+00'),
(92, 'Meera Nair', 'Female', 28, 'Passport', 'P0000112', '9876543379', 'meera.n@example.com', '2025-12-25 09:30:00+00'),
(92, 'Rohan Nair', 'Male', 30, 'Passport', 'P0000113', '9876543380', 'rohan.n@example.com', '2025-12-25 09:30:00+00'),
(93, 'Kriti Joshi', 'Female', 29, 'Passport', 'P0000114', '9876543381', 'kriti.j@example.com', '2026-01-05 11:30:00+00'),
(93, 'Manav Joshi', 'Male', 32, 'Passport', 'P0000115', '9876543382', 'manav.j@example.com', '2026-01-05 11:30:00+00'),
(94, 'Ishaan Shah', 'Male', 33, 'Passport', 'P0000116', '9876543383', 'ishaan.s@example.com', '2026-01-10 14:00:00+00'),
(94, 'Ananya Shah', 'Female', 31, 'Passport', 'P0000117', '9876543384', 'ananya.s@example.com', '2026-01-10 14:00:00+00'),
(95, 'Kabir Malhotra', 'Male', 35, 'Passport', 'P0000118', '9876543385', 'kabir.m@example.com', '2026-01-20 09:15:00+00'),
(95, 'Tara Malhotra', 'Female', 32, 'Passport', 'P0000119', '9876543386', 'tara.m@example.com', '2026-01-20 09:15:00+00'),
(95, 'Zoya Malhotra', 'Female', 28, 'Passport', 'P0000120', '9876543387', 'zoya.m@example.com', '2026-01-20 09:15:00+00'),
(96, 'Siddharth Khanna', 'Male', 34, 'Passport', 'P0000121', '9876543388', 'sid.k@example.com', '2026-01-01 16:45:00+00'),
(96, 'Ritu Khanna', 'Female', 31, 'Passport', 'P0000122', '9876543389', 'ritu.k@example.com', '2026-01-01 16:45:00+00'),
(97, 'Manas Verma', 'Male', 29, 'Passport', 'P0000123', '9876543390', 'manas.v@example.com', '2026-01-10 11:30:00+00'),
(98, 'Neha Verma', 'Female', 27, 'Passport', 'P0000124', '9876543391', 'neha.v@example.com', '2026-01-15 14:00:00+00'),
(98, 'Amit Verma', 'Male', 31, 'Passport', 'P0000125', '9876543392', 'amit.v@example.com', '2026-01-15 14:00:00+00'),
(99, 'Varun Chopra', 'Male', 35, 'Passport', 'P0000126', '9876543393', 'varun.c@example.com', '2026-02-01 10:00:00+00'),
(99, 'Kiara Chopra', 'Female', 32, 'Passport', 'P0000127', '9876543394', 'kiara.c@example.com', '2026-02-01 10:00:00+00'),
(99, 'Kunal Chopra', 'Male', 10, 'Birth Certificate', 'BC-88888', '9876543393', 'varun.c@example.com', '2026-02-01 10:00:00+00'),
(100, 'Sameer Khan', 'Male', 36, 'Passport', 'P0000128', '9876543395', 'sameer.k@example.com', '2026-02-05 11:30:00+00'),
(101, 'Zoya Khan', 'Female', 33, 'Passport', 'P0000129', '9876543396', 'zoya.k@example.com', '2026-02-01 09:15:00+00'),
(101, 'Farhan Khan', 'Male', 35, 'Passport', 'P0000130', '9876543397', 'farhan.k@example.com', '2026-02-01 09:15:00+00'),
(102, 'Ishaan Advani', 'Male', 34, 'Passport', 'P0000131', '9876543398', 'ishaan.a@example.com', '2026-02-08 14:00:00+00'),
(102, 'Kiara Advani', 'Female', 32, 'Passport', 'P0000132', '9876543399', 'kiara.a@example.com', '2026-02-08 14:00:00+00'),
(103, 'Siddharth Malhotra', 'Male', 38, 'Passport', 'P0000133', '9876543400', 'sid.m@example.com', '2026-02-15 16:45:00+00'),
(103, 'Alia Bhatt', 'Female', 30, 'Passport', 'P0000134', '9876543401', 'alia.b@example.com', '2026-02-15 16:45:00+00'),
(104, 'Ranbir Kapoor', 'Male', 38, 'Passport', 'P0000135', '9876543402', 'ranbir.k@example.com', '2026-01-25 10:00:00+00'),
(104, 'Kareena Kapoor', 'Female', 40, 'Passport', 'P0000136', '9876543403', 'kareena.k@example.com', '2026-01-25 10:00:00+00'),
(104, 'Saif Ali Khan', 'Male', 50, 'Passport', 'P0000137', '9876543404', 'saif.k@example.com', '2026-01-25 10:00:00+00'),
(105, 'Boman Irani', 'Male', 61, 'Passport', 'P0000138', '9876543405', 'boman.i@example.com', '2026-02-05 11:30:00+00'),
(106, 'Paresh Rawal', 'Male', 66, 'Passport', 'P0000139', '9876543406', 'paresh.r@example.com', '2026-02-15 14:00:00+00'),
(106, 'Swaroop Sampat', 'Female', 62, 'Passport', 'P0000140', '9876543407', 'swaroop.s@example.com', '2026-02-15 14:00:00+00'),
(107, 'Akshay Kumar', 'Male', 53, 'Passport', 'P0000141', '9876543408', 'akshay.k@example.com', '2026-02-15 10:00:00+00'),
(107, 'Twinkle Khanna', 'Female', 47, 'Passport', 'P0000142', '9876543409', 'twinkle.k@example.com', '2026-02-15 10:00:00+00'),
(108, 'Ajay Devgn', 'Male', 52, 'Passport', 'P0000143', '9876543410', 'ajay.d@example.com', '2026-02-01 11:30:00+00'),
(108, 'Kajol Devgn', 'Female', 46, 'Passport', 'P0000144', '9876543411', 'kajol.d@example.com', '2026-02-01 11:30:00+00'),
(108, 'Nysa Devgn', 'Female', 18, 'Passport', 'P0000145', '9876543410', 'ajay.d@example.com', '2026-02-01 11:30:00+00'),
(109, 'Suniel Shetty', 'Male', 60, 'Passport', 'P0000146', '9876543412', 'suniel.s@example.com', '2026-02-10 14:00:00+00'),
(109, 'Mana Shetty', 'Female', 55, 'Passport', 'P0000147', '9876543413', 'mana.s@example.com', '2026-02-10 14:00:00+00'),
(110, 'Tiger Shroff', 'Male', 31, 'Passport', 'P0000148', '9876543414', 'tiger.s@example.com', '2026-02-15 09:15:00+00'),
(110, 'Disha Patani', 'Female', 29, 'Passport', 'P0000149', '9876543415', 'disha.p@example.com', '2026-02-15 09:15:00+00'),
(110, 'Jackie Shroff', 'Male', 62, 'Passport', 'P0000150', '9876543414', 'tiger.s@example.com', '2026-02-15 09:15:00+00'),
(110, 'Ayesha Shroff', 'Female', 60, 'Passport', 'P0000151', '9876543414', 'tiger.s@example.com', '2026-02-15 09:15:00+00');

-- 3. TRANSPORT (JANUARY - FEBRUARY)
INSERT INTO public.transport (b_id, transport_type, transport_name, transport_number, travel_class, seat_numbers, price, departure_city, destination_city, departure_date, created_at) VALUES
(86, 'Flight', 'IndiGo', '6E-901', 'Economy', '10A, 10B', 8000.00, 'Mumbai', 'Bhuj', '2026-01-10', '2026-01-01 10:00:00+00'),
(87, 'Train', 'Pink City Express', '12015', 'CC', 'C1-11, C1-12', 1000.00, 'Delhi', 'Jaipur', '2026-01-15', '2026-01-05 11:30:00+00'),
(88, 'Flight', 'Vistara', 'UK-201', 'Premium Economy', '8A, 8B, 8C, 8D', 12000.00, 'Mumbai', 'Manali', '2026-01-20', '2026-01-10 14:00:00+00'),
(89, 'Flight', 'Air India', 'AI-101', 'Economy', '15A, 15B', 6000.00, 'Delhi', 'Goa', '2026-01-05', '2026-01-01 09:15:00+00'),
(90, 'Train', 'Gujarat Mail', '12902', '3A', 'B2-22, B2-23, B2-24', 1500.00, 'Ahmedabad', 'Mumbai', '2026-01-12', '2026-01-08 16:45:00+00'),
(91, 'Flight', 'IndiGo', '6E-222', 'Economy', '12A, 12B', 10000.00, 'Mumbai', 'Delhi', '2026-01-25', '2026-01-15 10:00:00+00'),
(92, 'Flight', 'Air India', 'AI-333', 'Economy', '18D, 18E', 4000.00, 'Bengaluru', 'Kochi', '2026-01-01', '2025-12-25 09:30:00+00'),
(93, 'Train', 'Tejas Express', '22119', 'CC', 'C2-1, C2-2', 1000.00, 'Mumbai', 'Hyderabad', '2026-01-12', '2026-01-05 11:30:00+00'),
(94, 'Flight', 'AirAsia', 'I5-111', 'Economy', '22A, 22B', 6000.00, 'Bengaluru', 'Udaipur', '2026-01-20', '2026-01-10 14:00:00+00'),
(95, 'Bus', 'Gujarat Travels', 'GJ-01-GT-1111', 'AC', 'L1, L2, L3', 3000.00, 'Ahmedabad', 'Sasan Gir', '2026-01-28', '2026-01-20 09:15:00+00'),
(96, 'Flight', 'IndiGo', '6E-444', 'Economy', '10C, 10D', 8000.00, 'Ahmedabad', 'Bhuj', '2026-01-05', '2026-01-01 16:45:00+00'),
(97, 'Train', 'Gatimaan Express', '12050', 'EC', 'E1-10', 800.00, 'Delhi', 'Agra', '2026-01-15', '2026-01-10 11:30:00+00'),
(98, 'Bus', 'MSRTC Shivneri', 'MH-12-SN-2222', 'AC', 'Seat 10, 11', 2000.00, 'Pune', 'Goa', '2026-01-22', '2026-01-15 14:00:00+00'),
(99, 'Train', 'Tejas Express', '22119', 'CC', 'C4-1, C4-2, C4-3', 1500.00, 'Ahmedabad', 'Mumbai', '2026-02-10', '2026-02-01 10:00:00+00'),
(100, 'Flight', 'IndiGo', '6E-555', 'Economy', '11C', 4000.00, 'Mumbai', 'Dehradun', '2026-02-14', '2026-02-05 11:30:00+00'),
(101, 'Flight', 'Air India', 'AI-666', 'Economy', '14A, 14B', 6000.00, 'Delhi', 'Goa', '2026-02-05', '2026-02-01 09:15:00+00'),
(102, 'Flight', 'SpiceJet', 'SG-777', 'Economy', '15E, 15F', 2500.00, 'Mumbai', 'Bhuj', '2026-02-15', '2026-02-08 14:00:00+00'),
(103, 'Flight', 'Vistara', 'UK-888', 'Economy', '18B, 18C', 6000.00, 'Mumbai', 'Delhi', '2026-02-20', '2026-02-15 16:45:00+00'),
(104, 'Flight', 'IndiGo', '6E-101', 'Economy', '22A, 22B, 22C', 3000.00, 'Mumbai', 'Sasan Gir', '2026-02-01', '2026-01-25 10:00:00+00'),
(105, 'Train', 'Gatimaan Express', '12050', 'CC', 'C2-15', 800.00, 'Delhi', 'Agra', '2026-02-12', '2026-02-05 11:30:00+00'),
(106, 'Bus', 'Rajasthan Travels', 'RJ-01-RT-3333', 'AC', 'Seat 1, 2', 1000.00, 'Ahmedabad', 'Jaipur', '2026-02-22', '2026-02-15 14:00:00+00'),
(107, 'Flight', 'AirAsia', 'I5-222', 'Economy', '11D, 11E', 6000.00, 'Bengaluru', 'Udaipur', '2026-02-25', '2026-02-15 10:00:00+00'),
(108, 'Train', 'Tejas Express', '22119', 'CC', 'C3-30, C3-31, C3-32', 1500.00, 'Ahmedabad', 'Mumbai', '2026-02-05', '2026-02-01 11:30:00+00'),
(109, 'Flight', 'Vistara', 'UK-999', 'Economy', '15A, 15B', 6000.00, 'Delhi', 'Goa', '2026-02-18', '2026-02-10 14:00:00+00'),
(110, 'Flight', 'IndiGo', '6E-444', 'Economy', '22A, 22B, 22C, 22D', 18000.00, 'Mumbai', 'Manali', '2026-02-22', '2026-02-15 09:15:00+00');

-- 4. PAYMENTS (JANUARY - FEBRUARY)
INSERT INTO public.payments_transactions (u_id, b_id, booking_type, payment_method, amount, tax, status, transaction_id, payer_name, payer_email, created_at) VALUES
('ui-136', 86, 'package', 'UPI', 54998.00, 2749.90, 'Success', 'TXN-2026-JAN-001', 'Aditya Roy', 'adi.roy@example.com', '2026-01-01 10:00:00+00'),
('ui-137', 87, 'package', 'Credit Card', 30998.00, 1549.90, 'Success', 'TXN-2026-JAN-002', 'Rajesh Koothrappali', 'rajesh.k@example.com', '2026-01-05 11:30:00+00'),
('ui-138', 88, 'package', 'Net Banking', 184996.00, 9249.80, 'Success', 'TXN-2026-JAN-003', 'Howard Wolowitz', 'howard.w@example.com', '2026-01-10 14:00:00+00'),
('ui-139', 89, 'package', 'UPI', 85998.00, 4299.90, 'Success', 'TXN-2026-JAN-004', 'Leonard Hofstadter', 'leonard.h@example.com', '2026-01-01 09:15:00+00'),
('ui-140', 90, 'package', 'UPI', 30497.00, 1524.85, 'Success', 'TXN-2026-JAN-005', 'Sheldon Cooper', 'sheldon.c@example.com', '2026-01-08 16:45:00+00'),
('ui-141', 91, 'package', 'Credit Card', 95998.00, 4799.90, 'Success', 'TXN-2026-JAN-006', 'Priya Singh', 'priya.s@example.com', '2026-01-15 10:00:00+00'),
('ui-142', 92, 'package', 'UPI', 48498.00, 2424.90, 'Success', 'TXN-2026-JAN-007', 'Meera Nair', 'meera.n@example.com', '2025-12-25 09:30:00+00'),
('ui-143', 93, 'package', 'UPI', 30999.00, 1549.95, 'Success', 'TXN-2026-JAN-008', 'Kriti Joshi', 'kriti.j@example.com', '2026-01-05 11:30:00+00'),
('ui-144', 94, 'package', 'Net Banking', 85998.00, 4299.90, 'Success', 'TXN-2026-JAN-009', 'Ishaan Shah', 'ishaan.s@example.com', '2026-01-10 14:00:00+00'),
('ui-145', 95, 'package', 'UPI', 35497.00, 1774.85, 'Success', 'TXN-2026-JAN-010', 'Kabir Malhotra', 'kabir.m@example.com', '2026-01-20 09:15:00+00'),
('ui-146', 96, 'package', 'Credit Card', 54998.00, 2749.90, 'Success', 'TXN-2026-JAN-011', 'Siddharth Khanna', 'sid.k@example.com', '2026-01-01 16:45:00+00'),
('ui-147', 97, 'package', 'UPI', 10299.00, 514.95, 'Success', 'TXN-2026-JAN-012', 'Manas Verma', 'manas.v@example.com', '2026-01-10 11:30:00+00'),
('ui-148', 98, 'package', 'UPI', 42498.00, 2124.90, 'Success', 'TXN-2026-JAN-013', 'Neha Verma', 'neha.v@example.com', '2026-01-15 14:00:00+00'),
('ui-149', 99, 'package', 'UPI', 38497.00, 1924.85, 'Success', 'TXN-2026-FEB-001', 'Varun Chopra', 'varun.c@example.com', '2026-02-01 10:00:00+00'),
('ui-150', 100, 'package', 'Credit Card', 68999.00, 3449.95, 'Success', 'TXN-2026-FEB-002', 'Sameer Khan', 'sameer.k@example.com', '2026-02-05 11:30:00+00'),
('ui-101', 101, 'package', 'Net Banking', 85998.00, 4299.90, 'Success', 'TXN-2026-FEB-003', 'Zoya Khan', 'zoya.k@example.com', '2026-02-01 09:15:00+00'),
('ui-102', 102, 'package', 'UPI', 42498.00, 2124.90, 'Success', 'TXN-2026-FEB-004', 'Ishaan Advani', 'ishaan.a@example.com', '2026-02-08 14:00:00+00'),
('ui-103', 103, 'package', 'UPI', 85998.00, 4299.90, 'Success', 'TXN-2026-FEB-005', 'Siddharth Malhotra', 'sid.m@example.com', '2026-02-15 16:45:00+00'),
('ui-104', 104, 'package', 'Credit Card', 35497.00, 1774.85, 'Success', 'TXN-2026-FEB-006', 'Ranbir Kapoor', 'ranbir.k@example.com', '2026-01-25 10:00:00+00'),
('ui-105', 105, 'package', 'UPI', 10299.00, 514.95, 'Success', 'TXN-2026-FEB-007', 'Boman Irani', 'boman.i@example.com', '2026-02-05 11:30:00+00'),
('ui-106', 106, 'package', 'UPI', 30998.00, 1549.90, 'Success', 'TXN-2026-FEB-008', 'Paresh Rawal', 'paresh.r@example.com', '2026-02-15 14:00:00+00'),
('ui-107', 107, 'package', 'Net Banking', 85998.00, 4299.90, 'Success', 'TXN-2026-FEB-009', 'Akshay Kumar', 'akshay.k@example.com', '2026-02-15 10:00:00+00'),
('ui-110', 108, 'package', 'UPI', 45497.00, 2274.85, 'Success', 'TXN-2026-FEB-010', 'Ajay Devgn', 'ajay.d@example.com', '2026-02-01 11:30:00+00'),
('ui-109', 109, 'package', 'Credit Card', 105998.00, 5299.90, 'Success', 'TXN-2026-FEB-011', 'Suniel Shetty', 'suniel.s@example.com', '2026-02-10 14:00:00+00'),
('ui-110', 110, 'package', 'UPI', 204996.00, 10249.80, 'Success', 'TXN-2026-FEB-012', 'Tiger Shroff', 'tiger.s@example.com', '2026-02-15 09:15:00+00');

-- MARCH - APRIL 2026 (25 Bookings: 111-135)
INSERT INTO public.booking (b_id, u_id, p_id, h_id, s_date, e_date, amount, tax, total_amount, final_amount, booking_status, payment_status, number_of_adults, number_of_children, num_of_person, number_of_rooms, room_type, meal_plan, transport_type, description, day_wise_plan, created_at) VALUES
(111, 'ui-111', 1, 1, '2026-03-05', '2026-03-10', 30498.00, 1524.90, 32022.90, 32022.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Deluxe Room', 'Breakfast Included', 'Self Arranged', 'Package: Goa Sun & Sand Holiday
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹21,998
- Hotel (Baga Beach Resort): ₹4,500
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,525
-------------------
₹ Grand Total: ₹32,023', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-05 10:00:00+00'),
(112, 'ui-112', 9, 9, '2026-03-12', '2026-03-15', 24998.00, 1249.90, 26247.90, 26247.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Heritage Suite', 'Continental Breakfast', 'Self Arranged', 'Package: Delhi Heritage Discovery
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,998
- Hotel (The Imperial Hotel): ₹6,000
- Activities: ₹5,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,250
-------------------
₹ Grand Total: ₹26,248', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-15 11:30:00+00'),
(113, 'ui-113', 17, 17, '2026-03-20', '2026-03-22', 9499.00, 474.95, 9973.95, 9973.95, 'Pending', 'Pending', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Self Arranged', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹475
-------------------
₹ Grand Total: ₹9,974', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-15 14:00:00+00'),
(114, 'ui-114', 25, 25, '2026-03-22', '2026-03-25', 29998.00, 1499.90, 31497.90, 31497.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Self Arranged', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹4,000
- Activities: ₹7,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,500
-------------------
₹ Grand Total: ₹31,498', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-01 09:15:00+00'),
(115, 'ui-115', 33, 33, '2026-03-28', '2026-04-02', 79998.00, 3999.90, 83997.90, 83997.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Self Arranged', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹38,998
- Hotel (The Oberoi Udaivilas): ₹30,000
- Activities: ₹11,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹4,000
-------------------
₹ Grand Total: ₹83,998', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-10 16:45:00+00'),
(116, 'ui-116', 41, 41, '2026-03-01', '2026-03-04', 32497.00, 1624.85, 34121.85, 34121.85, 'Pending', 'Pending', 3, 0, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Self Arranged', 'Package: Lion Safari Adventure
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Gir Jungle Lodge): ₹5,500
- Activities: ₹3,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,625
-------------------
₹ Grand Total: ₹34,122', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-15 10:00:00+00'),
(117, 'ui-117', 50, 50, '2026-03-10', '2026-03-13', 46998.00, 2349.90, 49347.90, 49347.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Luxury Tent', 'Full Board', 'Self Arranged', 'Package: Kutch Desert Festival
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,999
- Hotel (Tent City): ₹25,000
- Activities: ₹3,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹2,350
-------------------
₹ Grand Total: ₹49,348', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-01 11:30:00+00'),
(118, 'ui-118', 57, 57, '2026-03-15', '2026-03-18', 32497.00, 1624.85, 34121.85, 34121.85, 'Pending', 'Pending', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Self Arranged', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹5,500
- Activities: ₹3,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,625
-------------------
₹ Grand Total: ₹34,122', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-05 14:00:00+00'),
(119, 'ui-119', 66, 66, '2026-03-25', '2026-03-29', 64999.00, 3249.95, 68248.95, 68248.95, 'Pending', 'Pending', 1, 0, 1, 1, 'Mountain View Suite', 'Full Board', 'Self Arranged', 'Package: Mussoorie Queen of Hills
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹24,999
- Hotel (JW Marriott Walnut Grove): ₹36,000
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹3,250
-------------------
₹ Grand Total: ₹68,249', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-10 16:45:00+00'),
(120, 'ui-120', 73, 73, '2026-03-05', '2026-03-08', 30998.00, 1549.90, 32547.90, 32547.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Luxury AC Houseboat', 'Kerala Traditional Full Board', 'Self Arranged', 'Package: Alleppey Houseboat Serenity
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,998
- Hotel (Spice Coast Houseboats): ₹15,000
- Activities: ₹2,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,550
-------------------
₹ Grand Total: ₹32,548', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-15 09:15:00+00'),
(121, 'ui-121', 81, 81, '2026-03-12', '2026-03-15', 29999.00, 1499.95, 31498.95, 31498.95, 'Pending', 'Pending', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Self Arranged', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,999
- Hotel (Taj Falaknuma Palace): ₹12,000
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,500
-------------------
₹ Grand Total: ₹31,499', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-20 11:30:00+00'),
(122, 'ui-122', 97, 97, '2026-03-20', '2026-03-25', 186996.00, 9349.80, 196345.80, 196345.80, 'Pending', 'Pending', 4, 0, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Self Arranged', 'Package: Manali Snow Adventure
Total Pax: 4 (4A, 0C)

💰 Price Summary:
- Base Price: ₹131,996
- Hotel (The Himalayan): ₹40,000
- Activities: ₹15,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹9,350
-------------------
₹ Grand Total: ₹196,346', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-02-20 14:00:00+00'),
(123, 'ui-123', 2, 2, '2026-03-28', '2026-04-02', 79998.00, 3999.90, 83997.90, 83997.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Self Arranged', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (The Leela Goa): ₹20,000
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹4,000
-------------------
₹ Grand Total: ₹83,998', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-01 09:15:00+00'),
(124, 'ui-124', 11, 11, '2026-04-05', '2026-04-09', 79998.00, 3999.90, 83997.90, 83997.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Luxury Executive Room', 'Breakfast & Lunch', 'Self Arranged', 'Package: Delhi Capital Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹50,998
- Hotel (ITC Maurya): ₹25,000
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹4,000
-------------------
₹ Grand Total: ₹83,998', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-08 10:00:00+00'),
(125, 'ui-125', 17, 17, '2026-04-12', '2026-04-14', 9499.00, 474.95, 9973.95, 9973.95, 'Pending', 'Pending', 1, 0, 1, 1, 'Standard Front View', 'Breakfast Included', 'Self Arranged', 'Package: Taj Mahal Sunrise Experience
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹4,999
- Hotel (Hotel Taj Resorts): ₹3,500
- Activities: ₹1,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹475
-------------------
₹ Grand Total: ₹9,974', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-15 11:30:00+00'),
(126, 'ui-126', 25, 25, '2026-04-15', '2026-04-18', 29998.00, 1499.90, 31497.90, 31497.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Luxury Room', 'Breakfast Included', 'Self Arranged', 'Package: Jaipur Royal Heritage
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹18,998
- Hotel (Jai Mahal Palace): ₹11,000
- Activities: ₹0
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,500
-------------------
₹ Grand Total: ₹31,498', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-01 14:00:00+00'),
(127, 'ui-127', 33, 33, '2026-04-20', '2026-04-23', 79998.00, 3999.90, 83997.90, 83997.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Premier Lake View', 'Breakfast Included', 'Self Arranged', 'Package: Udaipur Lakeside Romance
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹38,998
- Hotel (The Oberoi Udaivilas): ₹30,000
- Activities: ₹11,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹4,000
-------------------
₹ Grand Total: ₹83,998', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-05 09:15:00+00'),
(128, 'ui-128', 41, 41, '2026-04-01', '2026-04-04', 32497.00, 1624.85, 34121.85, 34121.85, 'Pending', 'Pending', 3, 0, 3, 1, 'Cottage Room', 'Breakfast & Dinner', 'Self Arranged', 'Package: Lion Safari Adventure
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Gir Jungle Lodge): ₹5,500
- Activities: ₹3,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,625
-------------------
₹ Grand Total: ₹34,122', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-10 10:00:00+00'),
(129, 'ui-129', 49, 49, '2026-04-10', '2026-04-13', 39998.00, 1999.90, 41997.90, 41997.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Premium AC Tent', 'Full Board', 'Self Arranged', 'Package: White Rann Salt Desert Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹28,998
- Hotel (Rann Utsav Tent City): ₹11,000
- Activities: ₹0
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹2,000
-------------------
₹ Grand Total: ₹41,998', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-20 11:30:00+00'),
(130, 'ui-130', 57, 57, '2026-04-15', '2026-04-18', 32497.00, 1624.85, 34121.85, 34121.85, 'Pending', 'Pending', 3, 0, 3, 1, 'Sea View Room', 'Breakfast Included', 'Self Arranged', 'Package: Mumbai City of Dreams Tour
Total Pax: 3 (3A, 0C)

💰 Price Summary:
- Base Price: ₹23,997
- Hotel (Hotel Marine Plaza): ₹5,500
- Activities: ₹3,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,625
-------------------
₹ Grand Total: ₹34,122', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-04-01 14:00:00+00'),
(131, 'ui-131', 66, 66, '2026-04-20', '2026-04-24', 64999.00, 3249.95, 68248.95, 68248.95, 'Pending', 'Pending', 1, 0, 1, 1, 'Mountain View Suite', 'Full Board', 'Self Arranged', 'Package: Mussoorie Queen of Hills
Total Pax: 1 (1A, 0C)

💰 Price Summary:
- Base Price: ₹24,999
- Hotel (JW Marriott Walnut Grove): ₹36,000
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹3,250
-------------------
₹ Grand Total: ₹68,249', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-04-05 16:45:00+00'),
(132, 'ui-132', 74, 74, '2026-04-05', '2026-04-09', 38498.00, 1924.90, 40422.90, 40422.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Executive Suite', 'Breakfast & High Tea', 'Self Arranged', 'Package: Munnar Tea Garden Escape
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹24,998
- Hotel (The Panoramic Getaway Munnar): ₹12,000
- Activities: ₹1,500
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,925
-------------------
₹ Grand Total: ₹40,423', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-04-10 09:15:00+00'),
(133, 'ui-133', 81, 81, '2026-04-12', '2026-04-15', 29999.00, 1499.95, 31498.95, 31498.95, 'Pending', 'Pending', 2, 0, 2, 1, 'Palace Suite', 'Royal Nizam Dining', 'Self Arranged', 'Package: Royal Nizami Heritage Tour
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹13,999
- Hotel (Taj Falaknuma Palace): ₹12,000
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹1,500
-------------------
₹ Grand Total: ₹31,499', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-04-15 11:30:00+00'),
(134, 'ui-134', 97, 97, '2026-04-20', '2026-04-25', 186996.00, 9349.80, 196345.80, 196345.80, 'Pending', 'Pending', 4, 0, 4, 1, 'Deluxe Castle Room', 'Himalayan Breakfast Feast', 'Self Arranged', 'Package: Manali Snow Adventure
Total Pax: 4 (4A, 0C)

💰 Price Summary:
- Base Price: ₹131,996
- Hotel (The Himalayan): ₹40,000
- Activities: ₹15,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹9,350
-------------------
₹ Grand Total: ₹196,346', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2026-03-25 14:00:00+00'),
(135, 'ui-135', 2, 2, '2026-04-25', '2026-04-30', 79998.00, 3999.90, 83997.90, 83997.90, 'Pending', 'Pending', 2, 0, 2, 1, 'Ocean View Suite', 'All Inclusive', 'Self Arranged', 'Package: Goa Romantic Honeymoon
Total Pax: 2 (2A, 0C)

💰 Price Summary:
- Base Price: ₹55,998
- Hotel (The Leela Goa): ₹20,000
- Activities: ₹4,000
- Transport: ₹0 (Self Arranged)
- GST (5%): ₹4,000
-------------------
₹ Grand Total: ₹83,998', '{"Day 1": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Basilica of Bom Jesus", "price": "0"}, "visits": ["Basilica of Bom Jesus"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 2": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Dudhsagar Trek", "price": "1500"}, "activities": ["Dudhsagar Trek"], "daily_estimated_cost": 1500}, "Day 3": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Fort Aguada", "price": "0"}, "visits": ["Fort Aguada"], "activity": null, "activities": [], "daily_estimated_cost": 0}, "Day 4": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 5": {"notes": "nooooooooooooooooo", "place": {"id": "undefined", "name": "Calangute Beach", "price": "0"}, "visits": ["Calangute Beach"], "activity": {"id": "undefined", "name": "Scuba Diving", "price": "2500"}, "activities": ["Scuba Diving"], "daily_estimated_cost": 2500}, "Day 6": {"notes": "nooooooooooooooooo", "place": null, "visits": [], "activity": null, "activities": [], "daily_estimated_cost": 0}}', '2025-01-01 09:15:00+00');

-- 2. TRAVELERS (MARCH - APRIL)
INSERT INTO public.travelers (b_id, full_name, gender, age, id_proof_type, id_proof_num, contact_phone, contact_email, created_at) VALUES
(111, 'Ranveer Singh', 'Male', 36, 'Passport', 'P0000201', '9876543416', 'ranveer@example.com', '2026-03-01 10:00:00+00'),
(111, 'Deepika Padukone', 'Female', 35, 'Passport', 'P0000202', '9876543417', 'deepika@example.com', '2026-03-01 10:00:00+00'),
(112, 'Shah Rukh Khan', 'Male', 55, 'Passport', 'P0000203', '9876543418', 'srk@example.com', '2026-03-05 11:30:00+00'),
(112, 'Gauri Khan', 'Female', 50, 'Passport', 'P0000204', '9876543419', 'gauri@example.com', '2026-03-05 11:30:00+00'),
(113, 'Aamir Khan', 'Male', 56, 'Passport', 'P0000205', '9876543420', 'aamir@example.com', '2026-03-10 14:00:00+00'),
(114, 'Salman Khan', 'Male', 55, 'Passport', 'P0000206', '9876543421', 'salman@example.com', '2026-03-15 09:15:00+00'),
(114, 'Shera Khan', 'Male', 50, 'Passport', 'P0000207', '9876543422', 'shera@example.com', '2026-03-15 09:15:00+00'),
(115, 'Hrithik Roshan', 'Male', 47, 'Passport', 'P0000208', '9876543423', 'hrithik@example.com', '2026-03-20 16:45:00+00'),
(115, 'Saba Azad', 'Female', 36, 'Passport', 'P0000209', '9876543424', 'saba@example.com', '2026-03-20 16:45:00+00'),
(116, 'Katrina Kaif', 'Female', 38, 'Passport', 'P0000210', '9876543425', 'katrina@example.com', '2026-02-20 10:00:00+00'),
(116, 'Vicky Kaushal', 'Male', 33, 'Passport', 'P0000211', '9876543426', 'vicky@example.com', '2026-02-20 10:00:00+00'),
(116, 'Sunny Kaushal', 'Male', 31, 'Passport', 'P0000212', '9876543425', 'katrina@example.com', '2026-02-20 10:00:00+00'),
(117, 'Ranbir Kapoor', 'Male', 38, 'Passport', 'P0000213', '9876543427', 'ranbir@example.com', '2026-03-01 11:30:00+00'),
(117, 'Alia Bhatt', 'Female', 28, 'Passport', 'P0000214', '9876543428', 'alia@example.com', '2026-03-01 11:30:00+00'),
(118, 'Kareena Kapoor', 'Female', 40, 'Passport', 'P0000215', '9876543429', 'kareena@example.com', '2026-03-08 14:00:00+00'),
(118, 'Saif Ali Khan', 'Male', 50, 'Passport', 'P0000216', '9876543430', 'saif@example.com', '2026-03-08 14:00:00+00'),
(118, 'Taimur Ali Khan', 'Male', 5, 'Birth Certificate', 'BC-99999', '9876543429', 'kareena@example.com', '2026-03-08 14:00:00+00'),
(119, 'Shahrukh Khan', 'Male', 55, 'Passport', 'P0000217', '9876543431', 'srk2@example.com', '2026-03-15 16:45:00+00'),
(120, 'Amitabh Bachchan', 'Male', 78, 'Passport', 'P0000218', '9876543432', 'amitabh@example.com', '2026-03-01 09:15:00+00'),
(120, 'Jaya Bachchan', 'Female', 73, 'Passport', 'P0000219', '9876543433', 'jaya@example.com', '2026-03-01 09:15:00+00'),
(121, 'Abhishek Bachchan', 'Male', 45, 'Passport', 'P0000220', '9876543434', 'abhishek@example.com', '2026-03-05 11:30:00+00'),
(121, 'Aishwarya Rai', 'Female', 47, 'Passport', 'P0000221', '9876543435', 'aishwarya@example.com', '2026-03-05 11:30:00+00'),
(122, 'Varun Dhawan', 'Male', 34, 'Passport', 'P0000222', '9876543436', 'varun@example.com', '2026-03-10 14:00:00+00'),
(122, 'Natasha Dalal', 'Female', 32, 'Passport', 'P0000223', '9876543437', 'natasha@example.com', '2026-03-10 14:00:00+00'),
(122, 'David Dhawan', 'Male', 65, 'Passport', 'P0000224', '9876543436', 'varun@example.com', '2026-03-10 14:00:00+00'),
(122, 'Karuna Dhawan', 'Female', 60, 'Passport', 'P0000225', '9876543436', 'varun@example.com', '2026-03-10 14:00:00+00'),
(123, 'Arjun Kapoor', 'Male', 36, 'Passport', 'P0000226', '9876543438', 'arjun@example.com', '2026-03-20 09:15:00+00'),
(123, 'Malaika Arora', 'Female', 48, 'Passport', 'P0000227', '9876543439', 'malaika@example.com', '2026-03-20 09:15:00+00'),
(124, 'Tiger Shroff', 'Male', 31, 'Passport', 'P0000228', '9876543440', 'tiger@example.com', '2026-04-01 10:00:00+00'),
(124, 'Disha Patani', 'Female', 29, 'Passport', 'P0000229', '9876543441', 'disha@example.com', '2026-04-01 10:00:00+00'),
(125, 'Ayushmann Khurrana', 'Male', 37, 'Passport', 'P0000230', '9876543442', 'ayushmann@example.com', '2026-04-05 11:30:00+00'),
(126, 'Rajkummar Rao', 'Male', 37, 'Passport', 'P0000231', '9876543443', 'rajkummar@example.com', '2026-04-10 14:00:00+00'),
(126, 'Patralekha Paul', 'Female', 32, 'Passport', 'P0000232', '9876543444', 'patralekha@example.com', '2026-04-10 14:00:00+00'),
(127, 'Kartik Aaryan', 'Male', 31, 'Passport', 'P0000233', '9876543445', 'kartik@example.com', '2026-04-15 09:15:00+00'),
(127, 'Sara Ali Khan', 'Female', 26, 'Passport', 'P0000234', '9876543446', 'sara@example.com', '2026-04-15 09:15:00+00'),
(128, 'Janhvi Kapoor', 'Female', 24, 'Passport', 'P0000235', '9876543447', 'janhvi@example.com', '2026-03-25 10:00:00+00'),
(128, 'Ishaan Khatter', 'Male', 26, 'Passport', 'P0000236', '9876543448', 'ishaan@example.com', '2026-03-25 10:00:00+00'),
(128, 'Ananya Panday', 'Female', 23, 'Passport', 'P0000237', '9876543449', 'ananya@example.com', '2026-03-25 10:00:00+00'),
(129, 'Pankaj Tripathi', 'Male', 45, 'Passport', 'P0000238', '9876543450', 'pankaj@example.com', '2026-04-01 11:30:00+00'),
(129, 'Mridula Tripathi', 'Female', 42, 'Passport', 'P0000239', '9876543451', 'mridula@example.com', '2026-04-01 11:30:00+00'),
(130, 'Manoj Bajpayee', 'Male', 52, 'Passport', 'P0000240', '9876543452', 'manoj@example.com', '2026-04-05 14:00:00+00'),
(130, 'Shabana Raza', 'Female', 46, 'Passport', 'P0000241', '9876543453', 'shabana@example.com', '2026-04-05 14:00:00+00'),
(130, 'Avantika Bajpayee', 'Female', 15, 'Passport', 'P0000242', '9876543452', 'manoj@example.com', '2026-04-05 14:00:00+00'),
(131, 'Nawazuddin Siddiqui', 'Male', 47, 'Passport', 'P0000243', '9876543454', 'nawaz@example.com', '2026-04-10 16:45:00+00'),
(132, 'Irfan Khan', 'Male', 54, 'Passport', 'P0000244', '9876543455', 'irfan@example.com', '2026-04-01 09:15:00+00'),
(132, 'Sutapa Sikdar', 'Female', 50, 'Passport', 'P0000245', '9876543456', 'sutapa@example.com', '2026-04-01 09:15:00+00'),
(133, 'Riteish Deshmukh', 'Male', 42, 'Passport', 'P0000246', '9876543457', 'riteish@example.com', '2026-04-05 11:30:00+00'),
(133, 'Genelia D Souza', 'Female', 34, 'Passport', 'P0000247', '9876543458', 'genelia@example.com', '2026-04-05 11:30:00+00'),
(134, 'Sushant Singh Rajput', 'Male', 34, 'Passport', 'P0000248', '9876543459', 'ssr@example.com', '2026-04-10 14:00:00+00'),
(134, 'Ankita Lokhande', 'Female', 36, 'Passport', 'P0000249', '9876543460', 'ankita@example.com', '2026-04-10 14:00:00+00'),
(134, 'Kriti Sanon', 'Female', 31, 'Passport', 'P0000250', '9876543461', 'kriti@example.com', '2026-04-10 14:00:00+00'),
(134, 'Shraddha Kapoor', 'Female', 34, 'Passport', 'P0000251', '9876543462', 'shraddha@example.com', '2026-04-10 14:00:00+00'),
(135, 'Prabhas Raju', 'Male', 42, 'Passport', 'P0000252', '9876543463', 'prabhas@example.com', '2026-04-15 09:15:00+00'),
(135, 'Anushka Shetty', 'Female', 40, 'Passport', 'P0000253', '9876543464', 'anushka@example.com', '2026-04-15 09:15:00+00');

-- 4. NOTIFICATIONS (136 Records)
INSERT INTO public.notifications (u_id, title, msg, notification_type, is_read, created_at) VALUES
('ui-101', 'Welcome to Tripzza!', 'Hello Arjun Mehta, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-01 09:00:00+00'),
('ui-101', 'Booking Confirmed', 'Update for your recent interaction: Booking Confirmed.', 'Booking', false, '2025-02-01 10:30:00+00'),
('ui-102', 'Welcome to Tripzza!', 'Hello Priya Sharma, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-02 09:00:00+00'),
('ui-102', 'Payment Successful', 'Update for your recent interaction: Payment Successful.', 'Payment', false, '2025-02-02 10:30:00+00'),
('ui-103', 'Welcome to Tripzza!', 'Hello Karan Iyer, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-03 09:00:00+00'),
('ui-103', 'Itinerary Updated', 'Update for your recent interaction: Itinerary Updated.', 'Update', false, '2025-02-03 10:30:00+00'),
('ui-104', 'Welcome to Tripzza!', 'Hello Anjali Nair, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-04 09:00:00+00'),
('ui-104', 'Welcome to Tripzza!', 'Update for your recent interaction: Welcome to Tripzza!.', 'System', false, '2025-02-04 10:30:00+00'),
('ui-105', 'Welcome to Tripzza!', 'Hello Rohan Gupta, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-05 09:00:00+00'),
('ui-105', 'Booking Pending', 'Update for your recent interaction: Booking Pending.', 'Promotion', false, '2025-02-05 10:30:00+00'),
('ui-106', 'Welcome to Tripzza!', 'Hello Sanya Malhotra, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-06 09:00:00+00'),
('ui-106', 'Special Offer', 'Update for your recent interaction: Special Offer.', 'Security', false, '2025-02-06 10:30:00+00'),
('ui-107', 'Welcome to Tripzza!', 'Hello Vikram Singh, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-07 09:00:00+00'),
('ui-107', 'Profile Updated', 'Update for your recent interaction: Profile Updated.', 'Support', false, '2025-02-07 10:30:00+00'),
('ui-108', 'Welcome to Tripzza!', 'Hello Meera Reddy, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-08 09:00:00+00'),
('ui-108', 'Refund Processed', 'Update for your recent interaction: Refund Processed.', 'Booking', false, '2025-02-08 10:30:00+00'),
('ui-109', 'Welcome to Tripzza!', 'Hello Aditya Verma, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-09 09:00:00+00'),
('ui-109', 'New Message', 'Update for your recent interaction: New Message.', 'Payment', false, '2025-02-09 10:30:00+00'),
('ui-110', 'Welcome to Tripzza!', 'Hello Sneha Patil, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-10 09:00:00+00'),
('ui-110', 'Booking Cancelled', 'Update for your recent interaction: Booking Cancelled.', 'Update', false, '2025-02-10 10:30:00+00'),
('ui-111', 'Welcome to Tripzza!', 'Hello Rahul Deshmukh, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-11 09:00:00+00'),
('ui-111', 'Booking Confirmed', 'Update for your recent interaction: Booking Confirmed.', 'System', false, '2025-02-11 10:30:00+00'),
('ui-112', 'Welcome to Tripzza!', 'Hello Ishani Bose, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-12 09:00:00+00'),
('ui-112', 'Payment Successful', 'Update for your recent interaction: Payment Successful.', 'Promotion', false, '2025-02-12 10:30:00+00'),
('ui-113', 'Welcome to Tripzza!', 'Hello Zayed Khan, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-13 09:00:00+00'),
('ui-113', 'Itinerary Updated', 'Update for your recent interaction: Itinerary Updated.', 'Security', false, '2025-02-13 10:30:00+00'),
('ui-114', 'Welcome to Tripzza!', 'Hello Tanvi Joshi, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-14 09:00:00+00'),
('ui-114', 'Welcome to Tripzza!', 'Update for your recent interaction: Welcome to Tripzza!.', 'Support', false, '2025-02-14 10:30:00+00'),
('ui-115', 'Welcome to Tripzza!', 'Hello Abhishek Mani, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-15 09:00:00+00'),
('ui-115', 'Booking Pending', 'Update for your recent interaction: Booking Pending.', 'Booking', false, '2025-02-15 10:30:00+00'),
('ui-116', 'Welcome to Tripzza!', 'Hello Ritika Kapoor, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-16 09:00:00+00'),
('ui-116', 'Special Offer', 'Update for your recent interaction: Special Offer.', 'Payment', false, '2025-02-16 10:30:00+00'),
('ui-117', 'Welcome to Tripzza!', 'Hello Siddharth Malotra, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-17 09:00:00+00'),
('ui-117', 'Profile Updated', 'Update for your recent interaction: Profile Updated.', 'Update', false, '2025-02-17 10:30:00+00'),
('ui-118', 'Welcome to Tripzza!', 'Hello Kavita Saini, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-18 09:00:00+00'),
('ui-118', 'Refund Processed', 'Update for your recent interaction: Refund Processed.', 'System', false, '2025-02-18 10:30:00+00'),
('ui-119', 'Welcome to Tripzza!', 'Hello Manish Pandey, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-19 09:00:00+00'),
('ui-119', 'New Message', 'Update for your recent interaction: New Message.', 'Promotion', false, '2025-02-19 10:30:00+00'),
('ui-120', 'Welcome to Tripzza!', 'Hello Pooja Hegde, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-20 09:00:00+00'),
('ui-120', 'Booking Cancelled', 'Update for your recent interaction: Booking Cancelled.', 'Security', false, '2025-02-20 10:30:00+00'),
('ui-121', 'Welcome to Tripzza!', 'Hello Akash Mishra, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-21 09:00:00+00'),
('ui-121', 'Booking Confirmed', 'Update for your recent interaction: Booking Confirmed.', 'Support', false, '2025-02-21 10:30:00+00'),
('ui-122', 'Welcome to Tripzza!', 'Hello Sushmita Sen, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-22 09:00:00+00'),
('ui-122', 'Payment Successful', 'Update for your recent interaction: Payment Successful.', 'Booking', false, '2025-02-22 10:30:00+00'),
('ui-123', 'Welcome to Tripzza!', 'Hello Varun Dhavan, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-23 09:00:00+00'),
('ui-123', 'Itinerary Updated', 'Update for your recent interaction: Itinerary Updated.', 'Payment', false, '2025-02-23 10:30:00+00'),
('ui-124', 'Welcome to Tripzza!', 'Hello Kriti Sanon, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-24 09:00:00+00'),
('ui-124', 'Welcome to Tripzza!', 'Update for your recent interaction: Welcome to Tripzza!.', 'Update', false, '2025-02-24 10:30:00+00'),
('ui-125', 'Welcome to Tripzza!', 'Hello Tiger Shroff, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-25 09:00:00+00'),
('ui-125', 'Booking Pending', 'Update for your recent interaction: Booking Pending.', 'System', false, '2025-02-25 10:30:00+00'),
('ui-126', 'Welcome to Tripzza!', 'Hello Shraddha Kapoor, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-26 09:00:00+00'),
('ui-126', 'Special Offer', 'Update for your recent interaction: Special Offer.', 'Promotion', false, '2025-02-26 10:30:00+00'),
('ui-127', 'Welcome to Tripzza!', 'Hello Ranbir Kapoor, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-27 09:00:00+00'),
('ui-127', 'Profile Updated', 'Update for your recent interaction: Profile Updated.', 'Security', false, '2025-02-27 10:30:00+00'),
('ui-128', 'Welcome to Tripzza!', 'Hello Alia Bhatt, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-28 09:00:00+00'),
('ui-128', 'Refund Processed', 'Update for your recent interaction: Refund Processed.', 'Support', false, '2025-02-28 10:30:00+00'),
('ui-129', 'Welcome to Tripzza!', 'Hello Ayushmann Khurrana, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-01 09:00:00+00'),
('ui-129', 'New Message', 'Update for your recent interaction: New Message.', 'Booking', false, '2025-02-01 10:30:00+00'),
('ui-130', 'Welcome to Tripzza!', 'Hello Bhumi Pednekar, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-02 09:00:00+00'),
('ui-130', 'Booking Cancelled', 'Update for your recent interaction: Booking Cancelled.', 'Payment', false, '2025-02-02 10:30:00+00'),
('ui-131', 'Welcome to Tripzza!', 'Hello Vicky Kaushal, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-03 09:00:00+00'),
('ui-131', 'Booking Confirmed', 'Update for your recent interaction: Booking Confirmed.', 'Update', false, '2025-02-03 10:30:00+00'),
('ui-132', 'Welcome to Tripzza!', 'Hello Katrina Kaif, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-04 09:00:00+00'),
('ui-132', 'Payment Successful', 'Update for your recent interaction: Payment Successful.', 'System', false, '2025-02-04 10:30:00+00'),
('ui-133', 'Welcome to Tripzza!', 'Hello Rajkummar Rao, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-05 09:00:00+00'),
('ui-133', 'Itinerary Updated', 'Update for your recent interaction: Itinerary Updated.', 'Promotion', false, '2025-02-05 10:30:00+00'),
('ui-134', 'Welcome to Tripzza!', 'Hello Janhvi Kapoor, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-06 09:00:00+00'),
('ui-134', 'Welcome to Tripzza!', 'Update for your recent interaction: Welcome to Tripzza!.', 'Security', false, '2025-02-06 10:30:00+00'),
('ui-135', 'Welcome to Tripzza!', 'Hello Kartik Aaryan, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-07 09:00:00+00'),
('ui-135', 'Booking Pending', 'Update for your recent interaction: Booking Pending.', 'Support', false, '2025-02-07 10:30:00+00'),
('ui-136', 'Welcome to Tripzza!', 'Hello Sara Ali Khan, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-08 09:00:00+00'),
('ui-136', 'Special Offer', 'Update for your recent interaction: Special Offer.', 'Booking', false, '2025-02-08 10:30:00+00'),
('ui-137', 'Welcome to Tripzza!', 'Hello Ranveer Singh, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-09 09:00:00+00'),
('ui-137', 'Profile Updated', 'Update for your recent interaction: Profile Updated.', 'Payment', false, '2025-02-09 10:30:00+00'),
('ui-138', 'Welcome to Tripzza!', 'Hello Deepika Padukone, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-10 09:00:00+00'),
('ui-138', 'Refund Processed', 'Update for your recent interaction: Refund Processed.', 'Update', false, '2025-02-10 10:30:00+00'),
('ui-139', 'Welcome to Tripzza!', 'Hello Shahid Kapoor, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-11 09:00:00+00'),
('ui-139', 'New Message', 'Update for your recent interaction: New Message.', 'System', false, '2025-02-11 10:30:00+00'),
('ui-140', 'Welcome to Tripzza!', 'Hello Kareena Kapoor, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-12 09:00:00+00'),
('ui-140', 'Booking Cancelled', 'Update for your recent interaction: Booking Cancelled.', 'Promotion', false, '2025-02-12 10:30:00+00'),
('ui-141', 'Welcome to Tripzza!', 'Hello Hrithik Roshan, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-13 09:00:00+00'),
('ui-141', 'Booking Confirmed', 'Update for your recent interaction: Booking Confirmed.', 'Security', false, '2025-02-13 10:30:00+00'),
('ui-142', 'Welcome to Tripzza!', 'Hello Priyanka Chopra, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-14 09:00:00+00'),
('ui-142', 'Payment Successful', 'Update for your recent interaction: Payment Successful.', 'Support', false, '2025-02-14 10:30:00+00'),
('ui-143', 'Welcome to Tripzza!', 'Hello Anushka Sharma, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-15 09:00:00+00'),
('ui-143', 'Itinerary Updated', 'Update for your recent interaction: Itinerary Updated.', 'Booking', false, '2025-02-15 10:30:00+00'),
('ui-144', 'Welcome to Tripzza!', 'Hello Virat Kohli, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-16 09:00:00+00'),
('ui-144', 'Welcome to Tripzza!', 'Update for your recent interaction: Welcome to Tripzza!.', 'Payment', false, '2025-02-16 10:30:00+00'),
('ui-145', 'Welcome to Tripzza!', 'Hello M.S. Dhoni, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-17 09:00:00+00'),
('ui-145', 'Booking Pending', 'Update for your recent interaction: Booking Pending.', 'Update', false, '2025-02-17 10:30:00+00'),
('ui-146', 'Welcome to Tripzza!', 'Hello Rohit Sharma, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-18 09:00:00+00'),
('ui-146', 'Special Offer', 'Update for your recent interaction: Special Offer.', 'System', false, '2025-02-18 10:30:00+00'),
('ui-147', 'Welcome to Tripzza!', 'Hello Hardik Pandya, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-19 09:00:00+00'),
('ui-147', 'Profile Updated', 'Update for your recent interaction: Profile Updated.', 'Promotion', false, '2025-02-19 10:30:00+00'),
('ui-148', 'Welcome to Tripzza!', 'Hello Jasprit Bumrah, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-20 09:00:00+00'),
('ui-148', 'Refund Processed', 'Update for your recent interaction: Refund Processed.', 'Security', false, '2025-02-20 10:30:00+00'),
('ui-149', 'Welcome to Tripzza!', 'Hello K.L. Rahul, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-21 09:00:00+00'),
('ui-149', 'New Message', 'Update for your recent interaction: New Message.', 'Support', false, '2025-02-21 10:30:00+00'),
('ui-150', 'Welcome to Tripzza!', 'Hello Rishabh Pant, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-22 09:00:00+00'),
('ui-150', 'Booking Cancelled', 'Update for your recent interaction: Booking Cancelled.', 'Booking', false, '2025-02-22 10:30:00+00'),
('ui-101', 'Welcome to Tripzza!', 'Hello Booking Confirmed, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-23 09:00:00+00'),
('ui-101', 'Booking Confirmed', 'Update for your recent interaction: Booking Confirmed.', 'Payment', false, '2025-02-23 10:30:00+00'),
('ui-102', 'Welcome to Tripzza!', 'Hello Payment Successful, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-24 09:00:00+00'),
('ui-102', 'Payment Successful', 'Update for your recent interaction: Payment Successful.', 'Update', false, '2025-02-24 10:30:00+00'),
('ui-103', 'Welcome to Tripzza!', 'Hello Itinerary Updated, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-25 09:00:00+00'),
('ui-103', 'Itinerary Updated', 'Update for your recent interaction: Itinerary Updated.', 'System', false, '2025-02-25 10:30:00+00'),
('ui-104', 'Welcome to Tripzza!', 'Hello Welcome to Tripzza!, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-26 09:00:00+00'),
('ui-104', 'Welcome to Tripzza!', 'Update for your recent interaction: Welcome to Tripzza!.', 'Promotion', false, '2025-02-26 10:30:00+00'),
('ui-105', 'Welcome to Tripzza!', 'Hello Booking Pending, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-27 09:00:00+00'),
('ui-105', 'Booking Pending', 'Update for your recent interaction: Booking Pending.', 'Security', false, '2025-02-27 10:30:00+00'),
('ui-106', 'Welcome to Tripzza!', 'Hello Special Offer, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-28 09:00:00+00'),
('ui-106', 'Special Offer', 'Update for your recent interaction: Special Offer.', 'Support', false, '2025-02-28 10:30:00+00'),
('ui-107', 'Welcome to Tripzza!', 'Hello Profile Updated, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-01 09:00:00+00'),
('ui-107', 'Profile Updated', 'Update for your recent interaction: Profile Updated.', 'Booking', false, '2025-02-01 10:30:00+00'),
('ui-108', 'Welcome to Tripzza!', 'Hello Refund Processed, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-02 09:00:00+00'),
('ui-108', 'Refund Processed', 'Update for your recent interaction: Refund Processed.', 'Payment', false, '2025-02-02 10:30:00+00'),
('ui-109', 'Welcome to Tripzza!', 'Hello New Message, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-03 09:00:00+00'),
('ui-109', 'New Message', 'Update for your recent interaction: New Message.', 'Update', false, '2025-02-03 10:30:00+00'),
('ui-110', 'Welcome to Tripzza!', 'Hello Booking Cancelled, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-04 09:00:00+00'),
('ui-110', 'Booking Cancelled', 'Update for your recent interaction: Booking Cancelled.', 'System', false, '2025-02-04 10:30:00+00'),
('ui-101', 'Welcome to Tripzza!', 'Hello Arjun Mehta, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-05 09:00:00+00'),
('ui-101', 'Booking Confirmed', 'Update for your recent interaction: Booking Confirmed.', 'Promotion', false, '2025-02-05 10:30:00+00'),
('ui-102', 'Welcome to Tripzza!', 'Hello Priya Sharma, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-06 09:00:00+00'),
('ui-102', 'Payment Successful', 'Update for your recent interaction: Payment Successful.', 'Security', false, '2025-02-06 10:30:00+00'),
('ui-111', 'Welcome to Tripzza!', 'Hello Rahul Deshmukh, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-07 09:00:00+00'),
('ui-111', 'Itinerary Updated', 'Update for your recent interaction: Itinerary Updated.', 'Support', false, '2025-02-07 10:30:00+00'),
('ui-115', 'Welcome to Tripzza!', 'Hello Abhishek Mani, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-08 09:00:00+00'),
('ui-115', 'Welcome to Tripzza!', 'Update for your recent interaction: Welcome to Tripzza!.', 'Booking', false, '2025-02-08 10:30:00+00'),
('ui-120', 'Welcome to Tripzza!', 'Hello Pooja Hegde, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-09 09:00:00+00'),
('ui-120', 'Booking Pending', 'Update for your recent interaction: Booking Pending.', 'Payment', false, '2025-02-09 10:30:00+00'),
('ui-125', 'Welcome to Tripzza!', 'Hello Pankaj Tripathi, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-10 09:00:00+00'),
('ui-125', 'Special Offer', 'Update for your recent interaction: Special Offer.', 'Update', false, '2025-02-10 10:30:00+00'),
('ui-130', 'Welcome to Tripzza!', 'Hello Vidya Balan, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-11 09:00:00+00'),
('ui-130', 'Profile Updated', 'Update for your recent interaction: Profile Updated.', 'System', false, '2025-02-11 10:30:00+00'),
('ui-135', 'Welcome to Tripzza!', 'Hello Anushka Shetty, thank you for joining Tripzza! Explore our packages.', 'System', true, '2025-01-12 09:00:00+00'),
('ui-135', 'Refund Processed', 'Update for your recent interaction: Refund Processed.', 'Promotion', false, '2025-02-12 10:30:00+00');

-- 5. CONTACT MESSAGES (68 Records)
INSERT INTO public.contact (u_id, full_name, email, phone, sub, msg, status, created_at) VALUES
('ui-101', 'Arjun Mehta', 'arjun.mehta@example.com', '9876500000', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'Pending', '2025-03-01 11:00:00+00'),
('ui-102', 'Priya Sharma', 'priya.sharma@example.com', '9876500001', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'In Progress', '2025-03-02 11:00:00+00'),
('ui-103', 'Karan Iyer', 'karan.iyer@example.com', '9876500002', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'Resolved', '2025-03-03 11:00:00+00'),
('ui-104', 'Anjali Nair', 'anjali.nair@example.com', '9876500003', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'Pending', '2025-03-04 11:00:00+00'),
('ui-105', 'Rohan Gupta', 'rohan.gupta@example.com', '9876500004', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'In Progress', '2025-03-05 11:00:00+00'),
('ui-106', 'Sanya Malhotra', 'sanya.malhotra@example.com', '9876500005', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'Resolved', '2025-03-06 11:00:00+00'),
('ui-107', 'Vikram Singh', 'vikram.singh@example.com', '9876500006', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'Pending', '2025-03-07 11:00:00+00'),
('ui-108', 'Meera Reddy', 'meera.reddy@example.com', '9876500007', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'In Progress', '2025-03-08 11:00:00+00'),
('ui-109', 'Aditya Verma', 'aditya.verma@example.com', '9876500008', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'Resolved', '2025-03-09 11:00:00+00'),
('ui-110', 'Sneha Patil', 'sneha.patil@example.com', '9876500009', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'Pending', '2025-03-10 11:00:00+00'),
('ui-111', 'Rahul Deshmukh', 'rahul.deshmukh@example.com', '9876500010', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'In Progress', '2025-03-11 11:00:00+00'),
('ui-112', 'Ishani Bose', 'ishani.bose@example.com', '9876500011', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'Resolved', '2025-03-12 11:00:00+00'),
('ui-113', 'Zayed Khan', 'zayed.khan@example.com', '9876500012', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'Pending', '2025-03-13 11:00:00+00'),
('ui-114', 'Tanvi Joshi', 'tanvi.joshi@example.com', '9876500013', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'In Progress', '2025-03-14 11:00:00+00'),
('ui-115', 'Abhishek Mani', 'abhishek.mani@example.com', '9876500014', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'Resolved', '2025-03-15 11:00:00+00'),
('ui-116', 'Ritika Kapoor', 'ritika.kapoor@example.com', '9876500015', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'Pending', '2025-03-16 11:00:00+00'),
('ui-117', 'Siddharth Malotra', 'siddharth.malotra@example.com', '9876500016', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'In Progress', '2025-03-17 11:00:00+00'),
('ui-118', 'Kavita Saini', 'kavita.saini@example.com', '9876500017', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'Resolved', '2025-03-18 11:00:00+00'),
('ui-119', 'Manish Pandey', 'manish.pandey@example.com', '9876500018', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'Pending', '2025-03-19 11:00:00+00'),
('ui-120', 'Pooja Hegde', 'pooja.hegde@example.com', '9876500019', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'In Progress', '2025-03-20 11:00:00+00'),
('ui-121', 'Akash Mishra', 'akash.mishra@example.com', '9876500020', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'Resolved', '2025-03-21 11:00:00+00'),
('ui-122', 'Sushmita Sen', 'sushmita.sen@example.com', '9876500021', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'Pending', '2025-03-22 11:00:00+00'),
('ui-123', 'Varun Dhavan', 'varun.dhavan@example.com', '9876500022', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'In Progress', '2025-03-23 11:00:00+00'),
('ui-124', 'Kriti Sanon', 'kriti.sanon@example.com', '9876500023', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'Resolved', '2025-03-24 11:00:00+00'),
('ui-125', 'Tiger Shroff', 'tiger.shroff@example.com', '9876500024', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'Pending', '2025-03-25 11:00:00+00'),
('ui-126', 'Shraddha Kapoor', 'shraddha.kapoor@example.com', '9876500025', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'In Progress', '2025-03-26 11:00:00+00'),
('ui-127', 'Ranbir Kapoor', 'ranbir.kapoor@example.com', '9876500026', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'Resolved', '2025-03-27 11:00:00+00'),
('ui-128', 'Alia Bhatt', 'alia.bhatt@example.com', '9876500027', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'Pending', '2025-03-28 11:00:00+00'),
('ui-129', 'Ayushmann Khurrana', 'ayushmann.khurrana@example.com', '9876500028', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'In Progress', '2025-03-01 11:00:00+00'),
('ui-130', 'Bhumi Pednekar', 'bhumi.pednekar@example.com', '9876500029', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'Resolved', '2025-03-02 11:00:00+00'),
('ui-131', 'Vicky Kaushal', 'vicky.kaushal@example.com', '9876500030', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'Pending', '2025-03-03 11:00:00+00'),
('ui-132', 'Katrina Kaif', 'katrina.kaif@example.com', '9876500031', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'In Progress', '2025-03-04 11:00:00+00'),
('ui-133', 'Rajkummar Rao', 'rajkummar.rao@example.com', '9876500032', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'Resolved', '2025-03-05 11:00:00+00'),
('ui-134', 'Janhvi Kapoor', 'janhvi.kapoor@example.com', '9876500033', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'Pending', '2025-03-06 11:00:00+00'),
('ui-135', 'Kartik Aaryan', 'kartik.aaryan@example.com', '9876500034', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'In Progress', '2025-03-07 11:00:00+00'),
('ui-136', 'Sara Ali Khan', 'sara.ali.khan@example.com', '9876500035', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'Resolved', '2025-03-08 11:00:00+00'),
('ui-137', 'Ranveer Singh', 'ranveer.singh@example.com', '9876500036', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'Pending', '2025-03-09 11:00:00+00'),
('ui-138', 'Deepika Padukone', 'deepika.padukone@example.com', '9876500037', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'In Progress', '2025-03-10 11:00:00+00'),
('ui-139', 'Shahid Kapoor', 'shahid.kapoor@example.com', '9876500038', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'Resolved', '2025-03-11 11:00:00+00'),
('ui-140', 'Kareena Kapoor', 'kareena.kapoor@example.com', '9876500039', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'Pending', '2025-03-12 11:00:00+00'),
('ui-141', 'Hrithik Roshan', 'hrithik.roshan@example.com', '9876500040', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'In Progress', '2025-03-13 11:00:00+00'),
('ui-142', 'Priyanka Chopra', 'priyanka.chopra@example.com', '9876500041', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'Resolved', '2025-03-14 11:00:00+00'),
('ui-143', 'Anushka Sharma', 'anushka.sharma@example.com', '9876500042', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'Pending', '2025-03-15 11:00:00+00'),
('ui-144', 'Virat Kohli', 'virat.kohli@example.com', '9876500043', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'In Progress', '2025-03-16 11:00:00+00'),
('ui-145', 'M.S. Dhoni', 'm.s..dhoni@example.com', '9876500044', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'Resolved', '2025-03-17 11:00:00+00'),
('ui-146', 'Rohit Sharma', 'rohit.sharma@example.com', '9876500045', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'Pending', '2025-03-18 11:00:00+00'),
('ui-147', 'Hardik Pandya', 'hardik.pandya@example.com', '9876500046', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'In Progress', '2025-03-19 11:00:00+00'),
('ui-148', 'Jasprit Bumrah', 'jasprit.bumrah@example.com', '9876500047', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'Resolved', '2025-03-20 11:00:00+00'),
('ui-149', 'K.L. Rahul', 'k.l..rahul@example.com', '9876500048', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'Pending', '2025-03-21 11:00:00+00'),
('ui-150', 'Rishabh Pant', 'rishabh.pant@example.com', '9876500049', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'In Progress', '2025-03-22 11:00:00+00'),
('ui-101', 'Booking Confirmed', 'booking.confirmed@example.com', '9876500050', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'Resolved', '2025-03-23 11:00:00+00'),
('ui-102', 'Payment Successful', 'payment.successful@example.com', '9876500051', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'Pending', '2025-03-24 11:00:00+00'),
('ui-103', 'Itinerary Updated', 'itinerary.updated@example.com', '9876500052', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'In Progress', '2025-03-25 11:00:00+00'),
('ui-104', 'Welcome to Tripzza!', 'welcome.to.tripzza!@example.com', '9876500053', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'Resolved', '2025-03-26 11:00:00+00'),
('ui-105', 'Booking Pending', 'booking.pending@example.com', '9876500054', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'Pending', '2025-03-27 11:00:00+00'),
('ui-106', 'Special Offer', 'special.offer@example.com', '9876500055', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'In Progress', '2025-03-28 11:00:00+00'),
('ui-107', 'Profile Updated', 'profile.updated@example.com', '9876500056', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'Resolved', '2025-03-01 11:00:00+00'),
('ui-108', 'Refund Processed', 'refund.processed@example.com', '9876500057', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'Pending', '2025-03-02 11:00:00+00'),
('ui-109', 'New Message', 'new.message@example.com', '9876500058', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'In Progress', '2025-03-03 11:00:00+00'),
('ui-110', 'Booking Cancelled', 'booking.cancelled@example.com', '9876500059', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'Resolved', '2025-03-04 11:00:00+00'),
('ui-101', 'Arjun Mehta', 'arjun.mehta@example.com', '9876500060', 'Payment Issue', 'Hello, I have a query regarding Payment Issue. Please assist.', 'Pending', '2025-03-05 11:00:00+00'),
('ui-102', 'Priya Sharma', 'priya.sharma@example.com', '9876500061', 'General Inquiry', 'Hello, I have a query regarding General Inquiry. Please assist.', 'In Progress', '2025-03-06 11:00:00+00'),
('ui-111', 'Rahul Deshmukh', 'rahul.deshmukh@example.com', '9876500062', 'Partnership', 'Hello, I have a query regarding Partnership. Please assist.', 'Resolved', '2025-03-07 11:00:00+00'),
('ui-115', 'Abhishek Mani', 'abhishek.mani@example.com', '9876500063', 'Feedback', 'Hello, I have a query regarding Feedback. Please assist.', 'Pending', '2025-03-08 11:00:00+00'),
('ui-120', 'Pooja Hegde', 'pooja.hegde@example.com', '9876500064', 'Group Booking', 'Hello, I have a query regarding Group Booking. Please assist.', 'In Progress', '2025-03-09 11:00:00+00'),
('ui-125', 'Pankaj Tripathi', 'pankaj.tripathi@example.com', '9876500065', 'Flight Info', 'Hello, I have a query regarding Flight Info. Please assist.', 'Resolved', '2025-03-10 11:00:00+00'),
('ui-130', 'Vidya Balan', 'vidya.balan@example.com', '9876500066', 'Cancellation', 'Hello, I have a query regarding Cancellation. Please assist.', 'Pending', '2025-03-11 11:00:00+00'),
('ui-135', 'Anushka Shetty', 'anushka.shetty@example.com', '9876500067', 'Itinerary Help', 'Hello, I have a query regarding Itinerary Help. Please assist.', 'In Progress', '2025-03-12 11:00:00+00');

SELECT setval('package_details_p_id_seq', (SELECT MAX(p_id) FROM public.package_details));
