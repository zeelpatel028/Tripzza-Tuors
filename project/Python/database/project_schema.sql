-- =========================================================================
-- TRIPZZA PROJECT DATABASE SCHEMA (Standardized)
-- Compatible with Supabase (PostgreSQL)
-- =========================================================================

-- DROP TABLES (Reverse order of dependencies)
DROP TABLE IF EXISTS public.photo_gallery CASCADE;
DROP TABLE IF EXISTS public.notifications CASCADE;
DROP TABLE IF EXISTS public.transport CASCADE;
DROP TABLE IF EXISTS public.payments_transactions CASCADE;
DROP TABLE IF EXISTS public.travelers CASCADE;
DROP TABLE IF EXISTS public.booking CASCADE;
DROP TABLE IF EXISTS public.custom_packages CASCADE;
DROP TABLE IF EXISTS public.toure_city_places CASCADE;
DROP TABLE IF EXISTS public.activity CASCADE;
DROP TABLE IF EXISTS public.hotel CASCADE;
DROP TABLE IF EXISTS public.package_details CASCADE;
DROP TABLE IF EXISTS public.contact CASCADE;
DROP TABLE IF EXISTS public.user CASCADE;

-- DROP SEQUENCES/FUNCTIONS
DROP SEQUENCE IF EXISTS user_id_seq CASCADE;
DROP FUNCTION IF EXISTS generate_user_id() CASCADE;

-- 1. USERS TABLE
CREATE SEQUENCE IF NOT EXISTS user_id_seq;

CREATE OR REPLACE FUNCTION generate_user_id()
RETURNS TEXT AS $$
BEGIN
    RETURN 'ui-' || LPAD(nextval('user_id_seq')::TEXT, 3, '0');
END;
$$ LANGUAGE plpgsql;

