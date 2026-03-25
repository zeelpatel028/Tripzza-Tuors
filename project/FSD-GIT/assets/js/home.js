
// --- Source: packages-display.js ---
// Fetch and Display Packages dynamically from Supabase

// Initialize on load or immediately if already loaded
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', fetchPackages);
} else {
    fetchPackages();
}

let packagesData = []; // Store globally for filtering

async function fetchPackages() {
    const container = document.getElementById('packagesContainer');
    const winterContainer = document.getElementById('winterPackagesContainer');
    const domesticContainer = document.getElementById('star-packages-container');
    const filterContainer = document.getElementById('categoryFilters');

    try {
        // 1. Fetch Packages
        const { data: packages, error } = await window.supabaseClient
            .from('package_details')
            .select('*, hotel(*)')
            // .eq('is_active', true) // Removed to show all 137 packages as requested
            .order('p_id', { ascending: true });

        if (error) throw error;

        // 2. Fetch Booking Counts for "Booked" badge
        let bookingCounts = {};
        try {
            const { data: bookings } = await window.supabaseClient
                .from('booking')
                .select('p_id');

            if (bookings) {
                bookings.forEach(b => {
                    if (b.p_id) {
                        bookingCounts[b.p_id] = (bookingCounts[b.p_id] || 0) + 1;
                    }
                });
            }
        } catch (notifErr) {
            console.warn("Could not fetch booking counts:", notifErr);
        }

        // Transform DB data to frontend format
        packagesData = packages.map(p => ({
            id: p.p_id,
            name: p.p_name || p.name || 'Premium Tour',
            location: p.p_city || p.city_name || 'India',
            category: p.category || 'Holiday',
            type: p.p_type || 'Family',
            badges: (p.offer_price && p.per_person_price && p.offer_price < p.per_person_price) ? ['Sale'] : [],
            price: p.offer_price && p.offer_price > 0 ? parseFloat(p.offer_price) : parseFloat(p.per_person_price || 0),
            originalPrice: parseFloat(p.per_person_price || 0),
            discount: (p.offer_price && p.per_person_price && p.offer_price < p.per_person_price)
                ? Math.round(((p.per_person_price - p.offer_price) / p.per_person_price) * 100) + '%'
                : '0%',
            duration: (p.nights || p.days) ? `${p.nights || 0}N / ${p.days || 0}D` : '4N / 5D',
            days: p.days || 0,
            nights: p.nights || 0,
            image: window.fixImagePath(p.image_url) || "https://images.unsplash.com/photo-1469854523086-cc02fe5d8800",
            description: p.description || 'Experience the beauty of this destination with our curated package.',
            hotel_stars: p.hotel_stars || 3,
            hotel: p.hotel && p.hotel.length > 0 ? p.hotel[0] : null,
            itinerary: [],
            bookedCount: bookingCounts[p.p_id] || 0
        }));

        // 3. Render General Container (if exists, e.g. on full tour page)
        if (container) {
            renderPackages(packagesData);
        }

        // 4. Render Winter Special Section (IDs 258, 259, 260, 261)
        if (winterContainer) {
            const targetIds = [258, 259, 260, 261];
            let winterPackages = packagesData.filter(p => targetIds.includes(parseInt(p.id)) || targetIds.includes(String(p.id)));

            // Fallback to keyword search if specific IDs not found
            if (winterPackages.length === 0) {
                const winterKeywords = ['winter', 'snow', 'manali', 'kashmir', 'shimla', 'switzerland', 'north india'];
                winterPackages = packagesData.filter(p =>
                    (p.category && p.category.toLowerCase().includes('winter')) ||
                    winterKeywords.some(key => p.name.toLowerCase().includes(key)) ||
                    winterKeywords.some(key => p.location.toLowerCase().includes(key))
                ).slice(0, 4);
            }

            renderPackages(winterPackages, 'winterPackagesContainer', false);
        }

        // 5. Render Domestic Packages (star-packages-container)
        if (domesticContainer) {
            const domesticPackages = packagesData
                .filter(p => p.category && !p.category.toLowerCase().includes('international'))
                .sort((a, b) => (b.bookedCount || 0) - (a.bookedCount || 0))
                .slice(0, 3);
            renderPackages(domesticPackages, 'star-packages-container', false);
        }


        // 7. Render Filters
        if (filterContainer) {
            const categories = ['All', ...new Set(packagesData.map(p => p.category))];
            filterContainer.innerHTML = categories.map(cat => `
                <li class="nav-item mx-1">
                    <button class="nav-link fw-bold ${cat === 'All' ? 'active' : ''}" 
                            onclick="filterPackages('${cat}')">
                        ${cat === 'All' ? '<i class="fas fa-globe me-2"></i>All Tours' : `<i class="fas fa-tag me-2"></i>${cat}`}
                    </button>
                </li>
            `).join('');
        }

    } catch (err) {
        window.handleSupabaseError(err, 'Fetch Packages');
        if (container) container.innerHTML = '<div class="alert alert-danger">Failed to load packages. Please check your connection.</div>';
    }
}

