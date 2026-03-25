
// --- Source: booking.js ---
// Booking Logic

/**
 * Calculates the total price based on user selections
 */
/**
 * Calculates the total price based on Python App Logic
 */
// --- PRICE CALCULATOR ---
// --- PRICE CALCULATOR ---
// --- PRICE CALCULATOR (UPDATED BREAKDOWN) ---
/**
 * Calculates the total price based on user selections and updates the UI
 */
/**
 * Calculates the total price based on user selections
 */
window.calculatePrice = function () {
    const summaryContainer = document.getElementById('priceSummaryContainer');

    // 1. Travelers
    const adults = parseInt(document.getElementById('travelers')?.value) || 1;
    const children = parseInt(document.getElementById('children')?.value) || 0;
    const totalTravelers = adults + children;

    // Sync Traveler Forms
    if (window.renderTravelerDetails) {
        window.renderTravelerDetails(totalTravelers);
    }

    // 2. Hotel Cost
    // 2. Hotel Cost
    const selectedHotel = document.querySelector('input[name="hotel_select"]:checked');
    const hotelPrice = selectedHotel?.dataset?.price ? parseFloat(selectedHotel.dataset.price) : 0;

    // Get Rooms (Default 1)
    const rooms = parseInt(document.getElementById('user_room_count')?.value) ||
        parseInt(document.getElementById('input-rooms')?.value) || 1;

    // Get Nights (Default 1) - Set by renderPackageDetails
    const nights = parseInt(document.getElementById('bookingForm')?.dataset?.nights) || 1;

    // New Formula: Price * Rooms (Standardized - removed nights multiplier as price is often total)
    const totalHotelCost = hotelPrice * rooms;

    // 3. Itinerary Cost & Detailed Breakdown
    let itineraryCostPerPerson = 0;
    let activityDetailsHtml = "";

    document.querySelectorAll('.timeline-item-card.selected').forEach(card => {
        const price = parseFloat(card.dataset.price) || 0;
        const name = card.dataset.name || "Activity";
        const day = card.dataset.day || "?";
        const type = card.dataset.type || "item";

        if (price > 0 || name) {
            itineraryCostPerPerson += price;
            const totalForItem = price * totalTravelers;

            // Only show in breakdown if it has a cost
            if (price > 0) {
                activityDetailsHtml += `
                <div class="d-flex justify-content-between small text-muted ms-2">
                    <span>Day ${day} (${type}): ${name}</span>
                    <span>₹${totalForItem.toLocaleString()}</span>
                </div>
            `;
            }
        }
    });

    const totalItineraryCost = itineraryCostPerPerson * totalTravelers;

    // Update hidden inputs for price tracking
    const activityPriceInput = document.getElementById('price-activities');
    if (activityPriceInput) activityPriceInput.value = itineraryCostPerPerson;

    // Package & Transport Fees
    const basePPS = parseFloat(document.getElementById('basePrice')?.value) || 5000;

    // Transport Cost
    const estimatedTransportCost = parseFloat(document.getElementById('price-transport')?.value) || 0;

    // --- USE PRICE ENGINE ---
    const breakdown = window.PriceEngine.calculateStandard(
        basePPS,
        totalTravelers,
        totalHotelCost,
        totalItineraryCost,
        estimatedTransportCost
    );

    const finalAmount = breakdown.total_amount;

    // Update Summary UI
    if (summaryContainer) {
        summaryContainer.innerHTML = `
            <div class="price-card shadow-sm">
                <h5 class="fw-bold mb-4">Price Summary</h5>
                <div class="mb-2">
                   <div class="price-row">
                        <span>Package Base Cost <small class="text-muted d-block" style="font-size: 0.7em;">(₹${basePPS}/person)</small></span>
                        <span class="fw-bold">${window.PriceEngine.formatPrice(breakdown.base_amount)}</span>
                    </div>
                     <div class="price-row mt-2">
                        <span>Hotel Cost <small class="text-muted d-block" style="font-size: 0.7em;">(based on selection)</small></span>
                        <span class="fw-bold">${window.PriceEngine.formatPrice(breakdown.hotel_amount)}</span>
                    </div>
                    
                    <div class="price-row mt-2">
                        <span>Activities & Places <small class="text-muted d-block" style="font-size: 0.7em;">(Total for ${totalTravelers} persons)</small></span>
                        <span class="fw-bold">${window.PriceEngine.formatPrice(breakdown.activity_amount)}</span>
                    </div>
                    <!-- Detailed Activity Breakdown -->
                    ${activityDetailsHtml ? `<div class="mt-1 mb-2 border-start border-3 border-info ps-2" style="font-size: 0.85rem;">${activityDetailsHtml}</div>` : ''}

                    <div class="price-row mt-2 text-muted" style="font-size: 0.85rem;">
                        <span>Est. Transport <small class="d-block" style="font-size: 0.7em;">(${window.selectedTransportMode || 'Not Selected'})</small></span>
                        <span>${window.PriceEngine.formatPrice(breakdown.transport_amount)}</span>
                    </div>
                </div>
                
                <hr class="my-2" style="border-top: 1px dashed #ddd;">
                <div class="price-row">
                    <span>Tax (${(window.CONFIG?.GST_PERCENT * 100) || 5}%)</span>
                    <span class="fw-bold">${window.PriceEngine.formatPrice(breakdown.tax)}</span>
                </div>

                <div class="price-row total mt-3 pt-3 border-top">
                    <span>Total Estimate</span>
                    <span class="text-primary">${window.PriceEngine.formatPrice(finalAmount)}*</span>
                </div>
                <p class="text-muted text-center mt-2 mb-3" style="font-size: 10px;">*Approximate estimate. Final quote/breakdown by agent.</p>
                
                <button type="submit" id="requestQuoteBtn" class="btn btn-primary w-100 py-3 fw-bold shadow-sm"
                    style="background-color: #FF6700; border: none;">
                    Request Quote <i class="fas fa-arrow-right ms-2"></i>
                </button>
                <div class="text-center mt-3">
                    <small class="text-muted"><i class="fas fa-lock me-1"></i> Your details are secure</small>
                </div>
            </div>
        `;
    } else {
        // Fallback for pages without the container (if any)
        const totalEl = document.getElementById('totalPrice');
        if (totalEl) totalEl.innerText = window.PriceEngine.formatPrice(finalAmount);
    }

    // Update hidden inputs for submission
    const amountInput = document.getElementById('amount'); // If exists
    if (amountInput) amountInput.value = finalAmount;
};

function setText(id, text) {
    const el = document.getElementById(id);
    if (el) el.innerText = text;
}

/**
 * Handle Single Selection (Accommodation, Meals, Insurance)
 */
function selectOption(category, value, price, element) {
    // Update hidden inputs
    document.getElementById(`input-${category}`).value = value;
    document.getElementById(`price-${category}`).value = price;

    // Visual selection
    const container = element.parentElement;
    const cards = container.getElementsByClassName('selection-card');
    Array.from(cards).forEach(card => card.classList.remove('selected'));
    element.classList.add('selected');

    calculatePrice();
}

/**
 * Handle Toggle Options (Activities, Transport, Special)
 */
function toggleOption(id, price, element) {
    const addonsInput = document.getElementById('selected-addons');
    let addonsData = JSON.parse(addonsInput.value || '{}');

    if (addonsData[id]) {
        // Already selected, remove it
        delete addonsData[id];
        element.classList.remove('selected');

        // Hide Flight Form if Pickup removed
        if (id === 'pickup') {
            document.getElementById('transport-details-form').classList.add('d-none');
            document.getElementById('flightNumber').required = false;
            document.getElementById('arrivalTime').required = false;
        }
    } else {
        // Select it
        addonsData[id] = price;
        element.classList.add('selected');

        // Show Flight Form if Pickup selected
        if (id === 'pickup') {
            document.getElementById('transport-details-form').classList.remove('d-none');
            document.getElementById('flightNumber').required = true;
            document.getElementById('arrivalTime').required = true;
        }
    }

    addonsInput.value = JSON.stringify(addonsData);
    calculatePrice();
}

/**
 * Handle Activity Selection
 */
window.toggleActivity = function (id, price, name, day, type, element) {
    if (!window.selectedActivityDetails) window.selectedActivityDetails = [];

    // Check if already selected
    const index = window.selectedActivityDetails.findIndex(item => item.id === id);

    if (index > -1) {
        // Deselect
        window.selectedActivityDetails.splice(index, 1);
        element.classList.remove('selected');
        // Optional: Remove visual checkmark
        const check = element.querySelector('.activity-check');
        if (check) check.classList.add('d-none');
    } else {
        // Select
        window.selectedActivityDetails.push({
            id: id,
            price: price,
            name: name,
            day: day,
            type: type
        });
        element.classList.add('selected');
        // Optional: Add visual checkmark
        const check = element.querySelector('.activity-check');
        if (check) check.classList.remove('d-none');
    }

    // Calculate Total Activity Price
    const totalActivityPrice = window.selectedActivityDetails.reduce((sum, item) => sum + (item.price || 0), 0);

    // Update Hidden Input
    const priceInput = document.getElementById('price-activities');
    if (priceInput) priceInput.value = totalActivityPrice;

    // Trigger Price Recalculation
    calculatePrice();
};

/**
 * Generates fields for additional travelers
 */