CREATE TABLE IF NOT EXISTS public.user (
    u_id TEXT PRIMARY KEY DEFAULT generate_user_id(),
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(50) DEFAULT 'user',
    dob DATE,
    gender VARCHAR(20),
    age INT,
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    aadhaar_number VARCHAR(50),
    pan_number VARCHAR(50),
    passport_number VARCHAR(50),
    passport_expiry DATE,
    admin_delete BOOLEAN DEFAULT FALSE,
    status VARCHAR(50) DEFAULT 'Active',
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 2. CONTACT MESSAGES TABLE
CREATE TABLE IF NOT EXISTS public.contact (
    c_id SERIAL PRIMARY KEY,
    u_id TEXT REFERENCES public.user(u_id) ON DELETE SET NULL,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone VARCHAR(20),
    sub TEXT,
    msg TEXT NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 3. PACKAGE DETAILS TABLE
CREATE TABLE IF NOT EXISTS public.package_details (
    p_id SERIAL PRIMARY KEY,
    p_name TEXT NOT NULL,
    p_city VARCHAR(100) NOT NULL,
    days INT DEFAULT 1 CHECK (days >= 1),
    nights INT DEFAULT 0 CHECK (nights >= 0),
    per_person_price DECIMAL(12, 2) NOT NULL,
    p_type VARCHAR(50),  -- 'Holiday', 'Honeymoon', etc.
    category VARCHAR(100), -- 'Budget', 'Luxury', etc.
    description TEXT,
    hotel_stars INT DEFAULT 3,
    image_url TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 4. HOTELS TABLE
CREATE TABLE IF NOT EXISTS public.hotel (
    h_id SERIAL PRIMARY KEY,
    p_id INT REFERENCES public.package_details(p_id) ON DELETE CASCADE,
    hotel_name TEXT NOT NULL,
    hotel_city VARCHAR(100),
    hotel_stars INT DEFAULT 3,
    total_room INT DEFAULT 0,
    room_type VARCHAR(50),
    meal_plan VARCHAR(50),
    ex_req_hotel TEXT,
    details_for_hotel TEXT,
    hotel_img TEXT,
    price DECIMAL(12, 2) DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 5. ACTIVITIES TABLE
CREATE TABLE IF NOT EXISTS public.activity (
    ac_id SERIAL PRIMARY KEY,
    activity_name TEXT NOT NULL,
    description TEXT,
    city VARCHAR(100),
    image_url TEXT,
    activity_type VARCHAR(100),
    location VARCHAR(255),
    start_time TIME,
    end_time TIME,
    duration VARCHAR(50),
    price DECIMAL(12, 2) DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 6. CITY PLACES TABLE
CREATE TABLE IF NOT EXISTS public.toure_city_places (
    pl_id SERIAL PRIMARY KEY,
    place_name TEXT NOT NULL,
    city VARCHAR(100),
    description TEXT,
    image_url TEXT,
    place_type VARCHAR(100),
    place_location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 7. CUSTOM PACKAGES TABLE
CREATE TABLE IF NOT EXISTS public.custom_packages (
    cp_id SERIAL PRIMARY KEY,
    u_id TEXT REFERENCES public.user(u_id) ON DELETE CASCADE,
    package_name TEXT NOT NULL,
    description TEXT,
    destination_city VARCHAR(100),
    days INT DEFAULT 1,
    nights INT DEFAULT 0,
    budget DECIMAL(12, 2),
    requirements JSONB DEFAULT '{}',
    status VARCHAR(50) DEFAULT 'Pending',
    tax DECIMAL(12, 2) DEFAULT 0,
    final_total DECIMAL(12, 2) DEFAULT 0,
    activity_ids TEXT, -- Comma-separated or JSON
    day_wise_plan JSONB DEFAULT '[]',
    package_type VARCHAR(50),
    category VARCHAR(100),
    adults INT DEFAULT 1,
    children INT DEFAULT 0,
    start_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 8. BOOKINGS TABLE
CREATE TABLE IF NOT EXISTS public.booking (
    b_id SERIAL PRIMARY KEY,
    u_id TEXT REFERENCES public.user(u_id) ON DELETE CASCADE,
    p_id INT REFERENCES public.package_details(p_id),
    cp_id INT REFERENCES public.custom_packages(cp_id),
    h_id INT REFERENCES public.hotel(h_id),
    
    s_date DATE NOT NULL,
    e_date DATE NOT NULL,
    
    amount DECIMAL(12, 2) DEFAULT 0,
    tax DECIMAL(12, 2) DEFAULT 0,
    total_amount DECIMAL(12, 2) DEFAULT 0,
    final_amount DECIMAL(12, 2) DEFAULT 0,
    
    booking_status VARCHAR(50) DEFAULT 'Pending',
    payment_status VARCHAR(50) DEFAULT 'Pending',
    
    number_of_adults INT DEFAULT 1,
    number_of_children INT DEFAULT 0,
    num_of_person INT DEFAULT 1,
    
    number_of_rooms INT DEFAULT 1,
    room_type VARCHAR(100),
    meal_plan VARCHAR(100),
    
    transport_type VARCHAR(100),
    transport_pref VARCHAR(100),
    
    activity_id TEXT, 
    description TEXT,
    day_wise_plan JSONB DEFAULT '[]',
    
    spe_req TEXT,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    rooms_released BOOLEAN DEFAULT FALSE,
    CONSTRAINT date_check CHECK (e_date >= s_date)
);

-- 9. TRAVELERS TABLE
CREATE TABLE IF NOT EXISTS public.travelers (
    t_id SERIAL PRIMARY KEY,
    b_id INT REFERENCES public.booking(b_id) ON DELETE CASCADE,
    cp_id INT REFERENCES public.custom_packages(cp_id),
    
    full_name TEXT NOT NULL,
    gender VARCHAR(50),
    dob DATE,
    age INT,
    
    id_proof_type VARCHAR(100),
    id_proof_num VARCHAR(255),
    id_proof_img TEXT,
    
    contact_phone VARCHAR(20),
    contact_email VARCHAR(255),
    special_assistance TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 10. PAYMENTS / TRANSACTIONS TABLE
CREATE TABLE IF NOT EXISTS public.payments_transactions (
    pt_id SERIAL PRIMARY KEY,
    u_id TEXT REFERENCES public.user(u_id) ON DELETE SET NULL,
    b_id INT REFERENCES public.booking(b_id) ON DELETE CASCADE,
    
    booking_type VARCHAR(50), -- 'package', 'custom'
    payment_method VARCHAR(50),
    
    amount DECIMAL(12, 2) NOT NULL,
    tax DECIMAL(12, 2) DEFAULT 0,
    currency VARCHAR(10) DEFAULT 'INR',
    status VARCHAR(50) DEFAULT 'Pending',
    
    transaction_id VARCHAR(255),
    payer_name VARCHAR(255),
    payer_email VARCHAR(255),
    gateway_name VARCHAR(100),
    description TEXT,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 11. TRANSPORT LOGISTICS TABLE
CREATE TABLE IF NOT EXISTS public.transport (
    tr_id SERIAL PRIMARY KEY,
    b_id INT REFERENCES public.booking(b_id) ON DELETE CASCADE UNIQUE,
    
    transport_type VARCHAR(100),
    transport_name VARCHAR(255),
    transport_number VARCHAR(100),
    travel_class VARCHAR(100),
    seat_numbers TEXT,
    
    departure_city VARCHAR(100),
    destination_city VARCHAR(100),
    
    departure_date DATE,
    departure_time TIME,
    arrival_time TIME,
    
    price DECIMAL(12, 2) DEFAULT 0,
    transport_description TEXT,
    

    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 12. NOTIFICATIONS TABLE
CREATE TABLE IF NOT EXISTS public.notifications (
    nt_id SERIAL PRIMARY KEY,
    u_id TEXT REFERENCES public.user(u_id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    msg TEXT NOT NULL,
    notification_type VARCHAR(50) DEFAULT 'System',
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 13. PHOTO GALLERY TABLE
CREATE TABLE IF NOT EXISTS public.photo_gallery (
    g_id SERIAL PRIMARY KEY,
    u_id TEXT REFERENCES public.user(u_id) ON DELETE SET NULL,
    title VARCHAR(255),
    description TEXT,
    img_url TEXT,
    category VARCHAR(100),
    city_name VARCHAR(100),
    uploaded_by VARCHAR(255) DEFAULT 'Guest',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- =========================================================================
-- END OF SCHEMA
-- =========================================================================