window.filterPackages = function (category) {
    // Update active button
    const buttons = document.querySelectorAll('#categoryFilters .nav-link');
    buttons.forEach(btn => {
        if (btn.textContent.includes(category) || (category === 'All' && btn.textContent.includes('All Tours'))) {
            btn.classList.add('active');
        } else {
            btn.classList.remove('active');
        }
    });

    let filtered;
    if (category === 'All') {
        filtered = packagesData;
    } else {
        filtered = packagesData.filter(p => p.category === category);
    }
    renderPackages(filtered);
};



function renderWinterPackages(data) {
    // Winter packages now use the SAME structure because the user said "make package like this img"
    // and showed a generic card that applies well to all.
    // However, if the user specifically wanted the Home Page UI for Winter and THIS UI for others,
    // that might be conflicting. But typically "make package like this" implies uniformity.
    // Let's apply the NEW design to ALL cards for consistency and premium look, unless strictly requested otherwise.
    // The previous request was "Winter Special UI to Home Page". 
    // This NEW request seems to override or evolve that: "make package like this img" (referring to key features).
    // The image provided looks like a cleaner version of the winter cards anyway.

    // I will use one unified render function for consistency, or update both to match the quality.
    // Let's update `renderWinterPackages` to also look great, or just redirect to general `renderPackages`.
    renderPackages(data, 'winterPackagesContainer', false);
}

