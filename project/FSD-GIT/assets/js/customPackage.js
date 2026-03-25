// Import Supabase client if using module system, otherwise assume window.supabaseClient

document.addEventListener('DOMContentLoaded', async () => {
    // Page-level Auth Guard: Redirect if not logged in
    if (typeof Auth !== 'undefined' && !Auth.isLoggedIn()) {
        showNotification("Please login to access Custom Package features.", "warning");
        setTimeout(() => {
            window.location.href = 'login.html';
        }, 1500);
        return;
    }

    // --- Internal State & Price Snapshot ---
    window.priceSnapshot = {
        baseCost: 0,
        hotelCost: 0,
        itineraryCost: 0,
        transportCost: 0,
        tax: 0,
        total: 0,
        breakdown: [],
        lastUpdated: null
    };

    const DRAFT_STORAGE_KEY = 'tripzaa_custom_pkg_draft';

    // --- Estimated Budget Logic ---
    // --- Estimated Budget Logic ---
    window.updatePriceSummary = function () {
        const summaryContainer = document.getElementById('priceSummaryContainer');
        if (!summaryContainer) return;

        // 1. Travelers
        const adults = parseInt(document.getElementById('adults')?.value) || 1;
        const children = parseInt(document.getElementById('children')?.value) || 0;
        const totalTravelers = adults + children;

        // [NEW] Get Duration for Hotel Calculation
        const days = parseInt(document.getElementById('days')?.value) || 1;
        const nights = Math.max(1, days - 1);

        // 2. Hotel Cost
        const selectedHotel = document.querySelector('input[name="hotel_select"]:checked');
        const hotelPrice = selectedHotel?.dataset?.price ? parseFloat(selectedHotel.dataset.price) : 0;

        // Get Rooms
        const rooms = parseInt(document.getElementById('user_room_count')?.value) || 1;

        // Logic: Price * Rooms (Single stay fee approach as requested)
        const totalHotelCost = hotelPrice * rooms;

        // 3. Itinerary Cost & Detailed Breakdown
        let itineraryCostPerPerson = 0;
        let activityDetailsHtml = "";

        document.querySelectorAll('.itinerary-radio:checked').forEach(radio => {
            const price = parseFloat(radio.dataset.price) || 0;
            const name = radio.dataset.name || "Activity";
            const day = radio.dataset.day || "?";
            const type = radio.dataset.type || "item";

            if (price > 0 || name) {
                itineraryCostPerPerson += price;
                const totalForItem = price * totalTravelers;

                // Only show in breakdown if it has a cost or distinct name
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

        // Transport Cost (To be approved by Admin)
        const estimatedTransportCost = 0; // Currently 0 for custom packages in frontend

        // --- USE PRICE ENGINE ---
        const breakdown = window.PriceEngine.calculateCustom(
            totalTravelers,
            totalHotelCost,
            totalItineraryCost,
            estimatedTransportCost
        );

        const finalAmount = breakdown.total_amount;
        // Base Fee from Config (for display)
        const baseFeePerPerson = window.CONFIG?.CUSTOM_PKG_BASE_FEE || 5000;

        // Update Snapshot for submission safety
        window.priceSnapshot = {
            baseCost: breakdown.base_amount,
            hotelCost: breakdown.hotel_amount,
            itineraryCost: breakdown.activity_amount,
            transportCost: breakdown.transport_amount,
            tax: breakdown.tax,
            total: finalAmount,
            breakdown: Array.from(document.querySelectorAll('.itinerary-radio:checked')).map(r => ({
                id: r.value,
                name: r.dataset.name,
                price: parseFloat(r.dataset.price) || 0,
                day: r.dataset.day,
                type: r.dataset.type
            })),
            lastUpdated: new Date().toISOString()
        };

        summaryContainer.innerHTML = `
            <div class="price-card shadow-sm">
                <h5 class="fw-bold mb-4">Price Summary</h5>
                <div class="mb-2">
                   <div class="price-row">
                        <span>Package Base Cost <small class="text-muted d-block" style="font-size: 0.7em;">(Standard Fee)</small></span>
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
                        <span>Est. Transport <small class="d-block" style="font-size: 0.7em;">(${window.selectedTransportMode === 'Self Arranged' ? 'Self Arranged' : (window.selectedTransportMode || 'Not Selected')})</small></span>
                        <span class="fw-bold text-dark">${window.selectedTransportMode === 'Self Arranged' ? '₹0' : 'TBD (Admin Approval)'}</span>
                    </div>
                </div>
                
                <hr class="my-2" style="border-top: 1px dashed #ddd;">
                <div class="price-row">
                    <span>Tax (${(window.CONFIG?.GST_PERCENT * 100) || 5}%)</span>
                    <span class="fw-bold">${window.PriceEngine.formatPrice(breakdown.tax)}</span>
                </div>

                <div class="price-row total mt-3 pt-3 border-top">
                    <span>Total Estimate <small class="text-muted" style="font-size: 0.6em;">(incl. GST)</small></span>
                    <span class="text-primary">${window.PriceEngine.formatPrice(finalAmount)}*</span>
                </div>
                <p class="text-muted text-center mt-2 mb-3" style="font-size: 10px;">*Approximate estimate. Final quote/breakdown by agent.</p>
                
                <button type="button" id="requestQuoteBtn" onclick="window.handleBookingSubmit()" class="btn btn-primary w-100 py-3 fw-bold shadow-sm"
                    style="background-color: #FF6700; border: none;">
                    Request Quote <i class="fas fa-arrow-right ms-2"></i>
                </button>
                <div class="text-center mt-3">
                    <small class="text-muted"><i class="fas fa-lock me-1"></i> Your details are secure</small>
                </div>
            </div>
        `;
    };

    // --- Draft Auto-Save System ---
    window.saveDraft = function () {
        const form = document.getElementById('customPackageForm');
        if (!form) return;

        const formData = new FormData(form);
        const data = Object.fromEntries(formData.entries());

        // Capture dynamic state
        data.selectedHotel = document.querySelector('input[name="hotel_select"]:checked')?.value;
        data.selectedItinerary = Array.from(document.querySelectorAll('.itinerary-radio:checked')).map(r => r.id);
        data.transportMode = window.selectedTransportMode;
        data.userRoomCount = document.getElementById('user_room_count')?.value;
        data.userMealPref = document.getElementById('user_meal_pref')?.value;
        data.dayPlans = Array.from(document.querySelectorAll('.day-custom-plan')).map(t => ({ id: t.id, val: t.value }));
        data.travelersData = Array.from(document.querySelectorAll('#travelerContainer .traveler-card')).map(card => ({
            name: card.querySelector('.traveler-name').value,
            dob: card.querySelector('.traveler-dob').value,
            age: card.querySelector('.traveler-age').value,
            gender: card.querySelector('.traveler-gender').value,
            idType: card.querySelector('.traveler-id-type').value,
            idNum: card.querySelector('.traveler-id').value,
            phone: card.querySelector('.traveler-phone').value,
            email: card.querySelector('.traveler-email').value,
            special: card.querySelector('.traveler-special').value
        }));

        localStorage.setItem(DRAFT_STORAGE_KEY, JSON.stringify(data));
        console.log("Draft auto-saved at", new Date().toLocaleTimeString());
    };

    window.loadDraft = function () {
        const saved = localStorage.getItem(DRAFT_STORAGE_KEY);
        if (!saved) return;

        try {
            const data = JSON.parse(saved);
            const form = document.getElementById('customPackageForm');

            // 1. Basic Fields
            Object.keys(data).forEach(key => {
                const input = form.querySelector(`[name="${key}"]`);
                if (input && input.type !== 'radio' && input.type !== 'checkbox') {
                    input.value = data[key];
                }
            });

            // 2. Traveler Fields (Trigger generation)
            updateTravelerFields();

            // 3. Transport Mode
            if (data.transportMode) {
                window.setTransportType(data.transportMode);
            }

            // 4. Trigger City Change (Loads hotels and itinerary)
            const cityInput = document.getElementById('p_city');
            if (cityInput && cityInput.value) {
                cityInput.dispatchEvent(new Event('change'));
            }

            // 5. Restore dynamic selections (Wait for rendering)
            setTimeout(() => {
                // Hotel
                if (data.selectedHotel) {
                    const radio = document.getElementById(`hotel_${data.selectedHotel}`);
                    if (radio) {
                        radio.checked = true;
                        window.selectHotelRadio(data.selectedHotel);
                    }
                }

                // Itinerary
                if (data.selectedItinerary) {
                    data.selectedItinerary.forEach(id => {
                        const radio = document.getElementById(id);
                        if (radio) {
                            radio.checked = true;
                            window.updateTimelineSelection(radio);
                        }
                    });
                }

                // Day Plans
                if (data.dayPlans) {
                    data.dayPlans.forEach(p => {
                        const el = document.getElementById(p.id);
                        if (el) el.value = p.val;
                    });
                }

                // Traveler Data
                if (data.travelersData) {
                    const cards = document.querySelectorAll('#travelerContainer .traveler-card');
                    data.travelersData.forEach((t, i) => {
                        if (cards[i]) {
                            cards[i].querySelector('.traveler-name').value = t.name || "";
                            cards[i].querySelector('.traveler-dob').value = t.dob || "";
                            cards[i].querySelector('.traveler-age').value = t.age || "";
                            cards[i].querySelector('.traveler-gender').value = t.gender || "";
                            cards[i].querySelector('.traveler-id-type').value = t.idType || "Aadhaar";
                            cards[i].querySelector('.traveler-id').value = t.idNum || "";
                            cards[i].querySelector('.traveler-phone').value = t.phone || "";
                            cards[i].querySelector('.traveler-email').value = t.email || "";
                            cards[i].querySelector('.traveler-special').value = t.special || "";
                        }
                    });
                }

                // Final Update
                window.updatePriceSummary();
            }, 800);

        } catch (e) {
            console.warn("Could not load draft:", e);
        }
    };

    // --- UX: Inline Validation Helpers ---
    window.showError = function (elementId, message) {
        const el = document.getElementById(elementId);
        if (!el) return;
        el.classList.add('is-invalid');
        let feedback = el.nextElementSibling;
        if (!feedback || !feedback.classList.contains('invalid-feedback')) {
            feedback = document.createElement('div');
            feedback.className = 'invalid-feedback';
            el.parentNode.insertBefore(feedback, el.nextSibling);
        }
        feedback.innerText = message;
    };

    window.clearError = function (elementId) {
        const el = document.getElementById(elementId);
        if (!el) return;
        el.classList.remove('is-invalid');
    };

    // --- Helper: Age Calculation ---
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

    window.updateAgeFromDOB = function (dobInput) {
        const card = dobInput.closest('.traveler-card');
        if (!card) return;
        const ageInput = card.querySelector('.traveler-age');
        if (ageInput) {
            ageInput.value = window.calculateAge(dobInput.value);
        }
    };

    // --- Form Handling ---
    const form = document.getElementById('customPackageForm');

    // Traveler Fields Logic
    const adultsInput = document.getElementById('adults');
    const childrenInput = document.getElementById('children');

    function updateTravelerFields() {
        const adults = parseInt(adultsInput.value) || 0;
        const children = parseInt(childrenInput.value) || 0;
        const total = adults + children;
        const container = document.getElementById('travelerContainer');

        if (!container) return;

        // Clear if 0
        if (total === 0) {
            container.innerHTML = '<p class="text-muted small">Enter the total number of adults and children above to generate traveler forms.</p>';
            return;
        }

        const currentCards = container.querySelectorAll('.traveler-card');
        const currentCount = currentCards.length;

        if (total === currentCount) return;

        if (total > currentCount) {
            // Remove placeholder if exists
            if (container.querySelector('p')) container.innerHTML = '';

            for (let i = currentCount + 1; i <= total; i++) {
                const div = document.createElement('div');
                div.className = 'traveler-card p-3 mb-3 border rounded bg-light';
                div.innerHTML = `
                    <h6 class="text-secondary fw-bold mb-3"><i class="fas fa-user me-2"></i>Traveler ${i}</h6>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label small">Full Name</label>
                            <input type="text" class="form-control form-control-sm traveler-name" required placeholder="Name">
                            <div class="invalid-feedback">Name required.</div>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small">DOB</label>
                            <input type="date" class="form-control form-control-sm traveler-dob" required onchange="window.updateAgeFromDOB(this)">
                            <div class="invalid-feedback">DOB required.</div>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small">Age</label>
                            <input type="number" class="form-control form-control-sm traveler-age" required min="1" max="100" readonly>
                             <div class="invalid-feedback">1-100</div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small">Gender</label>
                            <select class="form-select form-select-sm traveler-gender" required>
                                <option value="">Select...</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                            <div class="invalid-feedback">Select gender.</div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small">ID Proof Type</label>
                            <select class="form-select form-select-sm traveler-id-type">
                                <option value="Aadhaar">Aadhaar</option>
                                <option value="Passport">Passport</option>
                                <option value="Voter ID">Voter ID</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small">ID Proof Number</label>
                            <input type="text" class="form-control form-control-sm traveler-id" placeholder="ID Number" required>
                            <div class="invalid-feedback">Invalid ID format.</div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small">Contact Phone</label>
                            <input type="tel" class="form-control form-control-sm traveler-phone" placeholder="Phone Number" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small">Contact Email</label>
                            <input type="email" class="form-control form-control-sm traveler-email" placeholder="Email Address" required>
                        </div>
                        <div class="col-md-12">
                            <label class="form-label small">ID Proof Image (Upload)</label>
                            <input type="file" class="form-control form-control-sm traveler-id-img" accept="image/*" required>
                            <div class="small text-muted mt-1">Upload a clear photo of your ID proof.</div>
                        </div>
                         <div class="col-12">
                            <label class="form-label small">Special Assistance (Optional)</label>
                            <textarea class="form-control form-control-sm traveler-special" rows="1" placeholder="e.g. Wheelchair, Meal preference..."></textarea>
                        </div>
                    </div>
                `;
                container.appendChild(div);
            }
        } else {
            // Remove excess
            for (let i = currentCount; i > total; i--) {
                container.removeChild(container.lastChild);
            }
        }
    }

    if (adultsInput) {
        adultsInput.addEventListener('input', () => { updateTravelerFields(); if (window.updatePriceSummary) window.updatePriceSummary(); });
    }
    if (childrenInput) {
        childrenInput.addEventListener('input', () => { updateTravelerFields(); if (window.updatePriceSummary) window.updatePriceSummary(); });
    }

    // --- Validation Logic ---
    function setupValidation() {
        const travelDateInput = document.getElementById('travel_date');
        if (travelDateInput) {
            const today = new Date().toISOString().split('T')[0];
            travelDateInput.min = today;
            travelDateInput.addEventListener('change', function () {
                const selectedDate = new Date(this.value);
                const now = new Date();
                now.setHours(0, 0, 0, 0);
                if (selectedDate < now) {
                    alert("Travel date cannot be in the past.");
                    this.value = "";
                }
            });
        }

        // Real-time ID Validation
        document.getElementById('travelerContainer').addEventListener('input', function (e) {
            if (e.target.classList.contains('traveler-id') || e.target.classList.contains('traveler-id-type')) {
                validateTravelerId(e.target.closest('.traveler-card'));
            }
        });
    }

    function validateTravelerId(card) {
        const typeSelect = card.querySelector('.traveler-id-type');
        const idInput = card.querySelector('.traveler-id');
        const type = typeSelect.value;
        const value = idInput.value;

        let isValid = true;
        let msg = "";

        if (type === 'Aadhaar') {
            const aadhaarRegex = /^\d{12}$/;
            if (!aadhaarRegex.test(value)) {
                isValid = false;
                msg = "Aadhaar must be 12 digits.";
            }
        } else if (type === 'Passport') {
            // Basic Passport Regex (India: 1 Letter + 7 Digits)
            const passportRegex = /^[A-Z][0-9]{7}$/;
            if (!passportRegex.test(value)) {
                isValid = false;
                msg = "Invalid Passport Format (e.g., A1234567).";
            }
        } else if (type === 'Voter ID') {
            // Basic Voter ID Regex (3 Letters + 7 Digits)
            const voterRegex = /^[A-Z]{3}[0-9]{7}$/;
            if (!voterRegex.test(value)) {
                isValid = false;
                msg = "Invalid Voter ID Format (e.g., ABC1234567).";
            }
        }

        if (!isValid && value.length > 0) {
            idInput.setCustomValidity(msg);
            // Optional: Show tooltip or feedback div if exists
            // idInput.reportValidity(); // Can be annoying on typing, better on blur
        } else {
            idInput.setCustomValidity("");
        }
        return isValid;
    }

    // Init Logic
    updateTravelerFields();
    setupValidation();
    loadDraft();

    // Attach Auto-save Listeners
    if (form) {
        form.addEventListener('input', () => {
            if (window.saveTimeout) clearTimeout(window.saveTimeout);
            window.saveTimeout = setTimeout(window.saveDraft, 1000);
        });
    }


    // --- Hotel Logic ---
    const cityInput = document.getElementById('p_city');
    const daysInput = document.getElementById('days');

    // --- Helper for Image Paths ---
    // Removed local fixImagePath, using window.fixImagePath from script.js

    /**
     * Render Hotel Details (Adapted from Booking.js)
     */
    async function renderHotelDetails(cityName) {
        const container = document.getElementById('hotelDetailContainer');
        if (!container) return;

        container.innerHTML = '<div class="text-center p-3"><i class="fas fa-spinner fa-spin"></i> Loading hotels...</div>';

        try {
            const { data: hotels, error } = await window.supabaseClient
                .from('hotel')
                .select('*')
                .ilike('hotel_city', `%${cityName}%`); // Use ilike for case-insensitive partial match

            if (error || !hotels || hotels.length === 0) {
                container.innerHTML = `<div class="alert alert-warning p-3"><i class="fas fa-exclamation-triangle me-2"></i> No hotels found in "${cityName}". Please try another city like Mumbai, Goa, or Delhi.</div>`;
                return;
            }

            let html = `
                <div class="section-card">
                    <h4 class="section-title"><i class="fas fa-hotel"></i> Select Hotel</h4>
                    <p class="small text-muted mb-3">Choose the accommodation for this package:</p>
            `;

            hotels.forEach((hotel, index) => {
                const extraPrice = hotel.price || (index === 0 ? 0 : 2000);
                const hotelImg = window.fixImagePath(hotel.hotel_img || 'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=150');

                html += `
                    <div class="selection-card p-3 mb-3 border rounded d-flex align-items-start justify-content-between cursor-pointer" 
                         onclick="selectHotelRadio(${hotel.h_id}); if(window.updatePriceSummary) window.updatePriceSummary();">
                        <div class="d-flex align-items-start flex-grow-1">
                            <img src="${hotelImg}" 
                                 class="rounded me-3" width="120" height="90" style="object-fit: cover;" 
                                 onerror="handleImageError(this, 'hotels')">
                            <div class="flex-grow-1">
                                <div class="d-flex justify-content-between align-items-center mb-1">
                                    <h6 class="fw-bold mb-0">${hotel.hotel_name}</h6>
                                    <span class="badge bg-info-subtle text-info small">${hotel.hotel_city}</span>
                                </div>
                                <p class="small text-muted mb-1"><i class="fas fa-bed me-1 text-primary"></i> ${hotel.room_type} | <i class="fas fa-utensils me-1 text-primary"></i> ${hotel.meal_plan}</p>
                                <p class="small text-muted mb-2"><i class="fas fa-door-open me-1 text-primary"></i> Available: ${hotel.total_room || 'N/A'}</p>
                            </div>
                        </div>
                        <div class="text-end ms-3">
                            <span class="badge bg-light text-dark border p-2 mb-2 d-block">Price: ₹${extraPrice.toLocaleString('en-IN')}</span>
                            <input type="radio" name="hotel_select" id="hotel_${hotel.h_id}" class="ms-2" value="${hotel.h_id}" data-name="${hotel.hotel_name}" data-price="${extraPrice}">
                        </div>
                    </div>
                `;
            });

            html += `
                <div class="p-3 border rounded bg-light mt-3">
                    <h6 class="fw-bold mb-3 text-primary"><i class="fas fa-sliders-h me-1"></i> Customize Your Stay</h6>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label small fw-bold">Number of Rooms</label>
                            <input type="number" id="user_room_count" class="form-control form-control-sm" value="1" min="1" onchange="if(window.updatePriceSummary) window.updatePriceSummary();">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-bold">Meal Preference</label>
                            <select id="user_meal_pref" class="form-select form-select-sm">
                                <option value="Breakfast Only">Breakfast Only</option>
                                <option value="Half Board (Breakfast & Dinner)">Half Board (BF & Dinner)</option>
                                <option value="Full Board (All Meals)">Full Board (All Meals)</option>
                                <option value="No Meals">No Meals</option>
                            </select>
                        </div>
                    </div>
                </div>
            `;

            html += `</div>`;
            container.innerHTML = html;

        } catch (err) {
            window.handleSupabaseError(err, 'Custom Package/Hotel Render');
            container.innerHTML = `<div class="alert alert-danger">Error loading hotels. Please check your connection.</div>`;
        }
    }

    // --- Transport Logic ---
    window.selectedTransportMode = 'FLIGHT';

    function renderTransportDetails(cityName, category = 'Domestic') {
        const container = document.getElementById('transportDetailContainer');
        if (!container) return;

        const isInternational = category && category.toString().toLowerCase().includes('international');

        let html = `
            <div class="section-card">
                <h4 class="section-title"><i class="fas fa-route"></i> Transport Details</h4>
                
                <div class="p-4 border rounded bg-white shadow-sm mb-4 text-center">
                    <h6 class="fw-bold mb-3 text-dark">Do you want to include transport services?</h6>
                    <div class="d-flex justify-content-center gap-4 mt-3">
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="include_transport" id="transport_yes" value="yes" checked onclick="window.toggleTransportDetails(true)">
                            <label class="form-check-label fw-bold" for="transport_yes">Yes, include transport</label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="include_transport" id="transport_no" value="no" onclick="window.toggleTransportDetails(false)">
                            <label class="form-check-label fw-bold" for="transport_no">No, I will arrange myself</label>
                        </div>
                    </div>
                </div>

                <div id="transportSelectionWrapper">
                    <p class="small text-muted mb-3">Please provide your preferred travel details for <strong>${cityName}</strong>:</p>
                    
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
                            <div class="col-md-7">
                                <label class="form-label small fw-bold" id="providerLabel">Airline Name</label>
                                <input type="text" id="t_provider" class="form-control form-control-sm" list="providerList" placeholder="Search or Type...">
                                <datalist id="providerList">
                                    <!-- Options will be dynamic -->
                                </datalist>
                            </div>
                            <div class="col-md-5">
                                <label class="form-label small fw-bold">Total Seats</label>
                                <input type="number" id="t_total_seats" class="form-control form-control-sm" value="1" min="1">
                            </div>
                            <div class="col-md-12">
                                <label class="form-label small fw-bold">Travel Class</label>
                                <select id="t_class" class="form-select form-select-sm">
                                    <option value="Economy">Economy / Standard</option>
                                    <option value="Business">Business / Deluxe</option>
                                    <option value="First">First Class / AC 1st</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        `;
        container.innerHTML = html;

        // Initialize Tabs & Visibility
        window.selectedTransportMode = 'FLIGHT';
        setTransportType('FLIGHT');
    }

    window.toggleTransportDetails = function (show) {
        const wrapper = document.getElementById('transportSelectionWrapper');
        if (!wrapper) return;

        if (show) {
            wrapper.classList.remove('d-none');
            window.selectedTransportMode = 'FLIGHT';
            setTransportType('FLIGHT');
        } else {
            wrapper.classList.add('d-none');
            window.selectedTransportMode = 'Self Arranged';
        }

        if (window.updatePriceSummary) window.updatePriceSummary();
    };

    // --- Trip Plan Logic (Split 2-Column Vertical Timeline) ---
    async function renderItineraryPlan(cityName, totalDays = 5) {
        const container = document.getElementById('tripPlanContainer');
        if (!container) return;

        if (!cityName) {
            container.innerHTML = '';
            if (window.updatePriceSummary) window.updatePriceSummary();
            return;
        }

        container.innerHTML = '<div class="text-center p-3"><i class="fas fa-spinner fa-spin"></i> Loading itinerary options...</div>';

        try {
            // Fetch Activities and Places
            let { data: activities } = await window.supabaseClient
                .from('activity')
                .select('*')
                .ilike('city', `%${cityName}%`);

            if (!activities || activities.length === 0) {
                const { data: acts2 } = await window.supabaseClient.from('activity').select('*').ilike('location', `%${cityName}%`);
                if (acts2) activities = acts2;
            }

            let { data: places } = await window.supabaseClient
                .from('toure_city_places')
                .select('*')
                .ilike('city', `%${cityName}%`);

            if (!places || places.length === 0) {
                const { data: pl2 } = await window.supabaseClient.from('toure_city_places').select('*').ilike('place_location', `%${cityName}%`);
                if (pl2) places = pl2;
            }

            let html = `
                <div class="section-card">
                    <h4 class="section-title"><i class="fas fa-calendar-alt"></i> Trip Plan</h4>
                    <p class="small text-muted mb-4">Customize your <strong>${totalDays}-Day</strong> trip in ${cityName}. Select one Place and one Activity per day:</p>
                    <div class="timeline-container">
            `;

            for (let i = 1; i <= totalDays; i++) {
                html += `
                    <div class="timeline-day">
                        <div class="timeline-marker">${i}</div>
                        <div class="timeline-header" onclick="this.nextElementSibling.classList.toggle('d-none')">
                            <span class="fw-bold text-dark">Day ${i}: Explore & Activity</span>
                            <i class="fas fa-chevron-down text-muted"></i>
                        </div>
                        <div class="timeline-content">
                            <div class="row g-3">
                                <!-- Left Column: Places -->
                                <div class="col-md-6 border-end">
                                    <h6 class="small fw-bold text-uppercase text-danger mb-3"><i class="fas fa-camera me-1"></i> Place to Visit</h6>
                                    ${(places || []).map(p => renderTimelineItem(i, 'place', p)).join('')}
                                    ${(!places || places.length === 0) ? '<p class="small text-muted fst-italic">No places found.</p>' : ''}
                                </div>
                                
                                <!-- Right Column: Activities -->
                                <div class="col-md-6">
                                    <h6 class="small fw-bold text-uppercase text-primary mb-3"><i class="fas fa-walking me-1"></i> Activity</h6>
                                    ${(activities || []).map(a => renderTimelineItem(i, 'activity', a)).join('')}
                                    ${(!activities || activities.length === 0) ? '<p class="small text-muted fst-italic">No activities found.</p>' : ''}
                                </div>
                            </div>

                            <!-- Custom Plan Textarea -->
                            <div class="mt-4 p-3 bg-white border rounded shadow-sm">
                                <label class="form-label small fw-bold text-dark"><i class="fas fa-edit me-1 text-primary"></i> Add your this day plan</label>
                                <textarea id="day_plan_${i}" class="form-control form-control-sm mt-1 day-custom-plan" rows="2" placeholder="Describe your own plans for Day ${i}..."></textarea>
                            </div>
                        </div>
                    </div>
                `;
            }

            html += `</div>
                </div>`;
            container.innerHTML = html;

            // Initial calculation
            if (window.updatePriceSummary) window.updatePriceSummary();

        } catch (err) {
            window.handleSupabaseError(err, 'Custom Package/Itinerary Render');
            container.innerHTML = `<div class="alert alert-danger">Error loading itinerary data. Please check your connection.</div>`;
        }
    }

    function renderTimelineItem(day, type, item) {
        // Unique ID for radio
        const id = `${type}_${day}_${item.activity_id || item.place_id || Math.random().toString(36).substr(2, 9)}`;
        const name = item.activity_name || item.place_name || '探索項目 (Explore Item)';

        // FIX IMAGE PATH using helper
        const rawImg = item.images_url || item.image_url || item.place_img;
        const img = window.getPublicImageUrl(rawImg);

        // Price Mapping: Activity -> price, Place -> entry_fee
        let price = 0;
        if (type === 'activity') price = parseFloat(item.price) || 0;
        if (type === 'place') price = parseFloat(item.entry_fee) || 0;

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
            <label class="timeline-item-card d-block mb-3" for="${id}">
                <div class="d-flex position-relative">
                    <div class="item-img-wrapper me-3">
                        <img src="${img}" alt="${name}" onerror="handleImageError(this, '${type === 'activity' ? 'activities' : 'places'}')">
                    </div>
                    <div class="flex-grow-1 overflow-hidden">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <h6 class="fw-bold mb-0 text-dark text-truncate" title="${name}">${name}</h6>
                            <input type="radio" class="timeline-item-chk itinerary-radio" id="${id}" 
                                name="${groupName}"
                                data-day="${day}" data-type="${type}" data-name="${name}" data-price="${price}" value="${id}"
                                onchange="updateTimelineSelection(this); if(window.updatePriceSummary) window.updatePriceSummary();">
                        </div>
                        ${detailsHtml}
                    </div>
                </div>
            </label>
        `;
    }


    if (cityInput) {
        const categoryInput = document.getElementById('category');

        cityInput.addEventListener('change', () => {
            const city = cityInput.value;
            const days = parseInt(daysInput.value) || 5;
            const category = categoryInput ? categoryInput.value : 'Domestic';
            if (city) {
                renderHotelDetails(city);
                renderTransportDetails(city, category);
                renderItineraryPlan(city, days);
            }
        });

        if (categoryInput) {
            categoryInput.addEventListener('change', () => {
                const city = cityInput.value;
                const category = categoryInput.value;
                if (city) {
                    renderTransportDetails(city, category);
                }
            });
        }

        // Also trigger if there is a value already (e.g. browser autofill)
        if (cityInput.value) {
            const days = parseInt(daysInput.value) || 5;
            const category = categoryInput ? categoryInput.value : 'Domestic';
            renderHotelDetails(cityInput.value);
            renderTransportDetails(cityInput.value, category);
            renderItineraryPlan(cityInput.value, days);
        }
    }

    // Update itinerary if days change but city remains same
    if (daysInput) {
        daysInput.addEventListener('change', () => {
            const city = cityInput.value;
            const days = parseInt(daysInput.value) || 5;
            if (city) renderItineraryPlan(city, days);
        });
        // Also update price logic if days/nights change
        const nightsInput = document.getElementById('nights');
        if (nightsInput) nightsInput.addEventListener('change', () => { if (window.updatePriceSummary) window.updatePriceSummary(); });
    }

    // Helper Functions
    window.selectHotelRadio = function (id) {
        const radio = document.getElementById(`hotel_${id}`);
        if (radio) {
            radio.checked = true;

            // Visual feedback
            const container = radio.closest('#hotelDetailContainer');
            if (container) {
                container.querySelectorAll('.selection-card').forEach(card => {
                    card.classList.remove('selected', 'border-primary', 'bg-info-subtle');
                    card.classList.add('border-light');
                });
                const card = radio.closest('.selection-card');
                if (card) {
                    card.classList.add('selected', 'border-primary', 'bg-info-subtle');
                    card.classList.remove('border-light');
                }
            }
        }
    };

    window.setTransportType = function (mode) {
        window.selectedTransportMode = mode;
        const tabs = document.querySelectorAll('.transport-tab');
        if (tabs.length) {
            tabs.forEach(btn => btn.classList.remove('active', 'btn-primary', 'shadow', 'bg-white', 'text-dark'));
            tabs.forEach(btn => btn.classList.add('bg-white', 'text-dark'));
        }

        const activeTab = document.getElementById(`tab-${mode.toLowerCase()}`);
        if (activeTab) {
            activeTab.classList.remove('bg-white', 'text-dark');
            activeTab.classList.add('active', 'btn-primary', 'shadow');
        }

        // Update Labels & List
        const provLabel = document.getElementById('providerLabel');
        const list = document.getElementById('providerList');
        const classSelect = document.getElementById('t_class');
        if (!provLabel || !list || !classSelect) return;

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
    };


    // --- Form Submission Logic (Refactored) ---
    window.handleBookingSubmit = async function () {
        if (!Auth.isLoggedIn()) {
            showNotification("Please login to submit your request.", "warning");
            setTimeout(() => {
                window.location.href = 'login.html';
            }, 1500);
            return;
        }

        const form = document.getElementById('customPackageForm');
        if (!form) return;

        // 1. Manual Validation & Guards
        if (!form.checkValidity()) {
            form.classList.add('was-validated');
            const invalidInput = form.querySelector(':invalid');
            if (invalidInput) {
                invalidInput.scrollIntoView({ behavior: 'smooth', block: 'center' });
                invalidInput.focus();
            }
            return;
        }

        const adultsVal = parseInt(document.getElementById('adults').value) || 0;
        if (adultsVal < 1) {
            alert("At least 1 adult is required.");
            document.getElementById('adults').focus();
            return;
        }

        // Hardened Guards
        const selectedItinerary = document.querySelectorAll('.itinerary-radio:checked');
        if (selectedItinerary.length === 0) {
            alert("Please select at least one activity or place for your itinerary.");
            return;
        }

        if (!window.priceSnapshot || window.priceSnapshot.total <= 0) {
            alert("Price calculation error. Please refresh and try again.");
            return;
        }

        // Validate IDs
        let allIdsValid = true;
        document.querySelectorAll('#travelerContainer .traveler-card').forEach(card => {
            if (!validateTravelerId(card)) allIdsValid = false;
        });
        if (!allIdsValid) {
            alert("Please correct the ID proof details.");
            return;
        }

        const submitBtn = document.getElementById('requestQuoteBtn');

        let createdPackageId = null;
        let createdBookingId = null;

        try {
            if (submitBtn) {
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Submitting...';
            }

            // 2. Auth & User Info
            let userId = null;
            if (window.supabaseClient) {
                const { data: { user } } = await window.supabaseClient.auth.getUser();
                userId = user ? user.id : null;
            }
            if (!userId) {
                try {
                    const storedUser = JSON.parse(localStorage.getItem('tripzaa_current_user') || '{}');
                    userId = storedUser.id;
                } catch (e) { }
            }
            if (!userId) {
                alert("Please log in to submit.");
                window.location.href = 'login.html';
                return;
            }

            // 3. Prepare Data Structures
            const bookingRef = 'CP-' + new Date().toISOString().slice(0, 10).replace(/-/g, '') + '-' + Math.random().toString(36).substr(2, 4).toUpperCase();

            const pName = document.getElementById('p_name').value;
            const pCity = document.getElementById('p_city').value;
            const category = document.getElementById('category').value;
            const days = parseInt(document.getElementById('days').value) || 1;
            const nights = parseInt(document.getElementById('nights').value) || 0;
            const pType = document.getElementById('p_type').value;

            // Day-wise Plan JSON
            let dayWisePlan = {};
            for (let i = 1; i <= days; i++) {
                const place = document.querySelector(`.itinerary-radio[data-day="${i}"][data-type="place"]:checked`);
                const act = document.querySelector(`.itinerary-radio[data-day="${i}"][data-type="activity"]:checked`);
                const note = document.getElementById(`day_plan_${i}`)?.value || "";

                dayWisePlan[`Day ${i}`] = {
                    place: place ? { name: place.dataset.name, price: place.dataset.price } : null,
                    activity: act ? { name: act.dataset.name, price: act.dataset.price } : null,
                    notes: note,
                    daily_estimated_cost: (parseFloat(place?.dataset.price || 0) + parseFloat(act?.dataset.price || 0))
                };
            }

            // 4. TRANSACTION-LIKE INSERTION
            if (!window.supabaseClient) throw new Error("Database not initialized.");

            // A. Insert Custom Package
            const { data: cpData, error: cpError } = await window.supabaseClient
                .from('custom_packages')
                .insert([{
                    u_id: userId,
                    package_name: pName,
                    destination_city: pCity,
                    category: category,
                    days: days,
                    nights: nights,
                    package_type: pType,
                    adults: adultsVal,
                    children: parseInt(document.getElementById('children').value) || 0,
                    budget: window.priceSnapshot.total,
                    start_date: document.getElementById('travel_date').value,
                    requirements: {
                        booking_ref: bookingRef,
                        price_snapshot: window.priceSnapshot,
                        hotel: {
                            id: document.querySelector('input[name="hotel_select"]:checked')?.value,
                            name: document.querySelector('input[name="hotel_select"]:checked')?.dataset.name,
                            rooms: document.getElementById('user_room_count')?.value,
                            meal: document.getElementById('user_meal_pref')?.value
                        },
                        transport: {
                            mode: window.selectedTransportMode,
                            provider: window.selectedTransportMode === 'Self Arranged' ? 'N/A' : (document.getElementById('t_provider')?.value || 'N/A'),
                            class: window.selectedTransportMode === 'Self Arranged' ? 'N/A' : (document.getElementById('t_class')?.value || 'N/A'),
                            seats: window.selectedTransportMode === 'Self Arranged' ? '0' : (document.getElementById('t_total_seats')?.value || '1')
                        }
                    }
                }])
                .select().single();

            if (cpError) throw cpError;
            createdPackageId = cpData.cp_id;

            // [NEW] Aggregate IDs (Same as booking.js)
            const allSelectedIds = new Set();
            for (let i = 1; i <= days; i++) {
                const place = document.querySelector(`.itinerary-radio[data-day="${i}"][data-type="place"]:checked`);
                const act = document.querySelector(`.itinerary-radio[data-day="${i}"][data-type="activity"]:checked`);
                if (place && place.dataset.id) allSelectedIds.add(place.dataset.id); // Add Place ID
                if (act && act.dataset.id) allSelectedIds.add(act.dataset.id);       // Add Activity ID
            }
            const activityIds = Array.from(allSelectedIds).join(',');

            // [NEW] Get Missing Fields
            const roomCount = document.getElementById('user_room_count')?.value || '1';
            const mealPlanVal = document.getElementById('user_meal_pref')?.value || 'Breakfast Only';
            // Assuming room type might be selectable or default
            const roomTypeVal = document.querySelector('input[name="hotel_select"]:checked')?.dataset.roomType || 'Standard';

            // B. Insert Booking
            const { data: bData, error: bError } = await window.supabaseClient
                .from('booking')
                .insert([{
                    u_id: userId,
                    cp_id: createdPackageId,
                    s_date: document.getElementById('travel_date').value,
                    e_date: new Date(new Date(document.getElementById('travel_date').value).getTime() + (days * 86400000)).toISOString().split('T')[0],
                    num_of_person: adultsVal + (parseInt(document.getElementById('children').value) || 0),
                    amount: window.priceSnapshot.baseCost + window.priceSnapshot.hotelCost + window.priceSnapshot.itineraryCost + window.priceSnapshot.transportCost,
                    tax: window.priceSnapshot.tax,
                    total_amount: window.priceSnapshot.total,
                    booking_status: 'Requested', // [MOVED] From 'pending' to 'Requested' to follow admin-request flow
                    payment_status: 'pending',
                    description: `Custom Package Request: ${bookingRef}`,
                    spe_req: document.getElementById('spe_req')?.value || "",
                    day_wise_plan: dayWisePlan,
                    h_id: document.querySelector('input[name="hotel_select"]:checked')?.value || null,
                    activity_id: activityIds, // UPDATED: aggregated IDs
                    // NEW COLUMNS MATCHING booking.js
                    number_of_adults: adultsVal,
                    number_of_children: parseInt(document.getElementById('children').value) || 0,
                    number_of_rooms: parseInt(roomCount),
                    room_type: roomTypeVal,
                    meal_plan: mealPlanVal,
                    transport_type: window.selectedTransportMode || 'Self Arranged',

                    created_at: new Date().toISOString() // [NEW] Explicit timestamp
                }])
                .select().single();

            if (bError) throw bError;
            createdBookingId = bData.b_id;

            // C. Insert Transport
            const { error: tError } = await window.supabaseClient.from('transport').insert([{
                b_id: createdBookingId,
                transport_type: window.selectedTransportMode,
                transport_name: window.selectedTransportMode === 'Self Arranged' ? 'Self Arranged' : (document.getElementById('t_provider')?.value || 'N/A'),
                travel_class: window.selectedTransportMode === 'Self Arranged' ? 'N/A' : (document.getElementById('t_class')?.value || 'N/A'),
                seat_numbers: window.selectedTransportMode === 'Self Arranged' ? '0' : (document.getElementById('t_total_seats')?.value || '1'),
                price: window.priceSnapshot.transportCost,
                transport_description: 'Custom selection for booking ' + bookingRef
            }]);
            if (tError) throw tError;

            // D. Insert Travelers (with File Uploads)
            const travelerCards = Array.from(document.querySelectorAll('#travelerContainer .traveler-card'));
            const travelers = await Promise.all(travelerCards.map(async (card, index) => {
                const name = card.querySelector('.traveler-name').value;
                const fileInput = card.querySelector('.traveler-id-img');
                let imageUrl = "";

                if (fileInput && fileInput.files[0]) {
                    const file = fileInput.files[0];
                    const fileExt = file.name.split('.').pop();
                    const fileName = `${bookingRef}_T${index + 1}_${Date.now()}.${fileExt}`;
                    const filePath = `traveler_ids/${fileName}`;

                    const { data: uploadData, error: uploadError } = await window.supabaseClient.storage
                        .from('travel_documents') // Assume this bucket exists
                        .upload(filePath, file);

                    if (uploadError) {
                        console.warn("Storage upload error:", uploadError);
                        // Non-blocking for now, or could throw
                    } else {
                        const { data: { publicUrl } } = window.supabaseClient.storage
                            .from('travel_documents')
                            .getPublicUrl(filePath);
                        imageUrl = publicUrl;
                    }
                }

                return {
                    b_id: createdBookingId,
                    full_name: name,
                    age: parseInt(card.querySelector('.traveler-age').value),
                    gender: card.querySelector('.traveler-gender').value,
                    id_proof_num: card.querySelector('.traveler-id').value,
                    id_proof_type: card.querySelector('.traveler-id-type').value,
                    id_proof_img: imageUrl,
                    dob: card.querySelector('.traveler-dob').value,
                    contact_phone: card.querySelector('.traveler-phone').value,
                    contact_email: card.querySelector('.traveler-email').value,
                    special_assistance: card.querySelector('.traveler-special')?.value || ''
                };
            }));

            const { error: travelersError } = await window.supabaseClient.from('travelers').insert(travelers);
            if (travelersError) throw travelersError;

            // Success!
            localStorage.removeItem(DRAFT_STORAGE_KEY);
            alert(`Request Submitted Successfully!\nReference: ${bookingRef}`);
            window.location.href = '../pages/myBooking.html';

        } catch (err) {
            window.handleSupabaseError(err, 'Custom Package Submission');

            // ROLLBACK
            if (createdPackageId) await window.supabaseClient.from('custom_packages').delete().eq('cp_id', createdPackageId);
            if (createdBookingId) await window.supabaseClient.from('booking').delete().eq('b_id', createdBookingId);

            // The handleSupabaseError might already alert, but for submission failure we might want extra detail
            alert("Submission failed: " + (err.message || "Unknown error"));
        } finally {
            if (submitBtn) {
                submitBtn.disabled = false;
                submitBtn.innerHTML = 'Request Quote <i class="fas fa-arrow-right ms-2"></i>';
            }
        }
    };


    // Helper to update visual selection state
    window.updateTimelineSelection = function (radio) {
        // Deselect all cards in this group
        const groupName = radio.name;
        document.querySelectorAll(`input[name="${groupName}"]`).forEach(input => {
            const card = input.closest('.timeline-item-card');
            if (card) {
                card.classList.remove('selected', 'border-primary', 'bg-info-subtle');
                card.classList.add('border-light', 'bg-white');
            }
        });

        // Select the current card
        const card = radio.closest('.timeline-item-card');
        if (card) {
            card.classList.remove('border-light', 'bg-white');
            card.classList.add('selected', 'border-primary', 'bg-info-subtle');
        }
    };
});
