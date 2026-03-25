/**
 * Tripzaa Global Configuration
 */
window.CONFIG = {
    GST_PERCENT: 0.05,       // 5% Tax
    CUSTOM_PKG_BASE_FEE: 5000, // Fixed fee per person for custom trips
    CURRENCY_LOCALE: 'en-IN'   // Indian Rupee formatting
};

/**
 * Tripzaa Unified Price Engine
 * Handles logic for both Standard Packages and Custom Packages.
 * Depends on: config.js (for CONFIG constants)
 */
const PriceEngine = {
    /**
     * Calculate Price for Standard Package
     * @param {number} basePricePerPerson - Price from 'package_details' table
     * @param {number} travelers - Total number of travelers (Adults + Children)
     * @param {number} hotelCost - Total hotel cost (Price * Adults * Nights, usually pre-calculated or passed as total)
     * @param {number} activityCost - Total activity cost (Price * Travelers)
     * @param {number} transportCost - Total transport cost
     * @returns {object} Breakdown object
     */
    calculateStandard: function (basePricePerPerson, travelers, hotelCost = 0, activityCost = 0, transportCost = 0) {
        const baseAmount = (basePricePerPerson || 0) * (travelers || 1);

        return this._buildBreakdown(baseAmount, hotelCost, activityCost, transportCost);
    },

    /**
     * Calculate Price for Custom Package
     * @param {number} travelers - Total number of travelers
     * @param {number} hotelCost - Total hotel cost
     * @param {number} activityCost - Total activity cost
     * @param {number} transportCost - Total transport cost
     * @returns {object} Breakdown object
     */
    calculateCustom: function (travelers, hotelCost = 0, activityCost = 0, transportCost = 0) {
        // Custom Package uses a fixed planning fee defined in CONFIG
        const baseFee = (window.CONFIG?.CUSTOM_PKG_BASE_FEE || 5000) * (travelers || 1);

        return this._buildBreakdown(baseFee, hotelCost, activityCost, transportCost);
    },

    /**
     * Internal helper to construct the final price object
     */
    _buildBreakdown: function (base, hotel, activity, transport) {
        // Ensure numbers
        base = parseFloat(base) || 0;
        hotel = parseFloat(hotel) || 0;
        activity = parseFloat(activity) || 0;
        transport = parseFloat(transport) || 0;

        const subtotal = base + hotel + activity + transport;

        // Calculate Tax
        const taxRate = window.CONFIG?.GST_PERCENT || 0.05;
        const tax = subtotal * taxRate;

        const total = subtotal + tax;

        return {
            base_amount: base,
            hotel_amount: hotel,
            activity_amount: activity,
            transport_amount: transport,
            subtotal: subtotal,
            tax: tax,
            total_amount: total
        };
    },

    /**
     * Helper to format currency
     */
    formatPrice: function (amount) {
        return '₹' + (amount || 0).toLocaleString(window.CONFIG?.CURRENCY_LOCALE || 'en-IN');
    }
};

// Export to Window
window.PriceEngine = PriceEngine;


// --- Source: auth.js ---
/**
 * Authentication using Supabase (Custom User Table)
 */