function renderPackages(packagesData, containerId = 'packagesContainer', showItinerary = true) {
    const container = document.getElementById(containerId);
    if (!container) return;

    container.innerHTML = packagesData.map(pkg => {
        const hPrice = pkg.hotel ? parseFloat(pkg.hotel.price || 0) : 0;
        const totalPrice = pkg.price + hPrice;
        const totalOriginal = pkg.originalPrice + hPrice;
        const hasDiscount = pkg.originalPrice > pkg.price;

        const hotelName = pkg.hotel ? pkg.hotel.hotel_name : 'Premium Hotel';
        const roomType = pkg.hotel ? pkg.hotel.room_type : 'Deluxe Room';
        const mealPlan = pkg.hotel ? pkg.hotel.meal_plan : 'Selected Meals';
        const discountPercentage = hasDiscount ? Math.round(((totalOriginal - totalPrice) / totalOriginal) * 100) : 0;

        const isWinterSection = containerId === 'winterPackagesContainer';
        const bCount = pkg.bookedCount || 0;

        const colClass = containerId === 'winterPackagesContainer' ? 'col-lg-3 col-md-6 mb-4' : 'col-lg-4 col-md-6 mb-4';

        return `
        <div class="${colClass}">
            <div class="card package-card-v2 border-0 shadow-sm rounded-4 overflow-hidden h-100">
                <div class="card-img-container" style="height: 220px; position: relative;">
                    <img src="${pkg.image}" class="w-100 h-100 object-fit-cover" alt="${pkg.name}" 
                         onerror="this.src='https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=400&q=80'">
                    ${isWinterSection ? `<div class="card-badge-v2 bg-primary">Winter Special</div>` : ''}
                    ${hasDiscount ? `<div class="card-badge-v2 bg-danger" style="${isWinterSection ? 'top: 45px;' : ''}">${discountPercentage}% OFF</div>` : (pkg.category === 'Honeymoon' ? '<div class="card-badge-v2 bg-success">Best Seller</div>' : '')}
                </div>
                
                <div class="card-body p-3 d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h5 class="card-title fw-bold mb-0 text-dark" style="font-size: 1.1rem; line-height: 1.3;">${pkg.name}</h5>
                        <span class="badge bg-light text-primary border border-primary-subtle rounded-pill px-2 py-1" style="font-size: 0.75rem;">${pkg.duration}</span>
                    </div>
                    
                    <div class="inclusions-grid-v3 mb-3 p-2 bg-light rounded-3">
                        <div class="inclusion-item" style="font-size: 0.75rem;"><i class="fas fa-star text-warning"></i> ${pkg.hotel_stars} Star</div>
                        <div class="inclusion-item" style="font-size: 0.75rem;"><i class="fas fa-bed text-primary"></i> ${roomType}</div>
                        <div class="inclusion-item" style="font-size: 0.75rem;"><i class="fas fa-utensils text-success"></i> ${mealPlan}</div>
                        <div class="inclusion-item" style="font-size: 0.75rem;"><i class="fas fa-tags text-primary"></i> ${pkg.category} • ${pkg.type}</div>
                    </div>

                    <div class="sightseeing-line-v3 mb-2 small border-start border-primary border-3 ps-2">
                        <div class="text-muted" style="font-size: 0.7rem;">Stay At:</div>
                        <div class="fw-bold text-dark text-truncate">${hotelName}</div>
                    </div>

                    ${bCount > 0 ? `
                    <div class="mb-3">
                        <span class="badge bg-light text-muted border rounded-pill px-2 py-1" style="font-size: 0.7rem;">
                            <i class="fas fa-users me-1 text-primary"></i> ${bCount} happy travelers booked
                        </span>
                    </div>` : ''}
                    
                    <div class="mt-auto">
                        <div class="d-flex justify-content-between align-items-end mb-3">
                            <div>
                                <div class="small text-muted mb-0" style="font-size: 0.7rem;">Starts From</div>
                                <span class="h4 fw-bold mb-0 text-dark">₹${totalPrice.toLocaleString('en-IN')}</span>
                                <div class="small text-muted" style="font-size: 0.65rem; margin-top: -4px;">per person</div>
                            </div>
                            ${hasDiscount ? `<span class="text-muted text-decoration-line-through small mb-1" style="font-size: 0.8rem;">₹${totalOriginal.toLocaleString('en-IN')}</span>` : ''}
                        </div>
                        
                        <div class="d-grid gap-2">
                            <button onclick="bookPackage('${pkg.name}', ${totalPrice}, ${pkg.id})" class="btn btn-primary py-2 fw-bold rounded-4 shadow-sm border-0" style="background: linear-gradient(45deg, #FF6700, #FF8C00);">
                                <i class="fas fa-calendar-check me-2"></i>Book Now
                            </button>
                            ${showItinerary ? `
                            <button class="btn btn-outline-secondary btn-sm py-2 rounded-4 fw-bold shadow-sm" 
                                    style="border: 1.5px solid #64748b; color: #4b5563; transition: all 0.3s ease;" 
                                    onclick="showRoadmap(${pkg.id})">
                                <i class="fas fa-map-location-dot me-2"></i>View Itinerary
                            </button>` : ''}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    `}).join('');
}