// --- TRAVELER FIELDS ---
function updateTravelerFields(count) {
    const container = document.getElementById('travelerContainer');
    if (!container) return;

    const existingCards = container.querySelectorAll('.traveler-card');
    const currentCount = existingCards.length;

    if (count === currentCount) return;

    if (count > currentCount) {
        for (let i = currentCount + 1; i <= count; i++) {
            const isAdult = i <= (parseInt(document.getElementById('travelers').value) || 1);
            const typeLabel = isAdult ? '(Adult)' : '(Child)';

            const div = document.createElement('div');
            div.className = `traveler-card ${i === 1 ? 'expanded' : ''}`;
            div.id = `traveler-${i}`;
            div.innerHTML = `
                <div class="traveler-card-header" onclick="toggleTravelerCard(${i})">
                    <h5 class="fw-bold"><i class="fas fa-user-circle me-2"></i> Traveler ${i} ${typeLabel}</h5>
                    <i class="fas fa-chevron-down toggle-icon"></i>
                </div>
                <div class="traveler-card-body">
                    <div class="row g-3">
                        <div class="col-md-4 mb-2">
                            <label class="form-label small fw-bold">Title*</label>
                            <select class="form-select traveler-title" required>
                                <option value="MR">MR</option>
                                <option value="MRS">MRS</option>
                                <option value="MS">MS</option>
                            </select>
                        </div>
                        <div class="col-md-4 mb-2">
                            <label class="form-label small fw-bold">Given Name*</label>
                            <input type="text" class="form-control traveler-given-name" placeholder="John" required>
                        </div>
                        <div class="col-md-4 mb-2">
                            <label class="form-label small fw-bold">Sure Name*</label>
                            <input type="text" class="form-control traveler-sure-name" placeholder="Doe" required>
                        </div>

                        <div class="col-md-3 mb-2">
                            <label class="form-label small fw-bold">DOB*</label>
                            <input type="date" class="form-control traveler-dob" required>
                        </div>
                        <div class="col-md-2 mb-2">
                            <label class="form-label small fw-bold">Age*</label>
                            <input type="number" class="form-control traveler-age" placeholder="Age" min="0" required>
                        </div>
                        <div class="col-md-3 mb-2">
                            <label class="form-label small fw-bold">Gender*</label>
                            <select class="form-select traveler-gender" required>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                        <div class="col-md-4 mb-2">
                            <label class="form-label small fw-bold">ID Proof Type*</label>
                            <select class="form-select traveler-id-type" required>
                                <option value="Aadhar Card">Aadhar Card</option>
                                <option value="Passport">Passport</option>
                                <option value="Pan Card">Pan Card</option>
                                <option value="Voter ID">Voter ID</option>
                            </select>
                        </div>

                        <div class="col-md-6 mb-2">
                            <label class="form-label small fw-bold">ID Number*</label>
                            <input type="text" class="form-control traveler-id-number" placeholder="Enter ID Details" required>
                        </div>
                        <div class="col-md-6 mb-2">
                            <label class="form-label small fw-bold">ID Proof Image*</label>
                            <input type="file" class="form-control traveler-id-img-file" accept="image/*" required onchange="handleTravelerIdFile(this, ${i})">
                            <input type="hidden" class="traveler-id-img-base64" id="traveler-id-img-base64-${i}">
                            <div id="preview-${i}" class="mt-2 d-none">
                                <img src="" alt="Preview" class="img-thumbnail" style="max-height: 100px;">
                            </div>
                        </div>

                        <div class="col-12 mb-2">
                            <label class="form-label small fw-bold">Special Assistance / Requests</label>
                            <textarea class="form-control traveler-special" rows="2" placeholder="Wheelchair, food allergies, etc."></textarea>
                        </div>
                    </div>
                </div>
            `;
            container.appendChild(div);
        }
    } else {
        for (let i = currentCount; i > count; i--) {
            container.removeChild(container.lastChild);
        }
    }
}

window.toggleCard = function (id) {
    const card = document.getElementById(id);
    if (!card) return;
    card.classList.toggle('expanded');
    const icon = card.querySelector('.toggle-icon');
    if (icon) {
        icon.classList.toggle('fa-chevron-up');
        icon.classList.toggle('fa-chevron-down');
    }
}

window.toggleTravelerCard = function (num) {
    toggleCard(`traveler-${num}`);
};

/**
 * Handle Traveler ID File Selection (Convert to Base64)
 */
window.handleTravelerIdFile = function (input, travelerNum) {
    const file = input.files[0];
    if (file) {
        const reader = new FileReader();
        reader.onload = function (e) {
            const base64String = e.target.result;
            const hiddenInput = document.getElementById(`traveler-id-img-base64-${travelerNum}`);
            const previewDiv = document.getElementById(`preview-${travelerNum}`);
            const previewImg = previewDiv.querySelector('img');

            if (hiddenInput) hiddenInput.value = base64String;
            if (previewDiv && previewImg) {
                previewImg.src = base64String;
                previewDiv.classList.remove('d-none');
            }
        };
        reader.readAsDataURL(file);
    }
};

/**
 * Render Package Details Card with Inputs
 */
function renderPackageDetails(pkg) {
    const container = document.getElementById('packageDetailContainer');
    if (!container) return;

    // [NEW] Store duration/nights for price calculation
    const form = document.getElementById('bookingForm');
    if (form) {
        form.dataset.packageDuration = pkg.days;
        // Ensure we have a valid night count (default to days-1 if missing, or 1)
        form.dataset.nights = pkg.nights || Math.max(1, (pkg.days - 1));
    }

    container.innerHTML = `
        <div class="traveler-card expanded" id="package-details-card">
            <div class="traveler-card-header" onclick="toggleCard('package-details-card')">
                <h5 class="fw-bold"><i class="fas fa-box-open me-2"></i> Package Details</h5>
                <i class="fas fa-chevron-up toggle-icon"></i>
            </div>
            <div class="traveler-card-body">
                <div class="row g-3">
                    <div class="col-md-12 mb-3">
                        <h6 class="fw-bold">Package: ${pkg.p_name}</h6>
                        <p class="text-muted small">
                            <i class="fas fa-map-marker-alt text-primary me-1"></i> ${pkg.p_city} | 
                            <i class="fas fa-clock text-primary me-1"></i> ${pkg.days}D / ${pkg.nights}N | 
                            <i class="fas fa-tags text-primary me-1"></i> ${pkg.category} • ${pkg.p_type || 'Family'}
                        </p>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label small fw-bold">Travel Date</label>
                        <input type="date" class="form-control" id="travelDate" onchange="updateSummaryDates()">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label small fw-bold">Adults (12+)</label>
                        <input type="number" class="form-control" id="travelers" value="1" min="1" oninput="calculatePrice()">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label small fw-bold">Children (0-11)</label>
                        <input type="number" class="form-control" id="children" value="0" min="0" oninput="calculatePrice()">
                    </div>
                </div>
            </div>
        </div>
    `;
    updateSummaryDates();
}

function updateSummaryDates() {
    const input = document.getElementById('travelDate');
    if (!input || !input.value) return;

    const startDate = new Date(input.value);
    const dateOptions = { day: '2-digit', month: 'short', year: '2-digit' };
    setText('summCheckIn', startDate.toLocaleDateString('en-GB', dateOptions));

    const duration = parseInt(document.getElementById('bookingForm')?.dataset.packageDuration) || 5;
    const endDate = new Date(startDate);
    endDate.setDate(startDate.getDate() + duration);
    setText('summCheckOut', endDate.toLocaleDateString('en-GB', dateOptions));
}

/**
 * Fetch and Render Hotel Details Selection
 */