const Auth = {
    // Check if user is logged in (Client-side check only)
    isLoggedIn: () => {
        return localStorage.getItem('tripzaa_current_user') !== null;
    },

    // Get current user data
    getCurrentUser: () => {
        return JSON.parse(localStorage.getItem('tripzaa_current_user'));
    },

    // Helper: Hash Password (SHA-256)
    hashPassword: async (password) => {
        const msgBuffer = new TextEncoder().encode(password);
        const hashBuffer = await crypto.subtle.digest('SHA-256', msgBuffer);
        const hashArray = Array.from(new Uint8Array(hashBuffer));
        return hashArray.map(b => b.toString(16).padStart(2, '0')).join('');
    },

    // Signup Function
    signup: async (userData) => {
        try {
            // 1. Check if email exists
            const { data: existingUsers, error: checkError } = await window.supabaseClient
                .from('user')
                .select('email')
                .eq('email', userData.email);

            if (checkError) throw checkError;

            if (existingUsers.length > 0) {
                return { success: false, message: 'User with this email already exists!' };
            }

            // 2. Hash Password
            const hashedPassword = await Auth.hashPassword(userData.password);

            // 3. Insert new user
            const newUserPayload = {
                email: userData.email,
                password: hashedPassword,
                full_name: `${userData.firstName} ${userData.lastName}`,
                status: 'Active'
            };

            const { data: createdUser, error: insertError } = await window.supabaseClient
                .from('user')
                .insert([newUserPayload])
                .select();

            if (insertError) throw insertError;

            // 4. Create User Profile
            const user = createdUser[0];

            // 5. Session Handling
            const sessionUser = {
                id: user.u_id,
                email: user.email,
                firstName: userData.firstName,
                lastName: userData.lastName,
                name: userData.firstName + ' ' + userData.lastName,
                role: 'user'
            };

            localStorage.setItem('tripzaa_current_user', JSON.stringify(sessionUser));
            return { success: true, user: sessionUser };

        } catch (error) {
            console.error('Signup Error:', error);
            return { success: false, message: error.message || 'Signup failed' };
        }
    },

    // Login Function (DB Only - Strict Mode + Admin Bypass)
    login: async (email, password) => {
        try {
            // --- 0. Admin Hardcoded Bypass (As requested) ---
            // If DB fails or is hard to configure, this always works.
            if (email === 'admin@tripzaa.com' && (password === 'admin' || password === 'admin123')) {
                // Pure hardcoded admin (No DB fetch)
                const adminUser = {
                    id: 'ui-admin-001',
                    u_id: 'ui-admin-001',
                    email: email,
                    name: 'System Administrator',
                    firstName: 'Admin',
                    role: 'admin'
                };
                localStorage.setItem('tripzaa_current_user', JSON.stringify(adminUser));
                return { success: true, user: adminUser };
            }
            // ------------------------------------------------

            // 1. Hash the input password (Debug Log)
            console.log("Auth Attempt:", email);
            const hashedPassword = await Auth.hashPassword(password);

            // 2. Strict DB Fetch (Split into two steps for safety)
            // Step A: Get User Core
            const { data: user, error: userError } = await window.supabaseClient
                .from('user')
                .select('*')
                .eq('email', email)
                .single();

            // 3. Handle User Not Found or DB Error
            if (userError || !user) {
                console.warn("Auth Failed: User not found or DB error", userError);
                return { success: false, message: 'Invalid email or password' };
            }

            // 4. Verify Password (Hash OR Plain Text Fallback)
            if (user.password !== hashedPassword && user.password !== password) {
                console.warn("Auth Failed: Password mismatch");
                return { success: false, message: 'Invalid email or password' };
            }

            // 5. Account Status Check
            if (user.status === 'Deactivated' || user.admin_delete) {
                return { success: false, message: 'Your account is deactivated. Please contact support.' };
            }

            // 6. Role Check (assuming role logic or just 'user' for now)
            let userRole = user.role || 'user';
            const profileName = user.full_name || user.email.split('@')[0];
            const firstName = profileName.split(' ')[0];

            // 7. Build Session Object
            const sessionUser = {
                id: user.u_id,
                email: user.email,
                name: profileName,
                firstName: firstName,
                role: userRole
            };

            // 7. Store Session
            localStorage.setItem('tripzaa_current_user', JSON.stringify(sessionUser));

            // 8. Update Last Login (Async - don't block return)
            window.supabaseClient
                .from('user')
                .update({ last_login: new Date().toISOString() })
                .eq('u_id', user.u_id)
                .then(({ error }) => {
                    if (error) console.warn("Failed to update last login timestamps", error);
                });

            return { success: true, user: sessionUser };

        } catch (error) {
            console.error('Login Error:', error);
            return { success: false, message: 'System error: Unable to connect to database.' };
        }
    },

    // Update Profile Function
    updateProfile: async (data) => {
        const currentUser = Auth.getCurrentUser();
        if (!currentUser) return false;

        try {
            const { error } = await window.supabaseClient
                .from('user')
                .update({
                    full_name: data.firstName + ' ' + data.lastName,
                    address: data.address,
                    phone: data.phone
                })
                .eq('u_id', currentUser.id);

            if (error) {
                // If update fails, maybe row doesn't exist? Try insert?
                // For now assuming profile exists from signup
                console.error("Update DB failed", error);
                return false;
            }

            // Update Local Session
            currentUser.firstName = data.firstName;
            currentUser.lastName = data.lastName;
            currentUser.name = data.firstName + ' ' + data.lastName;
            // Phone/Addr not stored in minimal session object but we could
            localStorage.setItem('tripzaa_current_user', JSON.stringify(currentUser));
            return true;

        } catch (e) {
            console.error(e);
            return false;
        }
    },

    // Logout Function
    logout: () => {
        localStorage.removeItem('tripzaa_current_user');
        window.location.href = 'login.html';
    },

    // Verify Email Exists
    verifyEmail: async (email) => {
        try {
            const { data, error } = await window.supabaseClient
                .from('user')
                .select('u_id')
                .eq('email', email)
                .maybeSingle();

            if (error) throw error;
            return { exists: !!data, userId: data?.u_id };
        } catch (error) {
            console.error('Verify Email Error:', error);
            return { exists: false, error: error.message };
        }
    },

    // Reset Password
    resetPassword: async (email, newPassword) => {
        try {
            // In a real app, we'd hash this. For this project, we'll hash if Auth.hashPassword exists.
            let passwordToStore = newPassword;
            if (typeof Auth.hashPassword === 'function') {
                passwordToStore = await Auth.hashPassword(newPassword);
            }

            const { error } = await window.supabaseClient
                .from('user')
                .update({ password: passwordToStore })
                .eq('email', email);

            if (error) throw error;
            return { success: true };
        } catch (error) {
            console.error('Reset Password Error:', error);
            return { success: false, error: error.message };
        }
    }
};