function showRoadmap(packageId) {
    const pkg = packagesData.find(p => p.id === packageId);
    if (!pkg) return;

    const modalTitle = document.getElementById('itineraryTitle');
    const modalContent = document.getElementById('itineraryContent');
    const modalBookNow = document.getElementById('modalBookNow');

    if (modalTitle) modalTitle.innerText = `${pkg.name} - Detailed Itinerary`;
    if (modalBookNow) {
        modalBookNow.onclick = () => {
            const hPrice = pkg.hotel ? parseFloat(pkg.hotel.price || 0) : 0;
            const totalPrice = pkg.price + hPrice;
            bookPackage(pkg.name, totalPrice, pkg.id);
        };
    }
    if (modalContent) {
        // Fallback itinerary if not in DB
        const itinerary = pkg.itinerary || [
            { day: 1, title: 'Arrival & Welcome', description: `Arrive at ${pkg.location}, transfer to your premium hotel and relax.` },
            { day: 2, title: 'Local Exploration', description: `Discover the hidden gems and popular landmarks of ${pkg.location}.` },
            { day: 3, title: 'Adventure & Activities', description: 'Enjoy scenic viewpoints and participate in local cultural activities.' },
            { day: 4, title: 'Departure', description: 'Savor your last breakfast before transferring to the airport for your journey home.' }
        ];

        modalContent.innerHTML = `
            <style>
                .premium-roadmap { position: relative; padding-left: 35px; }
                .roadmap-item { position: relative; padding-bottom: 30px; border-left: 2px dashed #e2e8f0; padding-left: 30px; }
                .roadmap-item:last-child { border-left: none; padding-bottom: 0; }
                .roadmap-dot { 
                    position: absolute; left: -11px; top: 0; 
                    width: 22px; height: 22px; 
                    background: white; border: 4px solid #FF6700; 
                    border-radius: 50%; box-shadow: 0 0 10px rgba(255, 103, 0, 0.3);
                    z-index: 2;
                }
                .roadmap-day { font-size: 0.75rem; font-weight: 800; color: #FF6700; text-transform: uppercase; margin-bottom: 5px; letter-spacing: 1px; }
                .roadmap-title { font-weight: 700; color: #0B2149; margin-bottom: 8px; font-size: 1.1rem; }
                .roadmap-desc { color: #64748b; font-size: 0.95rem; line-height: 1.6; }
            </style>
            ${itinerary.map(item => `
                <div class="roadmap-item">
                    <div class="roadmap-dot"></div>
                    <div class="roadmap-day">DAY ${item.day || item.day_no || 1}</div>
                    <h6 class="roadmap-title">${item.title || item.p_name || 'Destination Visit'}</h6>
                    <p class="roadmap-desc">${item.description || item.desc || 'Enjoy the beautiful sights and local culture.'}</p>
                </div>
            `).join('')}
        `;
    }

    const modalElement = document.getElementById('itineraryModal');
    if (modalElement) {
        const modal = new bootstrap.Modal(modalElement);
        modal.show();
    }
}

// Redirect to booking with pre-filled package name
// Assuming booking.js handles the actual modal, but we might need to trigger it.
// If booking.js has a specific open function, we should use it.
// For now, consistent with existing code:
function openBookingModal(packageName) {
    // If there's a global function to open booking, use it
    // Otherwise, simulate button click or simple alert for now

    // Check if the modal exists
    const bookingModal = document.getElementById('bookingModal');
    if (bookingModal) {
        // You might want to set the package name in the form if possible
        const select = document.getElementById('packageSelect'); // Hypothetical ID
        if (select) select.value = packageName;

        const bsModal = new bootstrap.Modal(bookingModal);
        bsModal.show();
    } else {
        // Just redirect to booking page if modal not found
        window.location.href = `booking.html?package=${encodeURIComponent(packageName)}`;
    }
}





// --- Source: contact.js ---
// Contact Page Logic
document.addEventListener('DOMContentLoaded', () => {
    console.log("Contact JS Loaded");

    // Form handling if exists
    const contactForm = document.querySelector('form');
    if (contactForm) {
        contactForm.addEventListener('submit', (e) => {
            e.preventDefault();
            alert("Thank you for contacting us! We will get back to you soon.");
            contactForm.reset();
        });
    }
});