async function renderHotelDetails(cityName, packageId = null) {
    const container = document.getElementById('hotelDetailContainer');
    if (!container) return;

    try {
        let query = window.supabaseClient.from('hotel').select('*');

        if (packageId) {
            query = query.eq('p_id', packageId);
        } else {
            query = query.eq('hotel_city', cityName);
        }

        const { data: hotels, error } = await query;

        if (error || !hotels || hotels.length === 0) {
            container.innerHTML = `<div class="alert alert-light p-2 small">No hotels found in ${cityName}.</div>`;
            return;
        }

        let html = `
            <div class="traveler-card" id="hotel-details-card">
                <div class="traveler-card-header" onclick="toggleCard('hotel-details-card')">
                    <h5 class="fw-bold"><i class="fas fa-hotel me-2"></i> Hotel Selection</h5>
                    <i class="fas fa-chevron-down toggle-icon"></i>
                </div>
                <div class="traveler-card-body">
                    <p class="small text-muted mb-3">Choose your preferred accommodation:</p>
        `;

        if (hotels && hotels.length > 0) {
            const firstHotel = hotels[0];
            const form = document.getElementById('bookingForm');
            if (form) form.dataset.selectedHotelId = firstHotel.h_id;

            // Auto-populate hidden inputs for the first hotel
            const hotelPriceInput = document.getElementById('price-hotel');
            const hotelNameInput = document.getElementById('input-accommodation');
            if (hotelPriceInput) hotelPriceInput.value = firstHotel.price || 0;
            if (hotelNameInput) hotelNameInput.value = firstHotel.hotel_name;

            // Recalculate once hotels are loaded
            calculatePrice();
        }

        hotels.forEach((hotel, index) => {
            const extraPrice = hotel.price || 0;
            html += `
                <div class="selection-card p-0 mb-4 border rounded overflow-hidden shadow-sm hover-shadow transition-all ${index === 0 ? 'selected' : ''}" 
                     style="cursor: pointer; border-left: 5px solid ${index === 0 ? '#008cff' : '#ddd'};"
                     onclick="selectService('hotel', ${hotel.h_id}, ${extraPrice}, '${hotel.hotel_name}')">
                    <div class="row g-0">
                        <div class="col-md-4">
                            <img src="${window.fixImagePath(hotel.hotel_img) || 'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=150'}" 
                                 class="w-100 h-100" style="object-fit: cover; min-height: 180px;"
                                 onerror="handleImageError(this, 'hotels')">
                        </div>
                        <div class="col-md-8 p-3">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <div>
                                    <h5 class="fw-bold mb-0 text-dark">${hotel.hotel_name}</h5>
                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle mt-1">
                                        <i class="fas fa-map-marker-alt me-1"></i> ${hotel.hotel_city}
                                    </span>
                                </div>
                                <div class="text-end">
                                    <div class="text-primary fw-bold" style="font-size: 1.1rem;">+ ₹${extraPrice.toLocaleString('en-IN')}</div>
                                    <div class="text-muted small">Total Cost</div>
                                    <input type="radio" name="hotel_select" id="hotel_${hotel.h_id}" class="ms-2 mt-2" ${index === 0 ? 'checked' : ''} style="transform: scale(1.2);" data-price="${extraPrice}">
                                </div>
                            </div>

                            <div class="row g-2 mb-3">
                                <div class="col-6">
                                    <div class="d-flex align-items-center text-muted small">
                                        <i class="fas fa-bed me-2 text-primary"></i>
                                        <span>Room: <strong>${hotel.room_type || 'N/A'}</strong></span>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="d-flex align-items-center text-muted small">
                                        <i class="fas fa-utensils me-2 text-primary"></i>
                                        <span>Meal: <strong>${hotel.meal_plan || 'N/A'}</strong></span>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="d-flex align-items-center text-muted small">
                                        <i class="fas fa-door-open me-2 text-primary"></i>
                                        <span>Inventory: <strong>${hotel.total_room || 'N/A'} Rooms</strong></span>
                                    </div>
                                </div>
                            </div>
                            
                            ${hotel.details_for_hotel ? `
                                <div class="bg-light p-2 rounded mb-2 border-start border-3 border-info">
                                    <div class="fw-bold small mb-1 text-info"><i class="fas fa-info-circle me-1"></i> Hotel Details</div>
                                    <p class="small text-dark mb-0">${hotel.details_for_hotel}</p>
                                </div>
                            ` : ''}

                            ${hotel.ex_req_hotel ? `
                                <div class="bg-warning-subtle p-2 rounded border-start border-3 border-warning">
                                    <div class="fw-bold small mb-1 text-warning-emphasis"><i class="fas fa-star me-1"></i> Inclusions/Special Info</div>
                                    <p class="small text-dark mb-0">${hotel.ex_req_hotel}</p>
                                </div>
                            ` : ''}
                        </div>
                    </div>
                </div>
            `;
        });

        html += `
                    <div class="mt-4 p-3 bg-light rounded border-dashed" style="border: 2px dashed #cbd5e1;">
                        <h6 class="fw-bold mb-3"><i class="fas fa-concierge-bell me-2 text-primary"></i> Personalize Your Stay</h6>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-bold">Rooms Required</label>
                                <div class="input-group input-group-sm">
                                    <span class="input-group-text bg-white"><i class="fas fa-door-closed text-muted"></i></span>
                                    <input type="number" id="user_room_count" class="form-control" value="1" min="1" oninput="updateStayPrefs()">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-bold">Meal Preference</label>
                                <select id="user_meal_pref" class="form-select form-select-sm" onchange="updateStayPrefs()">
                                    <option value="Breakfast Only">Breakfast Only</option>
                                    <option value="Half Board (Breakfast & Dinner)">Half Board (BF & Dinner)</option>
                                    <option value="Full Board (All Meals)">Full Board (All Meals)</option>
                                    <option value="No Meals">No Meals</option>
                                </select>
                            </div>
                            <div class="col-12 mt-3">
                                <label class="form-label small fw-bold">Extra Request for Hotel</label>
                                <textarea id="ex_req_hotel" class="form-control form-control-sm" rows="2" placeholder="e.g. Quiet room, honeymoon decoration, early check-in..."></textarea>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        `;
        container.innerHTML = html;

        // Auto-select first hotel to sync price
        if (hotels.length > 0) {
            const firstHotel = hotels[0];
            window.selectService('hotel', firstHotel.h_id, firstHotel.price || 0, firstHotel.hotel_name);
        }

        // Ensure hidden inputs exist for submission
        if (!document.getElementById('input-rooms')) {
            const hRooms = document.createElement('input');
            hRooms.type = 'hidden'; hRooms.id = 'input-rooms'; hRooms.value = '1';
            document.body.appendChild(hRooms);
        }
        if (!document.getElementById('input-meals')) {
            const hMeals = document.createElement('input');
            hMeals.type = 'hidden'; hMeals.id = 'input-meals'; hMeals.value = 'Breakfast Only';
            document.body.appendChild(hMeals);
        }

        // Ensure price-meal exists
        if (!document.getElementById('price-meal')) {
            const hMealPrice = document.createElement('input');
            hMealPrice.type = 'hidden'; hMealPrice.id = 'price-meal'; hMealPrice.value = '0';
            document.body.appendChild(hMealPrice);
        }

        // Initial Calculation Trigger
        // We need to ensure state is consistent with defaults (1 Room, Breakfast)
        if (typeof window.updateStayPrefs === 'function') {
            window.updateStayPrefs();
        }

        if (!document.getElementById('price-hotel')) {
            const hPrice = document.createElement('input');
            hPrice.type = 'hidden'; hPrice.id = 'price-hotel'; hPrice.value = '0';
            document.body.appendChild(hPrice);
        }
        if (!document.getElementById('input-accommodation')) {
            const hAcc = document.createElement('input');
            hAcc.type = 'hidden'; hAcc.id = 'input-accommodation';
            hAcc.value = hotels[0].hotel_name;
            document.body.appendChild(hAcc);
        }
    } catch (err) {
        window.handleSupabaseError(err, 'Render Hotel Details');
    }
}

/**
 * Update Stay Preferences (Rooms & Meals)
 * Moved out of renderHotelDetails to be globally accessible
 */
window.updateStayPrefs = function () {
    const r = parseInt(document.getElementById('user_room_count')?.value) || 1;
    const m = document.getElementById('user_meal_pref')?.value || 'Breakfast Only';

    // 1. Update Hidden Inputs
    if (document.getElementById('input-rooms')) document.getElementById('input-rooms').value = r;
    if (document.getElementById('input-meals')) document.getElementById('input-meals').value = m;

    // 2. Set Meal Price (Per Person)
    const mealPrices = {
        'Breakfast Only': 0,
        'Half Board (Breakfast & Dinner)': 500,
        'Full Board (All Meals)': 900,
        'No Meals': 0
    };

    const pricePerPerson = mealPrices[m] || 0;
    if (document.getElementById('price-meal')) document.getElementById('price-meal').value = pricePerPerson;

    // 3. Trigger Calculation
    calculatePrice();
};

/**
 * Fetch and Render Transport Details Selection
 */