// Expose to window
window.Auth = Auth;
// --- Source: animations.js ---
// Scroll Animation Logic
document.addEventListener("DOMContentLoaded", function () {
    const observerOptions = {
        root: null, // viewport
        rootMargin: "0px",
        threshold: 0.1 // Trigger when 10% of the element is visible
    };

    const observer = new IntersectionObserver((entries, observer) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const element = entry.target;
                const animation = element.getAttribute('data-animate') || 'fadeInUp';
                const delay = element.getAttribute('data-delay') || '0s';

                element.style.animationDelay = delay;
                element.classList.add('animated', animation);
                element.classList.remove('animate-on-scroll'); // Remove initial hide class

                observer.unobserve(element); // Animate only once
            }
        });
    }, observerOptions);

    // Select all elements with data-animate attribute
    const animatedElements = document.querySelectorAll('[data-animate]');
    animatedElements.forEach(el => {
        el.classList.add('animate-on-scroll'); // Ensure they are hidden initially
        observer.observe(el);
    });

    window.observer = observer; // Expose for dynamic content
});


// --- Source: script.js ---
// Global Variables
let currentUser = null;
let currentUserType = 'customer';
let currentBooking = null;

/**
 * GLOBAL CONFIG: Smart Image Fallback System
 * Curated high-quality landscape images for different categories.
 */
window.FALLBACK_IMAGES = {
    places: [
        'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80', // Yosemite
        'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=800&q=80', // Mountains
        'https://images.unsplash.com/photo-1472396961693-142e6e269027?auto=format&fit=crop&w=800&q=80', // Nature
        'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=800&q=80', // Forest
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80', // Lake
        'https://images.unsplash.com/photo-1433838552652-f9a46b332c40?auto=format&fit=crop&w=800&q=80', // Valley
        'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=800&q=80', // Coast
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=80', // Scenic
        'https://images.unsplash.com/photo-1418065460487-3e41a6c84dc5?auto=format&fit=crop&w=800&q=80', // Trees
        'https://images.unsplash.com/photo-1490750967868-88aa4486c946?auto=format&fit=crop&w=800&q=80'  // Flowers/Park
    ],
    hotels: [
        'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=800&q=80', // Luxury Resort
        'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=800&q=80', // Pool side
        'https://images.unsplash.com/photo-1551882547-ff43c69e5cf0?auto=format&fit=crop&w=800&q=80', // Hotel Building
        'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80', // Grand Hotel
        'https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=800&q=80', // Modern Hotel
        'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?auto=format&fit=crop&w=800&q=80', // Lobby
        'https://images.unsplash.com/photo-1564501049412-61c2a3083791?auto=format&fit=crop&w=800&q=80', // Bedroom
        'https://images.unsplash.com/photo-1561501900-3701fa6a0864?auto=format&fit=crop&w=800&q=80', // Beachfront
        'https://images.unsplash.com/photo-1521782725630-a15a61c2f702?auto=format&fit=crop&w=800&q=80', // Spa/Wellness
        'https://images.unsplash.com/photo-1496417263034-38ec4f0b665a?auto=format&fit=crop&w=800&q=80'  // Exterior
    ],
    packages: [
        'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?auto=format&fit=crop&w=800&q=80', // Adventure
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80', // Beach
        'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=800&q=80', // Island
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80', // Mountain Trip
        'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=800&q=80', // Road Trip
        'https://images.unsplash.com/photo-1527631746610-bca00a040d60?auto=format&fit=crop&w=800&q=80', // Greece
        'https://images.unsplash.com/photo-1432821596592-e2c18b78144f?auto=format&fit=crop&w=800&q=80', // Hiking
        'https://images.unsplash.com/photo-1473116763249-2faaef81ccda?auto=format&fit=crop&w=800&q=80', // Tropical
        'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80', // Paris/City
        'https://images.unsplash.com/photo-1488646953014-85cb44e25828?auto=format&fit=crop&w=800&q=80'  // Luggage/Plan
    ],
    activities: [
        'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=800&q=80', // Hot air balloon
        'https://images.unsplash.com/photo-1502680390469-be75c86b636f?auto=format&fit=crop&w=800&q=80', // Surfing
        'https://images.unsplash.com/photo-1526772662000-3f88f10405ff?auto=format&fit=crop&w=800&q=80', // Hiking path
        'https://images.unsplash.com/photo-1530549387633-f71af9941f17?auto=format&fit=crop&w=800&q=80', // Kayaking
        'https://images.unsplash.com/photo-1523592121529-f6d1ebee57a2?auto=format&fit=crop&w=800&q=80', // Photography
        'https://images.unsplash.com/photo-1464618663641-bbdd760ae84a?auto=format&fit=crop&w=800&q=80', // Walking
        'https://images.unsplash.com/photo-1534313314376-a72289b6181e?auto=format&fit=crop&w=800&q=80', // Paragliding
        'https://images.unsplash.com/photo-1517154421773-0529f29ea451?auto=format&fit=crop&w=800&q=80', // Temple/Culture
        'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?auto=format&fit=crop&w=800&q=80', // Bus/Sightseeing
        'https://images.unsplash.com/photo-1551632811-561732d1e306?auto=format&fit=crop&w=800&q=80'  // Forest Walk
    ]
};