// --- Source: home.js ---
// Home Page Specific Logic
document.addEventListener('DOMContentLoaded', () => {
    console.log("Home JS Loaded");

    // Initialize Home components is handled by layout.js -> initializeHome()
    // likely relying on global functions.
    // We can ensure specific home logic is here.
});

// Since layout.js calls initializeHome(), we can define it here or alias it.
if (typeof window.initializeHome !== 'function' || window.initializeHome.toString().includes('Initializing Home from home.js') === false) {
    const originalInitHome = window.initializeHome;
    window.initializeHome = function () {
        if (typeof originalInitHome === 'function') originalInitHome();
        console.log("Initializing Home from home.js");
        fetchPackages(); // Ensure packages are fetched when home is initialized
        // Re-using logic that was in script.js specific to Home

        // 1. Date Restrictions
        const today = new Date().toISOString().split('T')[0];
        const bookingDate = document.getElementById('travelDate');
        if (bookingDate) {
            bookingDate.min = today;
            bookingDate.value = today;
        }

        // 2. Carousel
        const heroCarouselElement = document.getElementById('heroCarousel');
        if (heroCarouselElement) {
            new bootstrap.Carousel(heroCarouselElement, {
                interval: 5000,
                wrap: true,
                pause: 'hover'
            });
        }

        // 3. Any other Home specific inits
    };
}


// Function to handle booking from Winter Special (Hardcoded HTML)
window.bookWinterPackage = function (button) {
    const pkgName = button.getAttribute('data-package');
    const price = button.getAttribute('data-price');
    const image = button.closest('.card').querySelector('img').src;

    // Redirect to booking page with params
    const params = new URLSearchParams();
    params.append('package', pkgName);
    params.append('price', price);
    params.append('image', image);

    const basePath = window.location.pathname.includes('/pages/') ? 'booking.html' : 'pages/booking.html';
    window.location.href = `${basePath}?${params.toString()}`;
};

// Function to fetch and display reviews
async function fetchAndDisplayReviews() {
    const container = document.getElementById('reviews-container');
    if (!container) return;

    try {
        const { data: reviews, error } = await window.supabaseClient
            .from('reviews_ratings')
            .select(`
                rating, 
                review_text, 
                user:user_id (username), 
                package:package_id (name)
            `)
            .eq('is_approved', true) // Only show approved reviews
            .order('review_date', { ascending: false })
            .limit(4);

        if (error) {
            console.warn('Supabase fetch error (likely joins):', error);
            // If join fails (e.g. FK issue), try fetching just reviews
            const { data: simpleReviews, error: simpleError } = await window.supabaseClient
                .from('reviews_ratings')
                .select('*')
                .eq('is_approved', true)
                .limit(4);

            if (simpleError) throw simpleError;
            renderReviewCards(simpleReviews, container);
            return;
        }

        renderReviewCards(reviews, container);

    } catch (err) {
        window.handleSupabaseError(err, 'Fetch Reviews');
        // Fallback UI
        container.innerHTML = `
             <div class="col-md-6 col-lg-3">
                <div class="card h-100 shadow-sm border-0">
                    <div class="card-body">
                        <div class="mb-2"><i class="fas fa-star text-warning"></i><i class="fas fa-star text-warning"></i><i class="fas fa-star text-warning"></i><i class="fas fa-star text-warning"></i><i class="fas fa-star text-warning"></i></div>
                        <p class="card-text text-muted small fst-italic">"Excellent service! Highly recommended."</p>
                        <div class="d-flex align-items-center mt-3">
                             <div class="bg-primary rounded-circle text-white d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">T</div>
                             <div class="ms-3"><h6 class="mb-0 fw-bold small">Traveler</h6></div>
                        </div>
                    </div>
                </div>
             </div>`;
    }
}