async function renderTransportDetails(cityName, category = 'Domestic') {
    const container = document.getElementById('transportDetailContainer');
    if (!container) return;

    const isInternational = category && category.toString().toLowerCase().includes('international');

    let html = `
        <div class="traveler-card" id="transport-details-card">
            <div class="traveler-card-header" onclick="toggleCard('transport-details-card')">
                <h5 class="fw-bold"><i class="fas fa-route me-2"></i> Transport Details</h5>
                <i class="fas fa-chevron-down toggle-icon"></i>
            </div>
            <div class="traveler-card-body">
                <!-- Transport Toggle -->
                <div class="mb-4">
                    <label class="form-label small fw-bold d-block mb-2">Do you want to include transport services?</label>
                    <div class="btn-group w-100" role="group">
                        <input type="radio" class="btn-check" name="transport_choice" id="transport_yes" autocomplete="off" onchange="toggleTransportSection(true)">
                        <label class="btn btn-outline-primary" for="transport_yes">Yes, include transport</label>

                        <input type="radio" class="btn-check" name="transport_choice" id="transport_no" autocomplete="off" checked onchange="toggleTransportSection(false)">
                        <label class="btn btn-outline-secondary" for="transport_no">No, I'll arrange my own</label>
                    </div>
                </div>

                <!-- Hidden Transport Form -->
                <div id="transport-schedule-panel" class="d-none animate-fade-in">
                    <p class="small text-muted mb-3">Please provide your preferred travel details:</p>
                    
                    <!-- Transport Mode Tab -->
                    <div class="d-flex gap-2 mb-4 p-1 bg-light rounded shadow-sm">
                        <button type="button" class="btn btn-sm flex-fill transport-tab active btn-primary shadow" id="tab-flight" onclick="setTransportType('FLIGHT')">
                            <i class="fas fa-plane me-1"></i> Flight
                        </button>
                        ${!isInternational ? `
                        <button type="button" class="btn btn-sm flex-fill transport-tab bg-white text-dark" id="tab-bus" onclick="setTransportType('BUS')">
                            <i class="fas fa-bus me-1"></i> Bus
                        </button>
                        <button type="button" class="btn btn-sm flex-fill transport-tab bg-white text-dark" id="tab-train" onclick="setTransportType('TRAIN')">
                            <i class="fas fa-train me-1"></i> Train
                        </button>
                        ` : ''}
                    </div>

                    <div class="p-3 border rounded bg-white shadow-sm mb-4">
                        <h6 class="fw-bold mb-3 text-primary"><i class="fas fa-info-circle me-1"></i> Mode & Provider</h6>
                        <div class="row g-3">
                            <div class="col-md-8">
                                <label class="form-label small fw-bold" id="providerLabel">Airline Name</label>
                                <input type="text" id="t_provider" class="form-control form-control-sm transport-input" list="providerList" placeholder="Search or Type..." onchange="updateTransportPrefs()">
                                <datalist id="providerList">
                                    <!-- Options will be dynamic -->
                                </datalist>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-bold">Total Seats</label>
                                <input type="number" id="t_total_seats" class="form-control form-control-sm transport-input" value="1" min="1" oninput="updateTransportPrefs()">
                            </div>

                            <div class="col-md-12">
                                <label class="form-label small fw-bold">Travel Class</label>
                                <select id="t_class" class="form-select form-select-sm transport-input" onchange="updateTransportPrefs()">
                                    <option value="Economy">Economy / Standard</option>
                                    <option value="Business">Business / Deluxe</option>
                                    <option value="First">First Class / AC 1st</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    `;
    container.innerHTML = html;

    window.selectedTransportMode = 'FLIGHT';
    window.isTransportSelected = false; // Default State

    window.toggleTransportSection = function (show) {
        window.isTransportSelected = show;
        const panel = document.getElementById('transport-schedule-panel');
        const inputs = panel.querySelectorAll('.transport-input');

        if (show) {
            panel.classList.remove('d-none');
            // Enable required attributes if needed
            inputs.forEach(input => input.setAttribute('required', 'true'));
        } else {
            panel.classList.add('d-none');
            // Remove required to allow submission
            inputs.forEach(input => input.removeAttribute('required'));

            // Reset price
            const tPrice = document.getElementById('price-transport');
            if (tPrice) tPrice.value = 0;
            calculatePrice();
        }
    };
    container.innerHTML = html;

    window.selectedTransportMode = 'FLIGHT';

    window.setTransportType = function (mode) {
        window.selectedTransportMode = mode;
        document.querySelectorAll('.transport-tab').forEach(btn => btn.classList.remove('active', 'btn-primary', 'shadow'));
        document.querySelectorAll('.transport-tab').forEach(btn => btn.classList.add('bg-white', 'text-dark'));

        const activeTab = document.getElementById(`tab-${mode.toLowerCase()}`);
        if (activeTab) {
            activeTab.classList.add('active', 'btn-primary', 'shadow');
            activeTab.classList.remove('bg-white', 'text-dark');
        }

        // Update Labels & List
        const provLabel = document.getElementById('providerLabel');
        const list = document.getElementById('providerList');
        const classSelect = document.getElementById('t_class');

        list.innerHTML = '';
        classSelect.innerHTML = '';

        let providers = [];
        let classes = [];

        if (mode === 'FLIGHT') {
            provLabel.innerText = "Airline Name";
            providers = ['Air India', 'IndiGo', 'SpiceJet', 'Vistara', 'AirAsia', 'Go First'];
            classes = [
                { val: 'Economy', label: 'Economy Class' },
                { val: 'Premium Economy', label: 'Premium Economy' },
                { val: 'Business', label: 'Business Class' },
                { val: 'First', label: 'First Class' }
            ];
        } else if (mode === 'BUS') {
            provLabel.innerText = "Bus Operator";
            providers = ['GSRTC', 'RedBus', 'Zingbus', 'Paulo Travels', 'Eagle Travels'];
            classes = [
                { val: 'Sleeper', label: 'Sleeper (Non-AC)' },
                { val: 'AC Sleeper', label: 'AC Sleeper' },
                { val: 'Seater', label: 'Pushback Seater' },
                { val: 'Semi-Sleeper', label: 'Semi-Sleeper' }
            ];
        } else {
            provLabel.innerText = "Train Name / Category";
            providers = ['Rajdhani Express', 'Shatabdi Express', 'Vande Bharat', 'Duronto Express', 'Garib Rath'];
            classes = [
                { val: 'SL', label: 'Sleeper Class (SL)' },
                { val: '3A', label: 'AC 3 Tier (3A)' },
                { val: '2A', label: 'AC 2 Tier (2A)' },
                { val: '1A', label: 'AC 1st Class (1A)' },
                { val: 'CC', label: 'AC Chair Car (CC)' },
                { val: '2S', label: 'Second Sitting (2S)' }
            ];
        }

        // Fill Providers
        providers.forEach(p => {
            const opt = document.createElement('option');
            opt.value = p;
            list.appendChild(opt);
        });

        // Fill Classes
        classes.forEach(c => {
            const opt = document.createElement('option');
            opt.value = c.val;
            opt.innerText = c.label;
            classSelect.appendChild(opt);
        });

        updateTransportPrefs();
    };

    window.updateTransportPrefs = function () {
        const mode = window.selectedTransportMode || 'FLIGHT';
        const providerEl = document.getElementById('t_provider');
        const seatsEl = document.getElementById('t_total_seats');
        const classEl = document.getElementById('t_class');

        if (!providerEl) return; // Wait for elements to be in DOM

        const provider = providerEl.value || 'User Arranged';
        const totalSeats = seatsEl ? seatsEl.value : 1;
        const travelClass = classEl ? classEl.value : 'Economy';

        // 1. Set Display String
        if (document.getElementById('input-transport')) {
            document.getElementById('input-transport').value = `${mode}: ${provider} (${travelClass})`;
        }

        // 2. Set Hidden Details JSON
        const prefs = {
            mode: mode,
            provider: provider,
            total_seats: totalSeats,
            travel_class: travelClass
        };
        const detailsInput = document.getElementById('input-transport-details');
        if (detailsInput) {
            detailsInput.value = JSON.stringify(prefs);
        }

        // 3. Set Price (Currently 0 / Admin)
        const priceInput = document.getElementById('price-transport');
        if (priceInput) {
            priceInput.value = 0;
        }

        // 4. Trigger Calculation
        calculatePrice();
    };

    // Initial sync
    setTransportType('FLIGHT');
}

window.selectService = function (type, id, price, name) {
    const radio = document.getElementById(`${type}_${id}`);
    if (radio) radio.checked = true;

    // Visual feedback for Hotel Selection
    if (type === 'hotel') {
        const cards = document.querySelectorAll('#hotelDetailContainer .selection-card');
        cards.forEach(card => {
            card.classList.remove('selected');
            card.style.borderLeft = '5px solid #ddd';
        });

        // Find the parent card and highlight it
        const selectedCard = radio ? radio.closest('.selection-card') : null;
        if (selectedCard) {
            selectedCard.classList.add('selected');
            selectedCard.style.borderLeft = '5px solid #008cff';
        }

        document.getElementById('price-hotel').value = price;
        document.getElementById('input-accommodation').value = name;
        // Store selected hotel ID
        const form = document.getElementById('bookingForm');
        if (form) form.dataset.selectedHotelId = id;
    } else {
        document.getElementById('price-transport').value = price;
        document.getElementById('input-transport').value = name;
    }
    calculatePrice();
}

/**
 * Fetch and Render Itinerary Plan with Pricing Toggles
 */
