const PackageSystem = {
    pageSize: 12,
    currentPage: 1,
    currentFilter: 'all',
    isLoading: false,
    cache: {},

    // Filter State
    activeFilters: {
        durations: [],
        maxPrice: 500000,
        p_types: [],
        categories: [],
        stars: []
    },
    searchTimeout: null,

    async fetchPackages(category = 'all', page = 1) {
        if (this.isLoading) return { data: [], count: 0 };
        this.isLoading = true;

        const start = (page - 1) * this.pageSize;
        const end = start + this.pageSize - 1;

        let query = window.supabaseClient
            .from('package_details')
            .select('*, hotel(*)', { count: 'exact' });

        // 1. Category Filter
        if (category !== 'all') {
            if (category === 'domestic' || category === 'international') {
                query = query.eq('category', category.charAt(0).toUpperCase() + category.slice(1));
            } else {
                query = query.ilike('category', `%${category}%`);
            }
        }

        // 2. Budget Filter
        query = query.lte('per_person_price', this.activeFilters.maxPrice);

        // 3. Duration Filter (1-3, 4-6, 7+)
        if (this.activeFilters.durations.length > 0) {
            const orConditions = this.activeFilters.durations.map(range => {
                if (range === '1-3') return 'and(nights.gte.1,nights.lte.3)';
                if (range === '4-6') return 'and(nights.gte.4,nights.lte.6)';
                if (range === '7+') return 'nights.gte.7';
            }).join(',');
            query = query.or(orConditions);
        }

        // 4. Package Type Filter
        if (this.activeFilters.p_types.length > 0) {
            query = query.in('p_type', this.activeFilters.p_types);
        }

        // 5. Category Filter (Multiple)
        if (this.activeFilters.categories.length > 0) {
            query = query.in('category', this.activeFilters.categories);
        }

        // 6. Hotel Star Category Filter
        if (this.activeFilters.stars.length > 0) {
            query = query.in('hotel_stars', this.activeFilters.stars.map(s => parseInt(s)));
        }


        // query = query.eq('is_active', true); // Removed to show all packages as requested

        const { data, error, count } = await query.range(start, end);
        this.isLoading = false;

        if (error) {
            console.error('Error fetching packages:', error);
            return { data: [], count: 0 };
        }

        const mappedData = data.map(p => ({
            p_id: p.p_id,
            p_name: p.p_name,
            category: p.category,
            p_type: p.p_type || 'Family',
            p_city: p.p_city,
            days: p.days,
            nights: p.nights,
            per_person_price: p.per_person_price,
            offer_price: p.offer_price,
            description: p.description,
            image_url: window.fixImagePath(p.image_url),
            rating: (Math.random() * (5 - 4) + 4).toFixed(2),
            is_featured: p.p_id % 3 === 0,
            hotel_stars: p.hotel_stars || 3,
            hotel: p.hotel && p.hotel.length > 0 ? p.hotel[0] : null // Attach hotel data
        }));

        // Cache is removed in the provided snippet, so I'll remove it here too.
        // this.cache[cacheKey] = { data: mappedData, count };
        return { data: mappedData, count };
    },

    renderPackages(packages) {
        const container = document.getElementById('packagesContainer');
        container.innerHTML = '';


        if (packages.length === 0) {
            container.innerHTML = '<div class="col-12 text-center py-5"><h3>No packages found matching these filters.</h3></div>';
            return;
        }

        packages.forEach(pkg => {
            const card = document.createElement('div');
            card.className = 'col-12'; // Changed from 'package-card fade-in mb-4' to 'col-12' as per instruction

            // Refactor to use new field names
            const days = pkg.days || 0;
            const nights = pkg.nights || 0;
            const price = pkg.per_person_price || 0;
            const imageUrl = pkg.image_url;
            // Note: Seed data doesn't have offer_price yet, but we'll include logic for it
            const offerPrice = pkg.offer_price;
            const discount = offerPrice && price && price > offerPrice ? Math.round(((price - offerPrice) / price) * 100) : null;

            // Hotel Data Logic
            const hotel = pkg.hotel;
            const roomType = hotel ? hotel.room_type : 'Deluxe Room';
            const mealPlan = hotel ? hotel.meal_plan : 'Selected Meals';
            const hotelName = hotel ? hotel.hotel_name : 'Premium Hotel';

            card.innerHTML = `
                <div class="card package-card-v2 border-0 shadow-sm rounded-4 overflow-hidden h-100">
                    <div class="card-img-container" style="height: 220px; position: relative;">
                        <img src="${imageUrl}" class="w-100 h-100 object-fit-cover" alt="${pkg.p_name}" 
                             onerror="handleImageError(this, 'packages')">
                        ${discount ? `<div class="card-badge-v2 bg-danger">${discount}% OFF</div>` : (pkg.is_featured || pkg.category === 'Honeymoon') ? '<div class="card-badge-v2 bg-success">Best Seller</div>' : ''}
                    </div>
                    
                    <div class="card-body p-3 d-flex flex-column">
                        <div class="d-flex justify-content-between align-items-start mb-1">
                            <h5 class="card-title fw-bold mb-0 text-dark" style="font-size: 1.15rem; line-height: 1.3;">${pkg.p_name}</h5>
                            <span class="duration-badge-outline ms-2 text-nowrap">${nights}N/${days}D</span>
                        </div>
                        
                        <div class="text-muted small mb-2"><i class="fas fa-map-marker-alt me-1"></i>${nights}N ${pkg.p_city}</div>

                        <hr class="my-2 opacity-10">
                        
                        <div class="inclusions-grid-v3 mb-3">
                            <div class="inclusion-item" title="Hotel Rating"><i class="fas fa-star text-warning"></i> ${pkg.hotel_stars} Star Hotel</div>
                            <div class="inclusion-item" title="Room Type"><i class="fas fa-bed text-primary"></i> ${roomType}</div>
                            <div class="inclusion-item" title="Meal Plan"><i class="fas fa-utensils text-success"></i> ${mealPlan}</div>
                            <div class="inclusion-item" title="Type"><i class="fas fa-tags text-primary"></i> ${pkg.category} • ${pkg.p_type}</div>
                        </div>

                        <div class="sightseeing-line-v3 mb-3 text-truncate">
                            <i class="fas fa-hotel me-2 text-muted"></i> Stay at <span class="fw-semibold text-dark">${hotelName}</span>
                        </div>
                        
                        <div class="mt-auto">
                            <div class="mb-2">
                                <div class="small text-muted mb-0" style="font-size: 0.75rem;">Starts From</div>
                                <div class="d-flex align-items-baseline gap-2">
                                    <span class="h3 fw-bold mb-0 text-dark">₹${((offerPrice || price) + (hotel ? parseFloat(hotel.price || 0) : 0)).toLocaleString()}</span>
                                    ${offerPrice && price && price > offerPrice ? `<span class="text-muted text-decoration-line-through small">₹${(price + (hotel ? parseFloat(hotel.price || 0) : 0)).toLocaleString()}</span>` : ''}
                                </div>
                                <div class="small text-muted" style="font-size: 0.7rem; margin-top: -2px;">per person</div>
                            </div>
                            
                            <div class="mb-3">
                                <p class="exclusion-note mb-0" style="font-size: 0.65rem; line-height: 1.2;">
                                    <i class="fas fa-info-circle me-1"></i>Note: Transport and activity price not add this package
                                </p>
                            </div>

                            <div class="d-grid">
                                <a href="booking.html?package_id=${pkg.p_id}" class="btn btn-book-v2 py-2 fw-bold">
                                    <i class="fas fa-calendar-check me-2"></i>Book Now
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            `;
            container.appendChild(card);
        });
    },

    async viewItinerary(packageId) {
        const modalEl = document.getElementById('roadmapModal');
        const modal = new bootstrap.Modal(modalEl);
        const modalBody = document.getElementById('roadmapModalBody');

        // Loader
        modalBody.innerHTML = '<div class="d-flex justify-content-center py-5"><div class="spinner-border text-primary"></div></div>';
        modal.show();

        try {
            // Fetch live data from DB using p_id and new table name
            const { data: pkgData, error } = await window.supabaseClient
                .from('package_details') // Changed table name from 'tour_package' to 'package_details'
                .select('*')
                .eq('p_id', packageId) // Changed from 'package_id' to 'p_id'
                .single();

            if (error) throw error;
            if (!pkgData) throw new Error('Package not found');

            // Map single package
            // Map single package
            const pkg = {
                package_id: pkgData.p_id, // Corrected from package_id to p_id
                name: pkgData.p_name,     // Corrected from package_name to p_name (though schema says p_name, let's verify map)
                category: pkgData.category,
                destination_city: pkgData.p_city, // Corrected from destination_city to p_city
                duration_days: pkgData.days,
                duration_nights: pkgData.nights,
                price_per_person: pkgData.per_person_price,
                description: pkgData.description,
                thumbnail_image: window.fixImagePath(pkgData.image_url),
                hotel_type: 'Standard', // Schema doesn't have hotel_type on package, strictly via hotel table. Use default.
                meal_plan: 'Breakfast'  // Schema doesn't have meal_plan on package
            };

            document.getElementById('roadmapModalTitle').innerText = pkg.name;
            document.getElementById('roadmapBookBtn').href = `booking.html?package_id=${pkg.package_id}`;

            let html = `
                <div class="mb-4 text-center">
                    <img src="${pkg.thumbnail_image || ''}" 
                         class="img-fluid rounded mb-3" style="max-height: 200px; width: 100%; object-fit: cover;"
                         onerror="handleImageError(this, 'packages')">
                    <p class="lead text-muted">${pkg.description}</p>
                    
                    <div class="d-flex justify-content-center gap-2 mb-3 flex-wrap">
                        <span class="badge bg-info text-dark"><i class="fas fa-clock me-1"></i>${pkg.duration_days}D / ${pkg.duration_nights}N</span>
                        <span class="badge bg-secondary"><i class="fas fa-map-marker-alt me-1"></i>${pkg.destination_city}</span>
                        <span class="badge bg-light text-dark border"><i class="fas fa-hotel me-1"></i>${pkg.hotel_type}</span>
                        <span class="badge bg-light text-dark border"><i class="fas fa-utensils me-1"></i>${pkg.meal_plan}</span>
                    </div>
                </div>
                <!-- Itinerary logic simplified since table not ready yet -->
            `;

            // Check for package_itinerary table?
            // Let's try to query it if it exists.
            let itineraryHtml = '';
            const { data: itineraryData } = await window.supabaseClient
                .from('package_itinerary')
                .select('*')
                .eq('package_id', packageId)
                .order('day_number', { ascending: true });

            if (itineraryData && itineraryData.length > 0) {
                itineraryHtml += '<h5 class="mb-3 border-bottom pb-2">Itinerary</h5><div class="timeline">';
                itineraryData.forEach((day, index) => {
                    itineraryHtml += `
                        <div class="timeline-item pb-4 position-relative ps-4 text-start">
                             <div class="position-absolute start-0 top-0 translate-middle rounded-circle bg-secondary text-white d-flex align-items-center justify-content-center" style="width: 25px; height: 25px; font-size: 12px;">${day.day_number}</div>
                            <h6 class="fw-bold text-dark mb-1">${day.day_title || 'Day ' + day.day_number}</h6>
                            <p class="text-muted small mb-0">${day.activity_details}</p>
                        </div>
                    `;
                });
                itineraryHtml += '</div>';
            } else {
                // Fallback
                itineraryHtml += '<div class="alert alert-info">Detailed itinerary coming soon. Contact us for full schedule.</div>';
            }

            modalBody.innerHTML = html + itineraryHtml;

        } catch (err) {
            console.error(err);
            modalBody.innerHTML = '<div class="alert alert-danger">Failed to load details.</div>';
        }
    },

    async changePage(newPage) {
        if (newPage === this.currentPage) return;
        this.currentPage = newPage;

        // Scroll to top of grid
        const grid = document.getElementById('packagesContainer');
        if (grid) grid.scrollIntoView({ behavior: 'smooth', block: 'start' });

        const { data, count } = await this.fetchPackages(this.currentFilter, this.currentPage);
        this.renderPackages(data);
        this.renderPaginationUI(count);
    },

    renderPaginationUI(totalCount) {
        const totalPages = Math.ceil(totalCount / this.pageSize);
        const paginationContainer = document.getElementById('paginationContainer');

        if (!paginationContainer) return;
        paginationContainer.innerHTML = '';

        if (totalPages <= 1) return;

        // Helper to create page item
        const createItem = (text, page, isActive = false, isDisabled = false) => {
            const li = document.createElement('li');
            li.className = `page-item ${isActive ? 'active' : ''} ${isDisabled ? 'disabled' : ''}`;
            const link = document.createElement('a');
            link.className = 'page-link rounded-circle d-flex align-items-center justify-content-center mx-1 shadow-sm';
            link.style.width = '40px';
            link.style.height = '40px';
            link.href = '#';
            link.innerHTML = text;
            if (!isDisabled && !isActive) {
                link.onclick = (e) => {
                    e.preventDefault();
                    this.changePage(page);
                };
            }
            li.appendChild(link);
            return li;
        };

        // Prev Button
        paginationContainer.appendChild(createItem('<i class="fas fa-chevron-left"></i>', this.currentPage - 1, false, this.currentPage === 1));

        // Page Numbers (Simple Logic: Show all if < 7, else show sparse)
        // For simplicity in this demo, showing a limited window or all if small count
        for (let i = 1; i <= totalPages; i++) {
            // Show first, last, current, and adjacent
            if (i === 1 || i === totalPages || (i >= this.currentPage - 1 && i <= this.currentPage + 1)) {
                paginationContainer.appendChild(createItem(i, i, i === this.currentPage));
            } else if (i === this.currentPage - 2 || i === this.currentPage + 2) {
                paginationContainer.appendChild(createItem('...', i, false, true));
            }
        }

        // Next Button
        paginationContainer.appendChild(createItem('<i class="fas fa-chevron-right"></i>', this.currentPage + 1, false, this.currentPage === totalPages));
    },

    async init() {
        // Initial Fetch
        const { data, count } = await this.fetchPackages();
        this.renderPackages(data);
        this.renderPaginationUI(count);


        // 1. All Checkboxes (Duration, Type, Category, City)
        document.querySelectorAll('.filter-checkbox').forEach(cb => {
            cb.addEventListener('change', () => this.handleFilterChange());
        });

        // 3. Price Slider
        const slider = document.getElementById('priceRangeSlider');
        const maxLabel = document.getElementById('maxPriceLabel');
        if (slider) {
            slider.addEventListener('input', (e) => {
                const val = parseInt(e.target.value);
                this.activeFilters.maxPrice = val;
                if (maxLabel) maxLabel.innerText = val.toLocaleString();
            });
            slider.addEventListener('change', () => this.handleFilterChange());
        }

        // 4. Clear All
        document.getElementById('clearAllFilters')?.addEventListener('click', () => this.resetFilters());

        // 5. Search
        const searchInput = document.getElementById('searchPackageInput');
        if (searchInput) {
            searchInput.addEventListener('input', (e) => {
                clearTimeout(this.searchTimeout);
                this.searchTimeout = setTimeout(() => this.handleSearch(e.target.value), 500);
            });
        }
    },

    handleFilterChange() {
        // Collect State
        this.activeFilters.durations = Array.from(document.querySelectorAll('#collapseDuration .filter-checkbox:checked')).map(cb => cb.value);
        this.activeFilters.p_types = Array.from(document.querySelectorAll('#collapsePackageType .filter-checkbox:checked')).map(cb => cb.value);
        this.activeFilters.categories = Array.from(document.querySelectorAll('#collapseCategory .filter-checkbox:checked')).map(cb => cb.value);
        this.activeFilters.stars = Array.from(document.querySelectorAll('#collapseHotels .filter-checkbox:checked')).map(cb => cb.value);

        this.currentPage = 1;
        this.updateView();
    },

    async updateView() {
        const { data, count } = await this.fetchPackages(this.currentFilter, this.currentPage);
        this.renderPackages(data);
        this.renderPaginationUI(count);
    },

    resetFilters() {
        document.querySelectorAll('.form-check-input').forEach(cb => cb.checked = false);
        const slider = document.getElementById('priceRangeSlider');
        if (slider) {
            slider.value = 150000;
            document.getElementById('maxPriceLabel').innerText = '150,000';
        }
        this.activeFilters = { durations: [], maxPrice: 500000, p_types: [], categories: [], stars: [] };
        this.handleFilterChange();
    },

    async handleSearch(query) {
        if (!query) {
            this.handleFilterChange();
            return;
        }

        const q = query.toLowerCase();
        this.isLoading = true;

        const { data, error } = await window.supabaseClient
            .from('package_details')
            .select('*, hotel(*)')
            .ilike('p_name', `%${q}%`)
            .range(0, 19);

        this.isLoading = false;

        if (error) {
            console.error(error);
            return;
        }

        const mappedData = data.map(p => ({
            p_id: p.p_id,
            p_name: p.p_name,
            category: p.category,
            p_type: p.p_type || 'Family',
            p_city: p.p_city,
            days: p.days,
            nights: p.nights,
            per_person_price: p.per_person_price,
            offer_price: p.offer_price,
            image_url: window.fixImagePath(p.image_url),
            rating: (Math.random() * (5 - 4) + 4).toFixed(2),
            is_featured: false,
            hotel_stars: p.hotel_stars || 3,
            hotel: p.hotel && p.hotel.length > 0 ? p.hotel[0] : null
        }));

        this.renderPackages(mappedData);
        if (document.getElementById('paginationContainer')) {
            document.getElementById('paginationContainer').innerHTML = '';
        }
    }
};

document.addEventListener('DOMContentLoaded', () => {
    PackageSystem.init();
});