function renderReviewCards(reviews, container) {
    if (!reviews || reviews.length === 0) {
        container.innerHTML = '<div class="col-12 text-center text-muted py-5">No reviews yet.</div>';
        return;
    }

    container.innerHTML = reviews.map((review, index) => {
        const userName = review.user?.username || 'Verified Traveler';
        const packageName = review.package?.name || 'Dream Vacation';
        const initial = userName.charAt(0).toUpperCase();
        const stars = Array(5).fill(0).map((_, i) =>
            `<i class="fas fa-star ${i < review.rating ? 'text-warning' : 'text-muted'}" style="font-size: 0.8rem;"></i>`
        ).join('');

        // Apply distinct border colors for variety
        const borders = ['border-primary', 'border-success', 'border-warning', 'border-info'];
        const borderClass = borders[index % borders.length];

        return `
            <div class="col-md-6 col-lg-3">
                <div class="card h-100 shadow-sm border-0 rounded-4 position-relative" style="transition: transform 0.3s ease; box-shadow: 0 10px 30px rgba(0,0,0,0.05) !important;" 
                     onmouseover="this.style.transform='translateY(-5px)'" 
                     onmouseout="this.style.transform='translateY(0)'">
                    
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between align-items-start mb-3">
                            <div class="bg-light rounded-circle d-flex align-items-center justify-content-center text-primary fw-bold fs-5 shadow-sm" style="width: 50px; height: 50px;">
                                ${initial}
                            </div>
                            <div class="text-end">
                                <i class="fas fa-quote-right text-muted opacity-25 fa-2x"></i>
                            </div>
                        </div>

                        <div class="mb-3">
                            ${stars}
                        </div>

                        <p class="card-text text-secondary mb-4" style="font-style: italic; min-height: 80px; font-size: 0.95rem; line-height: 1.6;">
                            "${review.review_text}"
                        </p>

                        <div class="border-top pt-3">
                            <h6 class="fw-bold mb-1 text-dark">${userName}</h6>
                            <small class="text-primary fw-semibold"><i class="fas fa-check-circle me-1"></i>${packageName}</small>
                        </div>
                    </div>
                    
                    <!-- Decorative bottom border -->
                    <div class="position-absolute bottom-0 start-0 w-100 rounded-bottom-4 ${borderClass.replace('border-', 'bg-')}" style="height: 4px;"></div>
                </div>
            </div>
        `;
    }).join('');
}

document.addEventListener('DOMContentLoaded', fetchAndDisplayReviews);

// --- Review Submission Logic ---

document.addEventListener('DOMContentLoaded', () => {
    // Star Rating Click Handler
    const stars = document.querySelectorAll('#starRatingInput i');
    const ratingInput = document.getElementById('reviewRating');

    if (stars.length > 0) {
        stars.forEach(star => {
            star.addEventListener('click', () => {
                const value = star.getAttribute('data-value');
                ratingInput.value = value;
                updateStars(value);
            });

            // Optional: Hover effect
            star.addEventListener('mouseover', () => {
                updateStars(star.getAttribute('data-value'), true);
            });

            star.addEventListener('mouseout', () => {
                updateStars(ratingInput.value || 0, false);
            });
        });
    }

    // Load Packages for Dropdown when modal opens
    const writeReviewModal = document.getElementById('writeReviewModal');
    if (writeReviewModal) {
        writeReviewModal.addEventListener('show.bs.modal', loadReviewPackages);
    }
});

function updateStars(value, isHover = false) {
    const stars = document.querySelectorAll('#starRatingInput i');
    stars.forEach(star => {
        const starVal = star.getAttribute('data-value');
        if (starVal <= value) {
            star.classList.remove('far'); // Empty
            star.classList.add('fas'); // Filled
        } else {
            star.classList.remove('fas');
            star.classList.add('far');
        }
    });
}