async function renderItineraryPlan(packageId, totalDays = 5, cityName = '') {
    const container = document.getElementById('tripPlanContainer');
    if (!container) return;

    let dayWisePlan = {};

    // 1. Fetch Items for the specific Package City
    let city = cityName;
    if (!city) {
        // Fallback or fetch from package_details if not provided
        const { data: pkg } = await window.supabaseClient.from('package_details').select('p_city').eq('p_id', packageId).single();
        city = pkg ? pkg.p_city : '';
    }

    // Debug: Log the city being searched
    console.log("Fetching itinerary for city:", city);

    if (!city) {
        console.warn("City is empty, skipping itinerary fetch.");
    }

    // cleaning
    const searchCity = (city || '').trim();

    // 1. Try Fetching by 'city' (New Schema) from 'activity' (lowercase)
    let { data: activities, error: actError } = await window.supabaseClient
        .from('activity')
        .select('*')
        .ilike('city', searchCity);

    // 1b. Fallback: Try 'activities' (Plural) if 'activity' failed
    if (actError || !activities || activities.length === 0) {
        if (!activities) console.warn("No results from 'activity', trying 'activities' table...");
        const { data: pluralActs, error: pluralError } = await window.supabaseClient
            .from('activities')
            .select('*')
            .ilike('city', searchCity);

        if (pluralActs && pluralActs.length > 0) {
            activities = pluralActs;
            actError = null;
        }
    }

    // 2. Fallback: Try Fetching by 'location' (Old Schema) from 'activity'
    if (!activities || activities.length === 0) {
        console.warn("No activities found by 'city', trying 'location' fallback...");
        const { data: fallbackActs, error: fbError } = await window.supabaseClient
            .from('activity')
            .select('*')
            .ilike('location', searchCity);

        if (fallbackActs && fallbackActs.length > 0) {
            activities = fallbackActs;
        }
    }

    // 3. Super Fallback: Fetch ALL and Filter in JS
    if (!activities || activities.length === 0) {
        console.warn("Still no activities. Attempting fetch-all from 'activity' and JS filter...");
        const { data: allActs } = await window.supabaseClient.from('activity').select('*');
        if (allActs) {
            activities = allActs.filter(a =>
                (a.city && a.city.toLowerCase().includes(searchCity.toLowerCase())) ||
                (a.location && a.location.toLowerCase().includes(searchCity.toLowerCase())) ||
                (a.activity_name && a.activity_name.toLowerCase().includes(searchCity.toLowerCase()))
            );
        }
    }

    // Same for Places
    let { data: places, error: placeError } = await window.supabaseClient
        .from('toure_city_places')
        .select('*')
        .ilike('city', searchCity);

    if (!places || places.length === 0) {
        console.warn("No places found by 'city', trying 'place_location' fallback...");
        const { data: fallbackPlaces } = await window.supabaseClient
            .from('toure_city_places')
            .select('*')
            .ilike('place_location', searchCity);

        if (fallbackPlaces && fallbackPlaces.length > 0) {
            places = fallbackPlaces;
        }
    }

    if (actError) console.error("Error fetching activities:", actError);
    if (placeError) console.error("Error fetching places:", placeError);

    let html = `
        <div class="traveler-card" id="trip-plan-card">
            <div class="traveler-card-header" onclick="toggleCard('trip-plan-card')">
                <h5 class="fw-bold"><i class="fas fa-calendar-alt me-2"></i> Trip Plan & Activities (in ${city})</h5>
                <i class="fas fa-chevron-down toggle-icon"></i>
            </div>
            <div class="traveler-card-body">
                <p class="small text-muted mb-3">Customize your daily plan. Select items to add them to your itinerary:</p>
    `;

    for (let i = 1; i <= totalDays; i++) {
        const dayId = `day-accordion-${i}`;
        html += `
            <div class="day-accordion-item ${i === 1 ? 'expanded' : ''}" id="${dayId}">
                <div class="day-accordion-header" onclick="toggleCard('${dayId}')">
                    <div class="d-flex align-items-center">
                        <span class="day-dot-static bg-orange me-3"></span>
                        <span class="fw-bold text-primary">Day ${i}</span>
                    </div>
                    <i class="fas fa-chevron-${i === 1 ? 'up' : 'down'} toggle-icon small text-muted"></i>
                </div>
                <div class="day-accordion-body">
                    <div class="ps-2 pe-2 pb-2">
                        <!-- Activity Section -->
                        <h6 class="small fw-bold text-uppercase text-muted mb-2 mt-2"><i class="fas fa-walking me-1"></i> Activities</h6>
                        <div class="itinerary-selection-container mb-3" id="container_act_${i}">
                            ${(activities || []).map(a => renderItineraryCard(i, 'activity', a)).join('')}
                            ${(!activities || activities.length === 0) ? '<p class="small text-muted fst-italic">No activities available.</p>' : ''}
                        </div>

                        <!-- Place Section -->
                        <h6 class="small fw-bold text-uppercase text-muted mb-2 mt-3"><i class="fas fa-camera me-1"></i> Places</h6>
                        <div class="itinerary-selection-container" id="container_place_${i}">
                            ${(places || []).map(p => renderItineraryCard(i, 'place', p)).join('')}
                             ${(!places || places.length === 0) ? '<p class="small text-muted fst-italic">No places available.</p>' : ''}
                        </div>

                         <!-- Custom Plan Textarea -->
                        <div class="day-plan-container">
                            <label class="day-plan-label d-block text-primary"><i class="fas fa-edit me-1"></i> Add your this day plan</label>
                            <textarea id="day_plan_${i}" class="form-control form-control-sm day-custom-plan" rows="3" placeholder="Describe your own plans for Day ${i}..." oninput="updateItineraryPrefs()"></textarea>
                        </div>
                    </div>
                </div>
            </div>
        `;
    }

    html += `</div></div>`;
    container.innerHTML = html;

    // Initialize the default plan (Free Day/Time) so it's ready even if user doesn't interact
    setTimeout(() => {
        if (typeof window.updateItineraryPrefs === 'function') {
            window.updateItineraryPrefs();
        }
    }, 100);

    // Helper: Render individual card HTML
    function renderItineraryCard(day, type, item) {
        const id = item.activity_id || item.place_id || item.tp_id;
        const name = item.activity_name || item.place_name || 'Exploring Item';
        const imgPath = item.images_url || item.image_url || item.place_img;
        const img = window.getPublicImageUrl(imgPath);
        const price = parseFloat(item.price || item.entry_fee) || 0;
        const desc = item.description || item.place_description || '';
        const groupName = `${type}_day_${day}`;

        // Detailed Data Rows with Icons
        let detailsHtml = '';
        if (type === 'activity') {
            detailsHtml = `
                <div class="item-details-grid mt-2">
                    ${item.activity_type ? `<div class="detail-row"><i class="fas fa-tag"></i> <span>${item.activity_type}</span></div>` : ''}
                    ${item.duration ? `<div class="detail-row"><i class="fas fa-hourglass-half"></i> <span>${item.duration}</span></div>` : ''}
                    ${(item.start_time && item.end_time) ? `<div class="detail-row"><i class="fas fa-clock"></i> <span>${item.start_time.slice(0, 5)} - ${item.end_time.slice(0, 5)}</span></div>` : ''}
                    ${item.difficulty_level ? `<div class="detail-row"><i class="fas fa-mountain"></i> <span>${item.difficulty_level}</span></div>` : ''}
                    ${item.age_limit ? `<div class="detail-row"><i class="fas fa-user-check"></i> <span>Age: ${item.age_limit}+</span></div>` : ''}
                    ${item.location ? `<div class="detail-row full-width"><i class="fas fa-map-marker-alt"></i> <span class="text-truncate">${item.location}</span></div>` : ''}
                </div>
                ${price > 0 ? `<div class="mt-2 fw-bold text-success"><i class="fas fa-indian-rupee-sign me-1"></i>${price.toLocaleString()} per person</div>` : ''}
            `;
        } else {
            detailsHtml = `
                <div class="item-details-grid mt-2">
                    ${item.place_type ? `<div class="detail-row"><i class="fas fa-landmark"></i> <span>${item.place_type}</span></div>` : ''}
                    ${item.place_location ? `<div class="detail-row full-width"><i class="fas fa-map-marker-alt"></i> <span class="text-truncate">${item.place_location}</span></div>` : ''}
                </div>
                ${desc ? `<div class="item-quote mt-2"><i class="fas fa-quote-left text-primary opacity-50 me-1" style="font-size: 0.6rem;"></i> ${desc.length > 80 ? desc.substring(0, 80) + '...' : desc}</div>` : ''}
            `;
        }

        return `
            <div class="timeline-item-card d-block mb-3 position-relative" onclick="selectItineraryItem(${day}, '${type}', '${id}', '${name.replace(/'/g, "\\'")}', ${price}, this)" 
                data-day="${day}" data-type="${type}" data-id="${id}" data-name="${name}" data-price="${price}">
                
                <!-- Radio Button Visual -->
                <div class="position-absolute top-0 end-0 mt-2 me-2">
                    <input class="form-check-input itinerary-radio" type="radio" name="${groupName}" value="${id}" style="pointer-events: none;"> 
                </div>

                <div class="d-flex position-relative">
                    <div class="item-img-wrapper me-3">
                        <img src="${img}" alt="${name}" onerror="handleImageError(this, '${type === 'activity' ? 'activities' : 'places'}')">
                    </div>
                    <div class="flex-grow-1 overflow-hidden pe-4">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <h6 class="fw-bold mb-0 text-dark text-truncate" title="${name}">${name}</h6>
                        </div>
                        ${detailsHtml}
                    </div>
                </div>
            </div>
        `;
    }

    // Global Handler for Selection
    window.selectItineraryItem = function (day, type, id, name, price, element) {
        // 1. Single Selection Logic (Radio Behavior)
        const container = document.getElementById(`container_${type === 'activity' ? 'act' : 'place'}_${day}`);

        // Remove 'selected' from all siblings
        const allCards = container.querySelectorAll('.timeline-item-card');
        allCards.forEach(c => {
            c.classList.remove('selected');
            const radio = c.querySelector('input[type="radio"]');
            if (radio) radio.checked = false;
        });

        // Select clicked item
        element.classList.add('selected');
        const radio = element.querySelector('input[type="radio"]');
        if (radio) radio.checked = true;

        // 2. Update Preferences & Price
        updateItineraryPrefs();
    };

    // Helper: Update hidden data and price
    window.updateItineraryPrefs = function () {
        if (!document.getElementById('price-activities')) {
            const input = document.createElement('input');
            input.type = 'hidden';
            input.id = 'price-activities';
            input.value = 0;
            document.body.appendChild(input);
        }

        let totalExtra = 0;
        let activityIds = [];
        window.selectedActivityDetails = []; // Global store for summary
        const form = document.getElementById('bookingForm');

        const hotelId = form ? form.dataset.selectedHotelId : null;
        const transportMode = window.selectedTransportMode || 'FLIGHT';

        for (let i = 1; i <= totalDays; i++) {
            // Single Select logic is maintained by radio buttons in UI
            const selPlace = document.querySelector(`.timeline-item-card.selected[data-day="${i}"][data-type="place"]`);
            const selAct = document.querySelector(`.timeline-item-card.selected[data-day="${i}"][data-type="activity"]`);
            const notes = document.getElementById(`day_plan_${i}`)?.value || "";

            let dayCost = 0;
            const dayActs = [];
            const dayPlaces = [];
            const dayActIds = [];
            const dayPlaceIds = [];

            if (selAct) {
                const price = parseFloat(selAct.dataset.price) || 0;
                dayCost += price;
                dayActs.push(selAct.dataset.name);
                dayActIds.push(selAct.dataset.id);

                // Track for comma-separated IDs (preventing duplicates in analytics string)
                if (!activityIds.includes(selAct.dataset.id)) {
                    activityIds.push(selAct.dataset.id);
                }

                window.selectedActivityDetails.push({
                    day: i,
                    type: 'Activity',
                    name: selAct.dataset.name,
                    price: price
                });
            }

            if (selPlace) {
                const price = parseFloat(selPlace.dataset.price) || 0;
                dayCost += price;
                dayPlaces.push(selPlace.dataset.name);
                dayPlaceIds.push(selPlace.dataset.id);

                // Track for comma-separated IDs (with P prefix for places)
                const placeIdPrefixed = 'P' + selPlace.dataset.id;
                if (!activityIds.includes(placeIdPrefixed)) {
                    activityIds.push(placeIdPrefixed);
                }

                window.selectedActivityDetails.push({
                    day: i,
                    type: 'Place',
                    name: selPlace.dataset.name,
                    price: price
                });
            }

            totalExtra += dayCost;

            // [NEW] Structure matching User Request
            /*
            "Day 1": {
                "notes": "no",
                "place": { "name": "...", "price": "0" } || null,
                "activity": { "name": "...", "price": "3000" } || null,
                "daily_estimated_cost": 3000
            }
            */

            let activityObj = null;
            if (selAct) {
                activityObj = {
                    name: selAct.dataset.name,
                    price: selAct.dataset.price || "0",
                    id: selAct.dataset.id // Keeping ID for reference if needed, though not in strict req
                };
            }

            let placeObj = null;
            if (selPlace) {
                placeObj = {
                    name: selPlace.dataset.name,
                    price: selPlace.dataset.price || "0",
                    id: selPlace.dataset.id
                };
            }

            dayWisePlan[`Day ${i}`] = {
                notes: notes || "no",
                place: placeObj,
                activity: activityObj,
                daily_estimated_cost: dayCost,
                // Internal fields for processing (optional, but good to keep for logic)
                activities: dayActs,
                visits: dayPlaces
            };
        }

        document.getElementById('price-activities').value = totalExtra;
        if (form) {
            form.dataset.dayWisePlan = JSON.stringify(dayWisePlan);
            form.dataset.selectedActivityIds = activityIds.join(',');
        }
        calculatePrice();
    };
}