/**
 * GLOBAL HELPER: Handle Image Load Errors
 * Randomly picks a high-quality fallback image based on category.
 */
window.handleImageError = function (imgElement, category) {
    if (!imgElement) return;

    // Prevent infinite recursion if fallback also fails
    if (imgElement.dataset.fallbackTriggered) {
        imgElement.src = 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=2021&auto=format&fit=crop';
        return;
    }

    const categoryImages = window.FALLBACK_IMAGES[category] || window.FALLBACK_IMAGES.packages;
    const randomIndex = Math.floor(Math.random() * categoryImages.length);
    const fallbackUrl = categoryImages[randomIndex];

    console.warn(`Image load failed for category [${category}]. Applying fallback...`);

    imgElement.src = fallbackUrl;
    imgElement.dataset.fallbackTriggered = 'true';
};

/**
 * GLOBAL HELPER: Get Public Image URL
 * Safely handles full URLs, Supabase Storage paths, and null values.
 */
window.getPublicImageUrl = function (path) {
    const fallback = 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=2021&auto=format&fit=crop';
    if (!path) return fallback;

    // 1. Handle Full Public URLs
    if (path.startsWith('http') || path.startsWith('//') || path.startsWith('https')) {
        return path;
    }

    // 2. Handle Supabase Storage Paths
    try {
        if (window.supabaseClient && window.supabaseClient.storage) {
            const { data } = window.supabaseClient.storage
                .from('package-images')
                .getPublicUrl(path);
            return data?.publicUrl || fallback;
        }
    } catch (err) {
        console.error("Error generating public URL:", err);
    }

    return fallback;
};

/**
 * GLOBAL HELPER: Fix Image Paths
 * Simple fallback for legacy items not using the storage system.
 */
window.fixImagePath = function (path) {
    if (!path) return 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=2021&auto=format&fit=crop';
    if (path.startsWith('http') || path.startsWith('//')) return path;

    // Convert relative if in pages/
    if (window.location.pathname.includes('/pages/') && !path.startsWith('../') && path.startsWith('assets/')) {
        return '../' + path;
    }
    return path;
};

// Initialize on page load
document.addEventListener('DOMContentLoaded', function () {
    // 1. Check for saved user (this can run immediately as it doesn't depend on home content)
    checkSavedUser();

    // 2. Load Core Components
    if (window.layoutEngine) {
        // Load Navbar
        window.layoutEngine.load('navbar-container', 'components/navbar.html', initializeNavbar);

        // Load Footer
        window.layoutEngine.load('footer-container', 'components/footer.html');

        // Load Main Content (Only for index.html/Root)
        const mainContainer = document.getElementById("main-content");
        const path = window.location.pathname;
        const isRoot = path.endsWith('index.html') || path.endsWith('/') || !path.includes('.html');

        if (mainContainer && isRoot) {
            window.layoutEngine.load('main-content', 'pages/home.html', initializeHome);
        } else {
            // If not root, but hero carousel/home components exist, initialize them
            initializeHome();
        }
    }
});

// Initialize Home Page Components (Called by layout.js after loading content)
function initializeHome() {
    // Set minimum date for booking to today
    const today = new Date().toISOString().split('T')[0];
    const bookingDate = document.getElementById('travelDate'); // Updated ID
    if (bookingDate) {
        bookingDate.min = today;
        bookingDate.value = today;
    }

    // Initialize carousel with premium settings
    const heroCarouselElement = document.getElementById('heroCarousel');
    if (heroCarouselElement) {
        // Stop any existing instance
        const existing = bootstrap.Carousel.getInstance(heroCarouselElement);
        if (existing) existing.dispose();

        new bootstrap.Carousel(heroCarouselElement, {
            interval: 5000,
            wrap: true,
            pause: 'hover',
            touch: true,
            ride: 'carousel'
        });

        // Ensure it starts
        const carousel = bootstrap.Carousel.getInstance(heroCarouselElement);
        if (carousel) carousel.cycle();
    }

    // Initialize gallery images
    if (typeof initializeGallery === 'function') initializeGallery();

    // Add hover effects for carousel arrows
    setupCarouselHover();

    // Setup customize package cost calculator
    if (typeof setupCostCalculator === 'function') setupCostCalculator();

    // Fetch dynamic content if containers exist
    // This is now handled in home.js for better modularity
}