async function loadReviewPackages() {
    const select = document.getElementById('reviewPackage');
    if (!select || select.children.length > 1) return; // Already loaded

    try {
        const { data: packages, error } = await window.supabaseClient
            .from('package_details')
            .select('p_id, p_name')
            .order('p_name', { ascending: true })
            .limit(50);

        if (error) throw error;

        if (packages && packages.length > 0) {
            packages.forEach(pkg => {
                const option = document.createElement('option');
                option.value = pkg.p_id;
                option.textContent = pkg.p_name;
                select.appendChild(option);
            });
        } else {
            throw new Error("No packages found in DB");
        }

    } catch (err) {
        console.warn("Could not load packages from DB, using fallback list:", err);
        // Fallback Options (Popular Packages)
        const fallbackPackages = [
            { id: 1, name: 'Manali Snow Festival' },
            { id: 2, name: 'Goa Beach Escape' },
            { id: 3, name: 'Kerala Backwater Bliss' },
            { id: 4, name: 'Swiss Alps Winter Magic' },
            { id: 5, name: 'Dubai Luxury Tour' },
            { id: 6, name: 'Maldives Tropical Escape' }
        ];

        fallbackPackages.forEach(pkg => {
            const option = document.createElement('option');
            option.value = pkg.id; // Note: IDs might not match DB if mixed usage
            option.textContent = pkg.name;
            select.appendChild(option);
        });
    }
}

// Attach to window so HTML form can access it
window.submitReview = async function () {
    let user = localStorage.getItem('tripzaa_current_user');
    if (user) user = JSON.parse(user);
    const userId = user?.id; // user object has 'id' property directly from Auth.login/signup logic

    if (!userId) {
        alert("You must be logged in to submit a review.");
        window.location.href = 'login.html';
        return;
    }

    const packageId = document.getElementById('reviewPackage').value;
    const rating = document.getElementById('reviewRating').value;
    const text = document.getElementById('reviewText').value;

    if (!packageId || !rating || !text) {
        alert("Please fill all fields, including selecting a package.");
        return;
    }

    const submitBtn = document.querySelector('#reviewForm button[type="submit"]');
    const originalText = submitBtn.textContent;
    submitBtn.textContent = 'Submitting...';
    submitBtn.disabled = true;

    try {
        const { error } = await window.supabaseClient
            .from('reviews_ratings')
            .insert({
                user_id: userId,
                package_id: parseInt(packageId),
                rating: parseInt(rating),
                review_text: text,
                is_approved: true
            });

        if (error) throw error;

        // Success UI inside Modal
        const modalBody = document.querySelector('#writeReviewModal .modal-body');
        const initialContent = modalBody.innerHTML; // Save to restore later if needed (optional)

        modalBody.innerHTML = `
            <div class="text-center py-5">
                <div class="mb-3 text-success animate__animated animate__bounceIn">
                    <i class="fas fa-check-circle fa-5x"></i>
                </div>
                <h3 class="fw-bold text-success">Thank You!</h3>
                <p class="text-muted">Your review has been submitted successfully.</p>
                <button class="btn btn-primary rounded-pill px-4 mt-3" data-bs-dismiss="modal" onclick="resetReviewForm()">
                    Close
                </button>
            </div>
        `;

        // Define reset function globally or handle reload
        window.resetReviewForm = function () {
            setTimeout(() => {
                modalBody.innerHTML = initialContent; // Reset form for next time (simple reload might be better)
                // Actually, best to reload page or manually rebuild form. 
                // For now, let's just reload the page to be safe or rebuild simple logic.
                // Re-rendering the form is complex without saving it.
                // Simple fix: reload page after 500ms if user closes? 
                // Or just let them close it. Next time they open, it might be the "Thank You" message unless we reset.
                // We'll reload the form HTML from a template or just simple reload.
                location.reload();
            }, 300);
        };

        // Refresh Reviews in background
        fetchAndDisplayReviews();

    } catch (err) {
        console.error("Error submitting review:", err);
        alert("Failed to submit review. " + err.message);
        submitBtn.textContent = originalText;
    }
}