// Consolidated DOMContentLoaded listener moved to the end of file

/**
 * Load Booking Data for Editing
 */
function loadBookingForEdit(bookingId) {
    const bookings = JSON.parse(localStorage.getItem('tripzaa_bookings')) || [];
    const booking = bookings.find(b => b.id == bookingId);

    if (!booking) {
        alert('Booking not found for editing.');
        return;
    }

    // Change Title & Button
    document.querySelector('.card-header h2').innerHTML = '<i class="fas fa-edit me-2"></i>Modify Your Booking';
    const submitBtn = document.querySelector('button[type="submit"]');
    submitBtn.innerHTML = 'Update Booking <i class="fas fa-check ms-2"></i>';

    // Store ID for update
    document.getElementById('bookingForm').dataset.editId = bookingId;

    // Populate Basic Fields
    setInputValue('packageSelect', booking.package);
    setInputValue('travelDate', booking.date);
    setInputValue('travelers', booking.travelers);
    setInputValue('firstName', booking.primaryTraveler.name.split(' ')[0]);
    setInputValue('lastName', booking.primaryTraveler.name.split(' ').slice(1).join(' '));
    setInputValue('age', booking.primaryTraveler.age);
    setInputValue('gender', booking.primaryTraveler.gender);
    setInputValue('email', booking.email);
    setInputValue('phone', booking.primaryTraveler.contact.phone);
    setInputValue('specialRequests', booking.globalRequest);

    // Populate Customizations (Visual & Hidden)
    if (booking.details) {
        // Accommodation
        if (booking.details.accommodation) {
            const accOption = document.querySelector(`.selection-card[onclick*="'${booking.details.accommodation}'"]`);
            if (accOption) accOption.click();
        }

        // Meal
        if (booking.details.meal) {
            const mealOption = document.querySelector(`.selection-card[onclick*="'${booking.details.meal}'"]`);
            if (mealOption) mealOption.click();
        }

        // Insurance
        if (booking.details.insurance) {
            const insOption = document.querySelector(`.selection-card[onclick*="'${booking.details.insurance}'"]`);
            if (insOption) insOption.click();
        }

        // Addons (Toggle Options)
        if (booking.details.addons) {
            // New structure stores simple boolean/map in details.addons? 
            // The previous save logic was: details: { addons: { pickup: true... } }
            // Let's support the JSON addons saved structure.

            // Wait, previous save logic in handleBookingSubmit (old) didn't save the full addons map properly. 
            // It just saved { pickup: true, guide: true }. 
            // We need to match the 'selected-addons' JSON structure for full restoration.
            // Let's assume we will save 'details.rawAddons' which is the JSON string/object.

            if (booking.details.rawAddons) {
                const addons = booking.details.rawAddons;
                for (const key in addons) {
                    const toggleCard = document.querySelector(`.selection-card[onclick*="'${key}'"]`);
                    // Click only if not already selected (avoid double toggle)
                    if (toggleCard && !toggleCard.classList.contains('selected')) {
                        toggleCard.click();
                    }
                }
            }
        }

        // Flight Details
        if (booking.details.transportInfo) {
            setInputValue('flightNumber', booking.details.transportInfo.flightNumber);
            setInputValue('arrivalTime', booking.details.transportInfo.arrivalTime);
        }
    }

    // Additional Travelers
    if (booking.additionalTravelers && booking.additionalTravelers.length > 0) {
        updateTravelerFields(booking.travelers); // Create fields
        // Small delay to allow DOM update
        setTimeout(() => {
            const cards = document.querySelectorAll('#additionalTravelers .card-body');
            booking.additionalTravelers.forEach((t, index) => {
                if (cards[index]) {
                    cards[index].querySelector('.traveler-name').value = t.name;
                    cards[index].querySelector('.traveler-age').value = t.age;
                    cards[index].querySelector('.traveler-gender').value = t.gender;
                    cards[index].querySelector('.traveler-pref').value = t.preferences;
                }
            });
        }, 50);
    }

    // Recalculate
    setTimeout(calculatePrice, 100);
}


// Payment Method Toggle
window.togglePaymentMethod = function (method, element) {
    // UI Update
    document.querySelectorAll('.payment-card').forEach(el => el.classList.remove('selected'));
    element.classList.add('selected');

    // Form Visibility
    document.querySelectorAll('.payment-form').forEach(el => el.classList.add('d-none'));

    if (method === 'card') {
        document.getElementById('pay-card-form').classList.remove('d-none');
    } else if (method === 'upi') {
        document.getElementById('pay-upi-form').classList.remove('d-none');
    } else if (method === 'netbanking') {
        document.getElementById('pay-net-form').classList.remove('d-none');
    }
};