// Interactive Hover Effects for Carousel Controls
function setupCarouselHover() {
    const prevBtn = document.querySelector('.carousel-control-prev');
    const nextBtn = document.querySelector('.carousel-control-next');
    const carouselItems = document.querySelectorAll('.carousel-item');

    if (!prevBtn || !nextBtn) return;

    [prevBtn, nextBtn].forEach(btn => {
        btn.addEventListener('mouseenter', () => {
            const icon = btn.querySelector('.carousel-control-prev-icon, .carousel-control-next-icon');
            if (icon) {
                icon.style.transform = 'scale(1.2)';
                icon.style.backgroundColor = 'rgba(255, 103, 0, 0.9)'; // Orange accent
                icon.style.boxShadow = '0 0 15px rgba(255, 103, 0, 0.5)';
            }
        });

        btn.addEventListener('mouseleave', () => {
            const icon = btn.querySelector('.carousel-control-prev-icon, .carousel-control-next-icon');
            if (icon) {
                icon.style.transform = 'scale(1)';
                icon.style.backgroundColor = 'rgba(0, 0, 0, 0.3)';
                icon.style.boxShadow = 'none';
            }
        });
    });
}

// Function to show notification
function showNotification(message, type = 'info') {
    // Remove existing notifications
    const existingNotifications = document.querySelectorAll('.notification');
    existingNotifications.forEach(notification => notification.remove());

    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification alert alert-${type} alert-dismissible fade show`;
    notification.innerHTML = `
        ${message}
        <button type="button" class="btn-close" onclick="this.parentElement.remove()"></button>
    `;

    // Add to body
    document.body.appendChild(notification);

    // Auto remove after 5 seconds
    setTimeout(() => {
        if (notification.parentElement) {
            notification.remove();
        }
    }, 5000);
}

// Function to book a package
function bookPackage(packageName, price, packageId = null) {
    if (!Auth.isLoggedIn()) {
        showNotification("Please login to book a package.", "warning");
        setTimeout(() => {
            const isPagesDir = window.location.pathname.includes("/pages/");
            window.location.href = isPagesDir ? "login.html" : "pages/login.html";
        }, 1500);
        return;
    }

    // Determine path based on current location
    const isPagesDir = window.location.pathname.includes("/pages/");
    const basePath = isPagesDir ? "booking.html" : "pages/booking.html";

    let url = `${basePath}?package=${encodeURIComponent(packageName)}&price=${price}`;
    if (packageId) {
        url += `&package_id=${packageId}`;
    }
    window.location.href = url;
}

/**
 * Global Helper for Protected Links (e.g., Customize Package)
 */
window.checkLoginAndRedirect = function (url, actionName = "access this feature") {
    const isPagesDir = window.location.pathname.includes("/pages/");

    if (!Auth.isLoggedIn()) {
        showNotification(`Please login to ${actionName}.`, "warning");
        setTimeout(() => {
            window.location.href = isPagesDir ? "login.html" : "pages/login.html";
        }, 1500);
        return false;
    }

    // Fix path resolution if the URL is relative to root (starting with pages/)
    let targetUrl = url;
    if (isPagesDir && url.startsWith('pages/')) {
        targetUrl = url.replace('pages/', '');
    } else if (!isPagesDir && !url.startsWith('pages/') && url !== 'index.html' && !url.startsWith('http') && !url.startsWith('/')) {
        targetUrl = 'pages/' + url;
    }

    window.location.href = targetUrl;
    return true;
};

// Function to book winter package
function bookWinterPackage(button) {
    const packageName = button.getAttribute('data-package');
    const price = parseInt(button.getAttribute('data-price'));
    const packageId = button.getAttribute('data-id'); // Allow ID
    const discount = parseInt(button.getAttribute('data-discount'));
    const discountedPrice = price - (price * discount / 100);

    bookPackage(packageName, discountedPrice, packageId);
}

// Function to book destination
function bookDestination(button) {
    const packageName = button.getAttribute('data-package');
    const price = parseInt(button.getAttribute('data-price'));
    const packageId = button.getAttribute('data-id'); // Allow ID

    bookPackage(packageName, price, packageId);
}

// REMOVED submitBookingForm as we now use handleBookingSubmit from booking.js

// Function to handle Contact Form Submission
async function submitContactForm(event) {
    event.preventDefault();

    const name = document.getElementById('contactName').value;
    const email = document.getElementById('contactEmail').value;
    const subject = document.getElementById('contactSubject').value;
    const message = document.getElementById('contactMessage').value;
    const btn = event.target.querySelector('button');

    // Loading State
    const originalText = btn.innerHTML;
    btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Sending...';
    btn.disabled = true;

    try {
        const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
        const payload = {
            u_id: user ? user.id : null,
            name: name,
            email: email,
            subject: subject,
            message: message
        };

        const { error } = await window.supabaseClient
            .from('contact')
            .insert([payload]);

        if (error) throw error;

        showNotification('Message sent successfully! We will get back to you soon.', 'success');
        event.target.reset();

    } catch (error) {
        console.error('Error sending message:', error);
        showNotification('Failed to send message. Please try again.', 'danger');
    } finally {
        btn.innerHTML = originalText;
        btn.disabled = false;
    }
}

// Function to handle login
function handleLogin(event) {
    event.preventDefault(); r

    const email = document.getElementById('loginEmail').value;
    const password = document.getElementById('loginPassword').value;
    const isAdmin = currentUserType === 'admin';
    const adminCode = isAdmin ? document.getElementById('adminAccessCode').value : '';

    // Demo credentials check
    let isValid = false;
    let userName = '';

    if (isAdmin) {
        if (email === 'admin@tripzaa.com' && (password === 'admin' || password === 'admin123')) {
            isValid = true;
            userName = 'Admin';
        } else if (email === 'admin@tripzaa.com' && password === 'admin789') {
            isValid = true;
            userName = 'Admin';
        }
    } else {
        if (email === 'customer@demo.com' && password === 'demo123') {
            isValid = true;
            userName = 'Demo Customer';
        } else if (email && password) {
            // Allow any email/password for demo
            isValid = true;
            userName = email.split('@')[0];
        }
    }

    if (isValid) {
        currentUser = { id: -1, email, name: userName, type: currentUserType, firstName: userName.split(' ')[0] || 'Demo' };

        // Save to localStorage if remember me is checked
        if (document.getElementById('rememberMe').checked) {
            localStorage.setItem('tripzaa_current_user', JSON.stringify(currentUser));
        }

        showNotification(`Welcome back, ${userName}!`, 'success');

        // Close modal
        const authModalElement = document.getElementById('authModal');
        if (authModalElement) {
            const authModal = bootstrap.Modal.getInstance(authModalElement);
            authModal.hide();
        }

        // Update UI for logged in user
        updateLoginUI();
    } else {
        showNotification('Invalid login credentials. Please try again.', 'danger');
    }
}

// Function to handle signup
function handleSignup(event) {
    event.preventDefault();

    const firstName = document.getElementById('signupFirstName').value;
    const lastName = document.getElementById('signupLastName').value;
    const email = document.getElementById('signupEmail').value;
    const password = document.getElementById('signupPassword').value;
    const confirmPassword = document.getElementById('confirmPassword').value;
    const userType = document.getElementById('signupUserType').value;

    // Basic validation
    if (password !== confirmPassword) {
        showNotification('Passwords do not match!', 'danger');
        return;
    }

    if (userType === 'employee') {
        const employeeCode = document.getElementById('employeeCode').value;
        if (!employeeCode) {
            showNotification('Employee code is required!', 'danger');
            return;
        }
    }

    // Create user object
    currentUser = {
        name: `${firstName} ${lastName}`,
        email: email,
        type: userType
    };

    // Save to localStorage
    localStorage.setItem('tripzaa_current_user', JSON.stringify(currentUser));

    showNotification(`Account created successfully! Welcome ${firstName}!`, 'success');

    // Close modal
    const authModalElement = document.getElementById('authModal');
    if (authModalElement) {
        const authModal = bootstrap.Modal.getInstance(authModalElement);
        authModal.hide();
    }

    // Update UI
    updateLoginUI();
}

// Function to check saved user
function checkSavedUser() {
    const savedUser = localStorage.getItem('tripzaa_current_user');
    if (savedUser) {
        currentUser = JSON.parse(savedUser);
        updateLoginUI();
    }
}

// Function to update login UI
function updateLoginUI() {
    const loginButton = document.querySelector('[data-bs-target="#authModal"]');
    if (loginButton && currentUser) {
        loginButton.innerHTML = `<i class="fas fa-user me-1"></i>${currentUser.name}`;
        loginButton.classList.remove('btn-outline-light');
        loginButton.classList.add('btn-light', 'text-dark');

        // Add logout functionality
        loginButton.onclick = function () {
            if (confirm('Are you sure you want to logout?')) {
                logout();
            }
        };
    }
}

// Function to logout
function logout() {
    currentUser = null;
    localStorage.removeItem('tripzaa_current_user');

    const loginButton = document.querySelector('[data-bs-target="#authModal"]');
    if (loginButton) {
        loginButton.innerHTML = '<i class="fas fa-sign-in-alt me-1"></i>Login / Signup';
        loginButton.classList.remove('btn-light', 'text-dark');
        loginButton.classList.add('btn-outline-light');

        // Reset onclick
        loginButton.onclick = null;
        loginButton.setAttribute('data-bs-toggle', 'modal');
        loginButton.setAttribute('data-bs-target', '#authModal');
    }

    showNotification('Logged out successfully!', 'info');
}

// Function to switch authentication forms
function switchAuthForm(formType) {
    const loginForm = document.getElementById('loginForm');
    const signupForm = document.getElementById('signupForm');
    const modalTitle = document.getElementById('authModalLabel');

    if (formType === 'signup') {
        loginForm.classList.add('d-none');
        signupForm.classList.remove('d-none');
        modalTitle.textContent = 'Create Account';
    } else {
        signupForm.classList.add('d-none');
        loginForm.classList.remove('d-none');
        modalTitle.textContent = 'Login';
    }
}

// Function to toggle user type in login
function toggleUserType(type) {
    currentUserType = type;
    const cards = document.querySelectorAll('.user-type-card');
    cards.forEach(card => card.classList.remove('active'));

    const activeCard = document.querySelector(`.user-type-card[onclick="toggleUserType('${type}')"]`);
    if (activeCard) activeCard.classList.add('active');

    // Show/hide admin code field
    const adminCodeContainer = document.getElementById('adminCodeContainer');
    if (adminCodeContainer) {
        if (type === 'admin') {
            adminCodeContainer.classList.remove('d-none');
            document.getElementById('adminAccessCode').required = true;
        } else {
            adminCodeContainer.classList.add('d-none');
            document.getElementById('adminAccessCode').required = false;
        }
    }
}

// Function to toggle user type in signup
function toggleSignupUserType() {
    const userType = document.getElementById('signupUserType').value;
    const employeeCodeContainer = document.getElementById('employeeCodeContainer');

    if (employeeCodeContainer) {
        if (userType === 'employee') {
            employeeCodeContainer.classList.remove('d-none');
            document.getElementById('employeeCode').required = true;
        } else {
            employeeCodeContainer.classList.add('d-none');
            document.getElementById('employeeCode').required = false;
        }
    }
}

// Service Templates and Gallery Data... (truncated options for brevity as they are unchanged)
// ... (Keeping rest of file)


// --- Source: layout.js (Legacy logic removed, now using layoutEngine) ---

function initializeNavbar() {
    // 1. Highlight Active Link
    const currentPath = window.location.pathname.split("/").pop() || "index.html";
    const navLinks = document.querySelectorAll(".nav-link");

    navLinks.forEach(link => {
        const linkPath = link.getAttribute("href");
        if (linkPath && (linkPath === currentPath || linkPath.endsWith(currentPath))) {
            link.classList.add("active");
        }
    });

    // 2. Scroll & Transparency Effect
    const navbar = document.querySelector(".navbar");
    if (navbar) {
        // Only allow transparency on Home page
        const isHomePage = currentPath === "index.html" || currentPath === "home.html" || currentPath === "" || currentPath === "/";
        if (isHomePage) {
            navbar.classList.add("navbar-transparent");
        }

        window.addEventListener("scroll", () => {
            if (window.scrollY > 50) {
                navbar.classList.add("scrolled");
            } else {
                navbar.classList.remove("scrolled");
            }
        });
    }
    // 3. Render Auth Buttons
    if (typeof checkAuthAndRender === "function") {
        checkAuthAndRender();
    }
}

// --- Path Mapping (Legacy fixContentPaths removed) ---

function checkAuthAndRender() {
    const authSection = document.getElementById("nav-auth-section");
    if (!authSection) return;

    if (typeof Auth === 'undefined') {
        const attempts = parseInt(authSection.getAttribute('data-attempts') || '0');
        if (attempts < 20) {
            authSection.setAttribute('data-attempts', attempts + 1);
            setTimeout(checkAuthAndRender, 100);
        }
        return;
    }

    const isPagesDir = window.location.pathname.includes("/pages/");
    const pagePrefix = isPagesDir ? "" : "pages/";

    const customizeBtn = `
        <a href="${pagePrefix}customPackage.html" class="btn btn-custom-package rounded-pill px-4 py-2 fw-bold text-decoration-none d-flex align-items-center gap-2">
            <i class="fas fa-puzzle-piece"></i> Customize
        </a>
    `;

    try {
        if (Auth.isLoggedIn()) {
            const user = Auth.getCurrentUser();
            const initial = (user && user.firstName) ? user.firstName.charAt(0).toUpperCase() : 'U';
            const name = (user && user.firstName) ? user.firstName : 'User';

            const profileDropdown = `
            <div class="dropdown">
                <button class="btn btn-profile-navbar dropdown-toggle d-flex align-items-center gap-2 rounded-pill px-3 py-2" type="button" id="profileDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                    <div class="position-relative">
                        <div class="text-white rounded-circle d-flex align-items-center justify-content-center shadow-sm" style="width: 32px; height: 32px; font-weight: bold; background-color: #FF6700;">
                            ${initial}
                        </div>
                        <span id="nav-notif-dot" class="position-absolute top-0 start-100 translate-middle p-1 bg-danger border border-light rounded-circle d-none">
                            <span class="visually-hidden">New alerts</span>
                        </span>
                    </div>
                    <span class="d-none d-lg-inline fw-bold user-name-text">${name}</span>
                </button>
                <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0" aria-labelledby="profileDropdown" style="border-radius: 15px; margin-top: 10px;">
                    <li><a class="dropdown-item py-2" href="${pagePrefix}profile.html"><i class="fas fa-user-circle me-2" style="color: #FF6700;"></i>My Profile</a></li>
                    <li><a class="dropdown-item py-2" href="${pagePrefix}myBooking.html"><i class="fas fa-ticket-alt me-2 text-success"></i>My Bookings</a></li>
                    <li>
                        <a class="dropdown-item py-2 d-flex justify-content-between align-items-center" href="${pagePrefix}notifications.html">
                            <span><i class="fas fa-bell me-2 text-info"></i>Notifications</span>
                            <span class="badge bg-danger rounded-pill d-none" id="nav-notif-count">0</span>
                        </a>
                    </li>
                    ${(user.role === 'admin' || user.role === 'Admin' || user.type === 'admin') ? `<li><a class="dropdown-item py-2" href="${pagePrefix}admin/dashboard.html"><i class="fas fa-tachometer-alt me-2 text-warning"></i>Admin Dashboard</a></li>` : ''}
                    <li><hr class="dropdown-divider"></li>
                    <li><a class="dropdown-item py-2 text-danger" href="#" onclick="Auth.logout()"><i class="fas fa-sign-out-alt me-2"></i>Logout</a></li>
                </ul>
            </div>
            `;
            authSection.innerHTML = customizeBtn + profileDropdown;

            // Fetch Unread Count
            updateNavNotifBadge(user.id || user.u_id);
        } else {
            const loginBtn = `
            <a href="${pagePrefix}login.html" class="btn btn-login rounded-pill px-4 py-2 fw-bold text-decoration-none d-flex align-items-center gap-2">
                <i class="fas fa-sign-in-alt"></i> Login
            </a>
            `;
            authSection.innerHTML = customizeBtn + loginBtn;
        }
    } catch (error) {
        console.error("Auth render error:", error);
    }
}


// --- Source: Service Booking Logic ---
window.submitServiceRequest = async function (type) {
    if (!Auth.isLoggedIn()) {
        alert("Please login to book a service.");
        window.location.href = 'login.html';
        return;
    }

    const user = Auth.getCurrentUser();
    let payload = {
        u_id: user.id || user.u_id,
        service_type: '',
        status: 'Inquiry'
    };

    try {
        if (type === 'flight') {
            payload.service_type = 'Flight';
            payload.origin = document.getElementById('flightFrom').value;
            payload.destination = document.getElementById('flightTo').value;
            payload.travel_date = document.getElementById('flightDate').value;
            payload.return_date = document.getElementById('flightReturnDate').value || null;
            payload.passengers_count = parseInt(document.getElementById('flightPassengers').value);
            payload.class_category = document.getElementById('flightClass').value;
            payload.details_json = JSON.stringify({});

        } else if (type === 'hotel') {
            payload.service_type = 'Hotel';
            payload.destination = document.getElementById('hotelCity').value;
            payload.travel_date = document.getElementById('hotelCheckin').value; // Mapped to Check-in
            payload.return_date = document.getElementById('hotelCheckout').value; // Mapped to Check-out
            payload.passengers_count = parseInt(document.getElementById('hotelGuests').value);
            payload.class_category = document.getElementById('hotelRating').value;
            payload.details_json = JSON.stringify({});

        } else if (type === 'cab') {
            payload.service_type = 'Cab';
            payload.origin = document.getElementById('cabPickup').value;
            payload.destination = document.getElementById('cabDrop').value;
            payload.travel_date = document.getElementById('cabDate').value;
            payload.passengers_count = parseInt(document.getElementById('cabPassengers').value);
            payload.class_category = document.getElementById('cabType').value;

            // Store Time in JSON details
            const time = document.getElementById('cabTime') ? document.getElementById('cabTime').value : '';
            payload.details_json = JSON.stringify({ pickup_time: time });
        } else if (type === 'custom') {
            window.location.href = 'pages/customPackage.html';
            return;
        }

        const { error } = await window.supabaseClient
            .from('services_booking')
            .insert([payload]);

        if (error) throw error;

        alert('Service Request Submitted Successfully! Our team will contact you shortly.');

        // Close Modal
        const modalId = type === 'flight' ? '#flightModal' :
            type === 'hotel' ? '#hotelModal' :
                type === 'cab' ? '#transportModal' : '';
        if (modalId) {
            const modalEl = document.querySelector(modalId);
            const modalInstance = bootstrap.Modal.getInstance(modalEl);
            if (modalInstance) modalInstance.hide();
        }

    } catch (err) {
        console.error("Service Booking Error:", err);
        alert("Failed to submit request: " + err.message);
    }
};


// --- Source: Home Dynamic Content Logic ---

//fetchPackagesForHome removed - handled in home.js

//renderPackages removed - handled in home.js


async function updateNavNotifBadge(userId) {
    if (!userId || !window.supabaseClient) return;
    try {
        const { count, error } = await window.supabaseClient
            .from('notifications')
            .select('*', { count: 'exact', head: true })
            .eq('u_id', userId)
            .eq('is_read', false);

        if (error) throw error;

        const dot = document.getElementById('nav-notif-dot');
        const badge = document.getElementById('nav-notif-count');

        if (count > 0) {
            if (dot) dot.classList.remove('d-none');
            if (badge) {
                badge.innerText = count;
                badge.classList.remove('d-none');
            }
        }
    } catch (e) {
        console.warn("Notif Badge Error:", e);
    }
}