// --- Contact Form Logic (Merged from contact.html) ---
window.handleContactSubmit = async function (event) {
    event.preventDefault();
    const form = event.target;

    if (!form.checkValidity()) {
        event.stopPropagation();
        form.classList.add('was-validated');
        return;
    }

    const submitBtn = form.querySelector('button[type="submit"]');
    const originalText = submitBtn.innerHTML;

    submitBtn.disabled = true;
    submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Sending...';

    const formData = {
        full_name: document.getElementById('name').value,
        email: document.getElementById('email').value,
        phone: document.getElementById('phone').value,
        sub: document.getElementById('subject').value,
        msg: document.getElementById('message').value
    };

    // Get current user ID if logged in
    let user = localStorage.getItem('tripzaa_current_user');
    if (user) {
        try {
            user = JSON.parse(user);
            if (user && user.id) {
                formData.u_id = user.id;
            }
        } catch (e) {
            console.warn("Could not parse user data for contact form", e);
        }
    }

    try {
        const { error } = await window.supabaseClient
            .from('contact')
            .insert([formData]);

        if (error) throw error;

        alert('Thank you for contacting us! We will get back to you soon.');
        form.reset();
        form.classList.remove('was-validated');
    } catch (err) {
        console.error('Error submitting contact form:', err);
        alert('Failed to send message: ' + (err.message || 'Unknown error'));
    } finally {
        submitBtn.disabled = false;
        submitBtn.innerHTML = originalText;
    }
};

// --- Gallery Navigation Logic ---
window.openGallery = function (category) {
    // Redirect to the revamped Gallery page with a filter parameter
    const isPagesDir = window.location.pathname.includes("/pages/");
    const targetPath = isPagesDir ? "gallery.html" : "pages/gallery.html";

    // Convert generic categories to filters expected by gallery.js
    window.location.href = `${targetPath}?filter=${encodeURIComponent(category)}`;
};

window.openAllGallery = function () {
    const isPagesDir = window.location.pathname.includes("/pages/");
    const targetPath = isPagesDir ? "gallery.html" : "pages/gallery.html";
    window.location.href = targetPath;
};

// --- Our Services Interactivity ---
window.updateServicePanel = function (card) {
    // 1. Remove active class from all cards
    document.querySelectorAll('.service-card').forEach(c => c.classList.remove('active-service'));

    // 2. Add active class to clicked card
    card.classList.add('active-service');

    // 3. Get data
    const title = card.getAttribute('data-title');
    const desc = card.getAttribute('data-desc');

    // Get Icon class (first child of .icon-wrapper or .fa-*)
    const iconElement = card.querySelector('.icon-wrapper i');
    const iconClass = iconElement ? iconElement.className.replace('text-primary', '').replace('text-dark', '') : 'fas fa-star'; // Default fallback

    // Get Tags HTML
    const tagsContainer = card.querySelector('.d-flex.gap-2'); // The container with badges
    let tagsHtml = '';
    if (tagsContainer) {
        // Clone badges but change styling for the dark panel
        const badges = tagsContainer.querySelectorAll('.badge');
        badges.forEach(badge => {
            tagsHtml += `<span class="badge bg-white text-dark shadow-sm me-2">${badge.innerText}</span>`;
        });
    }

    // 4. Update Left Panel with Animation
    const titleElem = document.getElementById('service-title');
    const descElem = document.getElementById('service-desc');
    const iconElem = document.getElementById('service-icon');
    const tagsElem = document.getElementById('service-tags');

    // Simple fade out/in effect manually or using Animate.css if available (it is used in HTML)
    // We'll reset animation classes to re-trigger them

    const elements = [titleElem, descElem, iconElem, tagsElem];

    elements.forEach(el => {
        el.classList.remove('animate__fadeIn');
        void el.offsetWidth; // trigger reflow
        el.classList.add('animate__fadeIn');
    });

    if (titleElem) titleElem.innerText = title;
    if (descElem) descElem.innerText = desc;

    if (iconElem) {
        iconElem.innerHTML = `<i class="${iconClass}"></i>`;
    }

    if (tagsElem) {
        tagsElem.innerHTML = tagsHtml;
    }
};