// Form Submission
window.handleBookingSubmit = async function (event) {
    if (event) event.preventDefault();

    const form = document.getElementById('bookingForm');
    // Check Auth
    const currentUser = Auth.getCurrentUser();
    if (!currentUser) {
        alert("Please login to proceed with booking.");
        window.location.href = 'login.html';
        return;
    }

    const submitBtn = document.getElementById('requestQuoteBtn') || form.querySelector('button[type="submit"]');
    if (!submitBtn) return; // Guard clause

    const oldText = submitBtn.innerHTML;
    submitBtn.disabled = true;
    submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Processing...';

    let createdBookingId = null;

    try {
        // Helper to safely get value from element
        const getValue = (id, fallback = '') => document.getElementById(id)?.value || fallback;
        const getText = (id, fallback = '') => document.getElementById(id)?.innerText || fallback;

        const rawUserId = currentUser.id;
        // [FIX] Ensure special request is captured correctly and trimmed
        const valSpl = document.getElementById('special-req');
        const specialRequest = valSpl ? valSpl.value.trim() : '';
        console.log("Captured Special Request:", specialRequest);

        // 0. Robust Validation
        const travelerCards = document.querySelectorAll('#travelerContainer .traveler-card');
        if (travelerCards.length === 0) {
            alert("Please add at least one traveler.");
            throw new Error("Validation Failed: No travelers");
        }

        // Validate individual traveler fields
        let travelerIncomplete = false;
        travelerCards.forEach((card, index) => {
            const inputs = card.querySelectorAll('input[required], select[required]');
            inputs.forEach(input => {
                if (!input.value) {
                    travelerIncomplete = true;
                    input.classList.add('is-invalid');
                    card.classList.add('expanded'); // Expand card to show error
                } else {
                    input.classList.remove('is-invalid');
                }
            });
        });

        if (travelerIncomplete) {
            alert("Please fill in all required traveler details.");
            throw new Error("Validation Failed: Incomplete traveler details");
        }

        const travelDate = getValue('travelDate');
        if (!travelDate) {
            alert("Please select a travel date.");
            throw new Error("Validation Failed: No travel date");
        }

        const selectedDate = new Date(travelDate);
        const today = new Date();
        today.setHours(0, 0, 0, 0);
        if (selectedDate < today) {
            alert("Travel date cannot be in the past.");
            throw new Error("Validation Failed: Date in past");
        }

        // Validate Itinerary Selection (At least one activity or visit)
        const dayWisePlanRaw = form.dataset.dayWisePlan || '{}';
        let dayWisePlanData = {};
        try { dayWisePlanData = JSON.parse(dayWisePlanRaw); } catch (e) { }

        let hasSelection = false;
        for (const day in dayWisePlanData) {
            if (dayWisePlanData[day].activities.length > 0 || dayWisePlanData[day].visits.length > 0) {
                hasSelection = true;
                break;
            }
        }
        if (!hasSelection) {
            alert("Please select at least one activity or place to visit in your itinerary.");
            throw new Error("Validation Failed: No itinerary items selected");
        }

        // Validate Transport
        const isTransportRequired = window.isTransportSelected;
        let transportTypeVal = 'Self Arranged';

        if (isTransportRequired) {
            const tProvider = getValue('t_provider');
            transportTypeVal = document.getElementById('input-transport')?.value || 'Not Selected';

            if (!tProvider || transportTypeVal === 'Not Selected') {
                alert("Please select a transport mode and provider.");
                document.getElementById('t_provider')?.focus();
                throw new Error("Validation Failed: No transport selection");
            }
        }

        // Validate Hotel
        const hotelSelected = document.querySelector('input[name="hotel_select"]:checked');
        if (!hotelSelected) {
            alert("Please select a hotel for your stay.");
            throw new Error("Validation Failed: No hotel selection");
        }

        // 1. Prepare Data
        const adults = parseInt(getValue('travelers', '1')) || 1;
        const children = parseInt(getValue('children', '0')) || 0;
        const rooms = parseInt(getValue('user_room_count', '1')) || 1;
        const totalPax = adults + children;
        const roomType = getValue('input-room', 'Standard');
        const hotelName = hotelSelected.closest('.selection-card').querySelector('h5').innerText;
        const hotelPrice = parseFloat(document.getElementById('price-hotel')?.value) || 0;
        const mealPlan = getValue('user_meal_pref', 'Breakfast Only');

        // Calculate End Date
        const duration = parseInt(form.dataset.packageDuration) || 1;
        const endDate = new Date(selectedDate);
        endDate.setDate(endDate.getDate() + duration);
        const endDateStr = endDate.toISOString().split('T')[0];

        // Amounts & Snapshotting
        const basePPS = parseFloat(document.getElementById('basePrice')?.value) || 0;
        const baseFare = (basePPS * adults) + (basePPS * 0.70 * children);
        const hotelCost = hotelPrice * adults;
        const activityPricePerPerson = parseFloat(document.getElementById('price-activities')?.value || 0);
        const activityTotalCost = activityPricePerPerson * totalPax;
        const transportPricePerPerson = isTransportRequired ? parseFloat(document.getElementById('price-transport')?.value || 0) : 0;
        const transportTotalCost = transportPricePerPerson * totalPax;

        // [NEW] Aggregate ALL Activity and Place IDs from Itinerary (User Request)
        const allSelectedIds = new Set();
        if (dayWisePlanData) {
            Object.values(dayWisePlanData).forEach(day => {
                // Add Activity IDs
                if (day.activities && Array.isArray(day.activities)) {
                    day.activities.forEach(item => {
                        if (item.id) allSelectedIds.add(item.id);
                    });
                }
                // Add Place/Visit IDs
                if (day.visits && Array.isArray(day.visits)) {
                    day.visits.forEach(item => {
                        if (item.id) allSelectedIds.add(item.id);
                    });
                }
            });
        }

        const activityIds = Array.from(allSelectedIds).join(',');

        const subTotal = baseFare + hotelCost + activityTotalCost + transportTotalCost;
        if (subTotal <= 0) {
            alert("Booking amount must be greater than zero.");
            throw new Error("Validation Failed: Total amount is zero");
        }

        const taxAmount = subTotal * 0.05;
        const totalAmount = subTotal + taxAmount;

        // Detailed Price Summary Snapshot
        const priceSummary = `Base: ₹${baseFare.toLocaleString()} | Hotel: ₹${hotelCost.toLocaleString()} (${hotelName}) | Activities: ₹${activityTotalCost.toLocaleString()} | Transport: ${isTransportRequired ? '₹' + transportTotalCost.toLocaleString() : 'Self'} | GST (5%): ₹${taxAmount.toLocaleString()} | Grand Total: ₹${totalAmount.toLocaleString()}`;

        const bookingPayload = {
            u_id: rawUserId,
            p_id: form.dataset.selectedPackageId ? parseInt(form.dataset.selectedPackageId) : null,
            cp_id: form.dataset.cpId ? parseInt(form.dataset.cpId) : null,
            h_id: form.dataset.selectedHotelId ? parseInt(form.dataset.selectedHotelId) : null,
            activity_id: activityIds,
            s_date: travelDate,
            e_date: endDateStr,
            num_of_person: totalPax,
            amount: subTotal,
            tax: taxAmount,
            total_amount: totalAmount,
            payment_status: 'pending',
            booking_status: 'pending',
            number_of_adults: adults,
            number_of_children: children,
            number_of_rooms: rooms,
            room_type: roomType,
            meal_plan: mealPlan,
            transport_type: transportTypeVal,
            spe_req: specialRequest,
            day_wise_plan: dayWisePlanData,
            description: priceSummary,
            created_at: new Date().toISOString()
        };

        // 2. Insert Booking (Step 1 of Transcation)
        const { data: bookingData, error: bookingError } = await window.supabaseClient
            .from('booking')
            .insert([bookingPayload])
            .select()
            .single();

        if (bookingError) throw bookingError;
        createdBookingId = bookingData.b_id;

        // 3. Insert Transport Details (Step 2 of Transaction) - ONLY IF SELECTED
        if (isTransportRequired) {
            const transportRaw = getValue('input-transport-details', '{}');
            let transportData = {};
            try { transportData = JSON.parse(transportRaw); } catch (e) { }

            if (transportData.mode) {
                const modeFormatted = transportData.mode.charAt(0).toUpperCase() + transportData.mode.slice(1).toLowerCase();
                const pkgCity = getText('summaryCity') || '';

                const transportPayload = {
                    b_id: createdBookingId,
                    transport_type: modeFormatted,
                    transport_name: transportData.provider,
                    transport_number: transportData.number || 'N/A',
                    travel_class: transportData.travel_class,
                    seat_numbers: `${transportData.total_seats} Seats`,
                    departure_city: 'User Origin',
                    destination_city: pkgCity,
                    departure_date: travelDate,
                    departure_time: transportData.dept_time || null,
                    arrival_time: transportData.arr_time || null,
                    price: transportTotalCost
                };

                const { error: transportError } = await window.supabaseClient
                    .from('transport')
                    .insert([transportPayload]);

                if (transportError) throw transportError;
            }
        }

        // 4. Insert Travelers (Step 3 of Transaction)
        const travelersPayload = [];
        travelerCards.forEach((card, index) => {
            const getElVal = (selector) => card.querySelector(selector)?.value || '';
            const fileInput = card.querySelector('.traveler-id-file');
            const fileName = fileInput?.files[0]?.name || '';

            travelersPayload.push({
                b_id: createdBookingId,
                full_name: `${getElVal('.traveler-given-name')} ${getElVal('.traveler-sure-name')}`,
                gender: getElVal('.traveler-gender'),
                dob: getElVal('.traveler-dob') || null,
                age: parseInt(getElVal('.traveler-age')) || 0,
                id_proof_type: getElVal('.traveler-id-type'),
                id_proof_num: getElVal('.traveler-id-number'),
                contact_email: getElVal('.traveler-email'),
                contact_phone: getElVal('.traveler-phone'),
                id_proof_img: fileName
            });
        });

        const { error: travelerError } = await window.supabaseClient
            .from('travelers')
            .insert(travelersPayload);

        if (travelerError) throw travelerError;

        // 5. Success
        alert("Booking request sent successfully! \nReference ID: " + createdBookingId);
        window.location.href = 'myBooking.html';

    } catch (err) {
        window.handleSupabaseError(err, 'Booking Submission');

        // Manual Rollback Logic
        if (createdBookingId) {
            console.warn("Rolling back booking ID:", createdBookingId);
            await window.supabaseClient.from('booking').delete().eq('b_id', createdBookingId);
        }

        if (err.message.includes("Validation Failed")) {
            // Error already alerted or handled above
        } else {
            alert("An error occurred during booking: " + (err.message || "Unknown error"));
        }
    } finally {
        submitBtn.disabled = false;
        submitBtn.innerHTML = oldText;
    }
};

function saveBooking(data, isUpdate) {
    // Deprecated
}

// Helper for default images
const defaultImages = {
    flight: 'https://images.pexels.com/photos/91217/pexels-photo-91217.jpeg?auto=compress&cs=tinysrgb&w=600', // Airplane
    hotel: 'https://images.pexels.com/photos/261102/pexels-photo-261102.jpeg?auto=compress&cs=tinysrgb&w=600', // Luxury Hotel
    cab: 'https://images.pexels.com/photos/3764984/pexels-photo-3764984.jpeg?auto=compress&cs=tinysrgb&w=600', // Taxi/Car
    custom: 'https://images.pexels.com/photos/3278215/pexels-photo-3278215.jpeg?auto=compress&cs=tinysrgb&w=600' // Travel Vibe
};

/**
 * Check for URL parameters from Service Modals
 */
function checkUrlParams() {
    const params = new URLSearchParams(window.location.search);
    const serviceType = params.get('serviceType');
    const cpId = params.get('cp_id');

    // Store custom package ID if present
    if (cpId) {
        const form = document.getElementById('bookingForm');
        if (form) form.dataset.cpId = cpId;
    }

    // Check for generic package booking (from Home or Packages page)
    const pkgName = params.get('package');
    const packageId = params.get('package_id');

    if (packageId) {
        // Fetch from DB
        (async () => {
            try {
                const { data: pkg, error } = await window.supabaseClient
                    .from('package_details')
                    .select('*')
                    .eq('p_id', packageId)
                    .single();

                if (pkg) {
                    setInputValue('packageSelect', pkg.p_name);

                    const basePriceEl = document.getElementById('basePrice');
                    if (basePriceEl) {
                        basePriceEl.value = pkg.per_person_price;
                        // Trigger recalculate
                        const totalEl = document.getElementById('totalPrice');
                        if (totalEl) totalEl.innerText = '₹' + pkg.per_person_price.toLocaleString('en-IN');
                    }

                    // Show Image & Sticky Summary
                    const imgElement = document.getElementById('summaryImg');
                    if (imgElement) imgElement.src = window.fixImagePath(pkg.image_url) || `https://source.unsplash.com/800x600/?${pkg.p_city}`;

                    setText('summaryPkgName', pkg.p_name);
                    setText('summaryCity', pkg.p_city);
                    setText('summaryType', `${pkg.category} • ${pkg.p_type || 'Family'}`);

                    // Render New Sections
                    renderPackageDetails(pkg);
                    await renderHotelDetails(pkg.p_city, packageId);
                    await renderTransportDetails(pkg.p_city, pkg.category);
                    await renderItineraryPlan(packageId, pkg.days, pkg.p_city);

                    // Pre-fill Dates
                    const today = new Date();
                    const nextWeek = new Date(today);
                    nextWeek.setDate(today.getDate() + 7);

                    const checkOut = new Date(nextWeek);
                    checkOut.setDate(nextWeek.getDate() + (pkg.days || 5));

                    const dateOptions = { day: '2-digit', month: 'short', year: '2-digit' };
                    setText('summCheckIn', nextWeek.toLocaleDateString('en-GB', dateOptions));
                    setText('summCheckOut', checkOut.toLocaleDateString('en-GB', dateOptions));

                    // Hidden Date Field
                    const travelDateEl = document.getElementById('travelDate');
                    if (travelDateEl) travelDateEl.value = nextWeek.toISOString().split('T')[0];

                    // Store selected package ID and Duration
                    // Store selected package ID and Duration
                    const form = document.getElementById('bookingForm');
                    if (form) {
                        form.dataset.selectedPackageId = packageId;
                        form.dataset.packageDuration = pkg.days || 5;
                    }

                    // Initialize Traveler Details
                    const ad = parseInt(document.getElementById('travelers')?.value) || 1;
                    const ch = parseInt(document.getElementById('children')?.value) || 0;
                    if (window.renderTravelerDetails) window.renderTravelerDetails(ad + ch);

                    calculatePrice();
                } else {
                    alert("Package details could not be loaded. Please try again.");
                    // window.location.href = 'packages.html'; 
                    // Commented out redirect to allow debugging if needed, but alert is crucial.
                }
            } catch (err) {
                window.handleSupabaseError(err, 'Autofill Package');
                alert("An error occurred while loading the booking details.");
            }
        })();
        return;
    }

    if (pkgName) {
        setInputValue('packageSelect', decodeURIComponent(pkgName));

        const price = params.get('price');
        if (price) {
            const basePrice = parseInt(price);
            const basePriceEl = document.getElementById('basePrice');
            if (basePriceEl) {
                basePriceEl.value = basePrice;
                // Initial update, calculatePrice will handle the rest
                document.getElementById('totalPrice').innerText = '₹' + basePrice.toLocaleString('en-IN');
            }
        }

        const image = params.get('image');
        if (image) {
            const imgContainer = document.getElementById('packageImageContainer');
            const imgElement = document.getElementById('selectedPackageImg');
            if (imgContainer && imgElement) {
                imgElement.src = window.fixImagePath(decodeURIComponent(image));
                imgContainer.classList.remove('d-none');
            }
        }

        // Return early or continue? 
        // Logic for services below might overwrite if mixed, but usually mutex.
        // Let's recalculate and return.
        calculatePrice();
        return;
    }

    if (!serviceType) return;

    // Map parameters to form fields
    if (serviceType === 'flight') {
        const origin = params.get('origin');
        const destination = params.get('destination');
        const date = params.get('date');
        const flightClass = params.get('class');

        // Construct a package name
        const pkgName = `Flight: ${origin} to ${destination} (${flightClass})`;
        setInputValue('packageSelect', pkgName);
        setInputValue('travelDate', date);


    } else if (serviceType === 'hotel') {
        const destination = params.get('destination');
        const checkin = params.get('checkin');
        const guests = params.get('guests');

        const pkgName = `Hotel in ${destination}`;
        setInputValue('packageSelect', pkgName);
        setInputValue('travelDate', checkin);
        setInputValue('travelers', guests);
        renderHotelDetails(destination);

    } else if (serviceType === 'cab') {
        const type = params.get('cabType');
        const pickup = params.get('pickup');
        const drop = params.get('drop');
        const date = params.get('date');

        const pkgName = `Transport: ${type} from ${pickup} to ${drop}`;
        setInputValue('packageSelect', pkgName);
        setInputValue('travelDate', date);

    }

    // Recalculate price if needed
    calculatePrice();

    // Set Default Image for Service Type
    const imgContainer = document.getElementById('packageImageContainer');
    const imgElement = document.getElementById('selectedPackageImg');
    if (imgContainer && imgElement && defaultImages[serviceType]) {
        imgElement.src = defaultImages[serviceType];
        imgContainer.classList.remove('d-none');
    }
}

function setInputValue(id, value) {
    const el = document.getElementById(id);
    if (el && value) {
        el.value = value;
    }
}

// Initialize on load
document.addEventListener('DOMContentLoaded', async () => {
    // Page-level Auth Guard: Redirect if not logged in
    if (typeof Auth !== 'undefined' && !Auth.isLoggedIn()) {
        showNotification("Please login to proceed with booking.", "warning");
        setTimeout(() => {
            window.location.href = 'login.html';
        }, 1500);
        return;
    }

    // 1. Check for Edit Mode
    const params = new URLSearchParams(window.location.search);
    const editId = params.get('editId');

    if (editId) {
        loadBookingForEdit(editId);
    } else {
        checkUrlParams();
    }

    // Initialize Price
    calculatePrice();

    // Autofill User Details if Logged In
    const user = Auth.getCurrentUser();
    if (user) {
        // Pre-fill Email from Session
        setInputValue('email', user.email);

        try {
            // Fetch Full Profile for Phone/Name
            const { data: profile, error } = await window.supabaseClient
                .from('user')
                .select('*')
                .eq('u_id', user.u_id || user.id)
                .single();

            if (profile) {
                // Name
                if (profile.full_name) {
                    const parts = profile.full_name.split(' ');
                    // Wait for fields to be generated
                    setTimeout(() => {
                        const firstCard = document.querySelector('#traveler-1');
                        if (firstCard) {
                            const givenNameEl = firstCard.querySelector('.traveler-given-name');
                            const sureNameEl = firstCard.querySelector('.traveler-sure-name');
                            const emailEl = firstCard.querySelector('.traveler-email');
                            const phoneEl = firstCard.querySelector('.traveler-phone');
                            const addressEl = firstCard.querySelector('.traveler-address');

                            if (givenNameEl) givenNameEl.value = parts[0] || '';
                            if (sureNameEl) sureNameEl.value = parts.slice(1).join(' ') || '';
                            if (emailEl) emailEl.value = profile.email || user.email;
                            if (phoneEl) phoneEl.value = profile.phone_no || '';
                            if (addressEl) addressEl.value = profile.address || '';
                        }
                    }, 500);
                }
            } else {
                // Fallback to session
                setTimeout(() => {
                    const firstCard = document.querySelector('#traveler-1');
                    if (firstCard) {
                        const givenNameEl = firstCard.querySelector('.traveler-given-name');
                        const sureNameEl = firstCard.querySelector('.traveler-sure-name');
                        const emailEl = firstCard.querySelector('.traveler-email');

                        if (givenNameEl) givenNameEl.value = user.firstName || '';
                        if (sureNameEl) sureNameEl.value = user.lastName || '';
                        if (emailEl) emailEl.value = user.email || '';
                    }
                }, 500);
            }
        } catch (err) {
            console.error("Autofill error:", err);
            // Fallback
            if (user.firstName) setInputValue('firstName', user.firstName);
            if (user.lastName) setInputValue('lastName', user.lastName);
        }
    }
});


/**
 * Calculate Age from DOB
 */
window.calculateAge = function (dobString) {
    if (!dobString) return "";
    const today = new Date();
    const birthDate = new Date(dobString);
    let age = today.getFullYear() - birthDate.getFullYear();
    const m = today.getMonth() - birthDate.getMonth();
    if (m < 0 || (m === 0 && today.getDate() < birthDate.getDate())) {
        age--;
    }
    return age >= 0 ? age : 0;
};

// End of file
function toggleCard(id) {
    const card = document.getElementById(id);
    if (card) {
        // Toggle display
        // Assuming simple toggle. Or specific class logic.
        // Based on other cards, maybe just rely on bootstrap or custom css?
        // Let's perform a simple show/hide if no class exists.
        // Actually, looking at renderTransportDetails, it uses toggleCard too.
        // Assuming toggleCard is valid or needs to be global.
        // If it's not defined, I should define it.
        // I will define it just in case.
        if (card.style.display === 'none') {
            card.style.display = 'block';
        } else {
            card.style.display = 'none';
        }
    }
}

/**
 * Render Traveler Details Forms
 */
window.renderTravelerDetails = function (count = 1) {
    const container = document.getElementById('travelerContainer');
    if (!container) return;

    const existingCards = container.querySelectorAll('.traveler-info-card');
    const currentCount = existingCards.length;

    if (count === currentCount) return;

    if (count > currentCount) {
        // Add more cards
        for (let i = currentCount; i < count; i++) {
            const cardHtml = `
                <div class="traveler-card traveler-info-card mb-3" data-index="${i}">
                    <div class="traveler-card-header" style="cursor: pointer; padding: 10px; background: #f8f9fa; border-bottom: 1px solid #ddd; display: flex; justify-content: space-between; align-items: center;" onclick="const body = this.nextElementSibling; body.style.display = body.style.display === 'none' ? 'block' : 'none';">
                        <h5 class="fw-bold m-0" style="font-size: 1rem;"><i class="fas fa-user me-2"></i> Traveler ${i + 1}</h5>
                        <i class="fas fa-chevron-down toggle-icon"></i>
                    </div>
                    <div class="traveler-card-body p-3 bg-white" id="traveler-card-${i}">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-bold">Given Name</label>
                                <input type="text" class="form-control form-control-sm traveler-given-name" placeholder="First Name" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-bold">Surname</label>
                                <input type="text" class="form-control form-control-sm traveler-sure-name" placeholder="Last Name" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-bold">Gender</label>
                                <select class="form-select form-select-sm traveler-gender">
                                    <option value="Male">Male</option>
                                    <option value="Female">Female</option>
                                    <option value="Other">Other</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-bold">Date of Birth</label>
                                <input type="date" class="form-control form-control-sm traveler-dob" onchange="const ageInput = this.closest('.row').querySelector('.traveler-age'); if(ageInput) ageInput.value = window.calculateAge(this.value);">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-bold">Age</label>
                                <input type="number" class="form-control form-control-sm traveler-age" min="1" placeholder="Age" required>
                            </div>

                             <div class="col-md-6">
                                <label class="form-label small fw-bold">Contact Email ${i === 0 ? '<small class="text-muted">(Primary)</small>' : ''}</label>
                                <input type="email" class="form-control form-control-sm traveler-email" placeholder="name@example.com">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-bold">Contact Phone</label>
                                <input type="tel" class="form-control form-control-sm traveler-phone" placeholder="+91 9876543210">
                            </div>

                             <div class="col-md-4">
                                <label class="form-label small fw-bold">ID Proof Type</label>
                                <select class="form-select form-select-sm traveler-id-type">
                                    <option value="Aadhaar">Aadhaar Card</option>
                                    <option value="Passport">Passport</option>
                                    <option value="PAN">PAN Card</option>
                                    <option value="Voter ID">Voter ID</option>
                                    <option value="Driving License">Driving License</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-bold">ID Proof Number</label>
                                <input type="text" class="form-control form-control-sm traveler-id-number" placeholder="ID Number">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-bold">Upload ID (Image/PDF)</label>
                                <input type="file" class="form-control form-control-sm traveler-id-file" accept="image/*,application/pdf">
                            </div>
                        </div>
                    </div>
                </div>
            `;
            const div = document.createElement('div');
            div.innerHTML = cardHtml.trim();
            container.appendChild(div.firstChild);
        }
    } else {
        // Remove cards from end
        for (let i = currentCount; i > count; i--) {
            container.removeChild(container.lastElementChild);
        }
    }
};
