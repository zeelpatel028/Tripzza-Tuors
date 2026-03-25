/**
 * booking-details-modal.js - Shared controller for the Booking Deep-Dive Modal
 * This file allows showing detailed booking information (Flight, Train, Bus, Hotel, Itinerary)
 * in a consistent way across different admin pages (Bookings, Requests, etc.)
 */

// [NEW] Intelligent In-Memory Caching & Error Tracking
window.bookingDeepDiveCache = window.bookingDeepDiveCache || new Map();
window.lastDeepDiveErrors = window.lastDeepDiveErrors || [];

/**
 * [NEW] Log deep-dive errors locally (non-persistent)
 */
async function logAdminError(bookingId, category, error) {
    const errorObj = {
        booking_id: bookingId?.toString(),
        error_category: category,
        error_message: error.message || error,
        stack_trace: error.stack || null,
        timestamp: new Date().toISOString()
    };

    console.error(`[Deep-Dive Error][${category}]:`, errorObj);

    // Store in memory for session debugging
    window.lastDeepDiveErrors.unshift(errorObj);
    if (window.lastDeepDiveErrors.length > 50) window.lastDeepDiveErrors.pop();
}

window.viewBookingDeepDive = async function (id, manualBooking = null) {
    let booking = manualBooking;

    // [NEW] Cache Check
    if (!manualBooking && window.bookingDeepDiveCache.has(id)) {
        booking = window.bookingDeepDiveCache.get(id);
    }

    // 1. Fetch basic booking if not provided (for pages where we only have the ID)
    if (!booking) {
        try {
            // First attempt: Fetch from master booking table
            let { data, error } = await window.supabaseClient
                .from('booking')
                .select(`
                    *,
                    user:u_id (*, fullName:full_name),
                    package:p_id (*),
                    custom_package:cp_id (*),
                    hotel:h_id (*)
                `)
                .eq('b_id', id)
                .maybeSingle();

            // Second attempt: If not found in booking, it might be a raw Custom Package Request (cp_id)
            if (!data) {
                const { data: cpData, error: cpError } = await window.supabaseClient
                    .from('custom_packages')
                    .select(`
                        *,
                        user:u_id (*, fullName:full_name),
                        hotel:h_id (*)
                    `)
                    .eq('cp_id', id)
                    .maybeSingle();

                if (cpData) {
                    data = { ...cpData, cp_id: cpData.cp_id, type: 'Custom', category: 'Customized' };
                }
            }

            if (error) throw error;
            if (!data) throw new Error("Booking or Request not found");
            booking = data;

            // [NEW] Add to cache
            window.bookingDeepDiveCache.set(id, booking);
        } catch (err) {
            logAdminError(id, 'NETWORK', err);
            alert("Failed to load booking: " + err.message);
            return;
        }
    }

    const modalContainerId = 'detailsModal';
    let modalContainer = document.getElementById(modalContainerId);

    // Create modal container if it doesn't exist
    if (!modalContainer) {
        modalContainer = document.createElement('div');
        modalContainer.id = modalContainerId;
        modalContainer.className = 'modal fade';
        modalContainer.setAttribute('tabindex', '-1');
        document.body.appendChild(modalContainer);
    }

    // 2. Loading State
    modalContainer.innerHTML = `
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg p-5 text-center">
                <div class="spinner-border text-warning mb-3 mx-auto" role="status"></div>
                <h5 class="fw-bold">Securing Deep-Dive Data...</h5>
                <p class="text-muted small">Fetching latest status from all departments</p>
            </div>
        </div>
    `;
    const modal = bootstrap.Modal.getOrCreateInstance(modalContainer);
    modal.show();

    try {
        // [NEW] Enhanced Normalization & Computed Fields
        booking.package_type = (booking.cp_id || booking.request_id || booking.category === 'Customized') ? 'Custom' : 'Standard';

        if (booking.package_type === 'Custom' || (booking.type && booking.type === 'Custom')) {
            // ID normalization
            if (!booking.b_id) booking.b_id = booking.cp_id || booking.request_id || booking.id;

            // Status
            if (!booking.booking_status) booking.booking_status = booking.status || 'Pending';
            if (booking.booking_status === 'Booked') booking.booking_status = 'Confirmed';

            // Dates
            if (!booking.s_date) booking.s_date = booking.start_date;
            if (!booking.e_date) {
                // Estimate e_date if missing based on duration or default
                if (booking.duration && booking.s_date) {
                    const days = parseInt(booking.duration) || 1;
                    const startDateObj = new Date(booking.s_date);
                    if (!isNaN(startDateObj.getTime())) { // Safety check for valid s_date
                        startDateObj.setDate(startDateObj.getDate() + days);
                        booking.e_date = startDateObj.toISOString();
                    } else {
                        booking.e_date = new Date().toISOString(); // Fallback for invalid s_date
                    }
                } else {
                    // Fallback if duration or s_date is missing/invalid
                    const startDateObj = new Date(booking.s_date);
                    if (booking.s_date && !isNaN(startDateObj.getTime())) {
                        booking.e_date = booking.s_date; // Use s_date if it's valid
                    } else {
                        booking.e_date = new Date().toISOString(); // Fallback for invalid/missing s_date
                    }
                }
            }

            // Financials
            if (!booking.total_amount) booking.total_amount = booking.budget || 0;
            if (!booking.payment_status) booking.payment_status = 'Pending'; // Custom usually paid later

            // Pax
            if (!booking.num_of_person) {
                const a = parseInt(booking.adults) || 0;
                const c = parseInt(booking.children) || 0;
                booking.num_of_person = a + c || 1;
            }

            // Package Info (Mocking a package object for display)
            if (!booking.package) {
                booking.package = {
                    p_name: booking.custom_package?.package_name || booking.package_name || booking.destination_city || 'Custom Trip',
                    p_city: booking.destination_city || booking.destination,
                    days: booking.duration,
                    nights: booking.duration ? parseInt(booking.duration) - 1 : null,
                    category: 'Customized'
                };
            }
        }

        // [NEW] Common Computed Fields for all types
        if (booking.s_date && booking.e_date) {
            const start = new Date(booking.s_date);
            const end = new Date(booking.e_date);
            if (!isNaN(start.getTime()) && !isNaN(end.getTime())) {
                booking.journey_duration = Math.ceil((end - start) / (1000 * 60 * 60 * 24));
            }
        }
        booking.total_travelers = booking.num_of_person || 1;

        // [NEW] Resolve correct Booking ID for Transport/Finance Tables
        let transportBid = id;
        let transportCid = null;

        // Extract potential IDs from the booking object
        const b_id = booking.b_id || booking.id;
        const cp_id = booking.cp_id || booking.request_id || booking.id;

        if (booking.cp_id || booking.request_id || (booking.type && booking.type === 'Custom')) {
            // It's a Custom Trip: We need to find if it has a linked master booking
            const cid = booking.cp_id || booking.request_id || id;
            transportCid = cid;

            const { data: linkedBooking } = await window.supabaseClient
                .from('booking')
                .select('b_id')
                .eq('cp_id', cid)
                .maybeSingle();

            if (linkedBooking) {
                transportBid = linkedBooking.b_id;
            } else {
                transportBid = cid; // Fallback to current ID if no master booking yet
            }
        } else {
            // Standard Booking: Use its b_id
            transportBid = b_id;
        }

        // 3. Comprehensive Multi-Table Fetch
        // We use .or() to search both master b_id and original cp_id for transport
        const transportFilter = transportCid
            ? `b_id.eq.${transportBid},cp_id.eq.${transportCid}`
            : `b_id.eq.${transportBid}`;

        const queries = [
            window.supabaseClient.from('travelers').select('*').eq('b_id', transportBid),
            window.supabaseClient.from('payments_transactions').select('*').eq('b_id', transportBid).order('created_at', { ascending: false }),
            window.supabaseClient.from('transport').select('*').or(transportFilter).maybeSingle(),
            booking.h_id ? window.supabaseClient.from('hotel').select('*').eq('h_id', booking.h_id).maybeSingle() : Promise.resolve({ data: null })
        ];

        // Add dynamic queries based on booking type
        let packageQueryIdx = -1;
        if (booking.p_id) {
            packageQueryIdx = queries.length;
            queries.push(window.supabaseClient.from('package_details').select('*').eq('p_id', booking.p_id).maybeSingle());
        } else if (booking.cp_id || booking.request_id) {
            packageQueryIdx = queries.length;
            const cid = booking.cp_id || booking.request_id;
            queries.push(window.supabaseClient.from('custom_packages').select('*').eq('cp_id', cid).maybeSingle());
        }

        const activityIds = [];
        const placeIds = [];
        if (booking.activity_id) {
            const rawIds = booking.activity_id.toString().split(',').map(id => id.trim());
            rawIds.forEach(id => {
                if (id.startsWith('P')) {
                    const pid = parseInt(id.substring(1));
                    if (!isNaN(pid)) placeIds.push(pid);
                } else {
                    const aid = parseInt(id);
                    if (!isNaN(aid)) activityIds.push(aid);
                }
            });
        }

        const uniqueActivityIds = [...new Set(activityIds)];
        const uniquePlaceIds = [...new Set(placeIds)];

        let activityQueryIdx = -1;
        let cityPlacesQueryIdx = -1;

        if (uniqueActivityIds.length > 0) {
            activityQueryIdx = queries.length;
            queries.push(window.supabaseClient.from('activity').select('*').in('ac_id', uniqueActivityIds));
        }

        if (uniquePlaceIds.length > 0) {
            cityPlacesQueryIdx = queries.length;
            queries.push(window.supabaseClient.from('toure_city_places').select('*').in('pl_id', uniquePlaceIds));
        }

        const results = await Promise.all(queries);

        const travelers = results[0].data;
        const payments = results[1].data;
        const transportRaw = results[2].data;
        const hotelDetail = results[3].data;
        const packageDetail = packageQueryIdx !== -1 ? results[packageQueryIdx].data : null;
        // [NEW] Assign specific Activity and Landmark results
        const activitySelections = activityQueryIdx !== -1 ? (results[activityQueryIdx].data || []) : [];
        let landmarkSelections = cityPlacesQueryIdx !== -1 ? (results[cityPlacesQueryIdx].data || []) : [];

        // [NEW] Computed Financials from Ledger
        booking.total_paid = (payments || []).reduce((sum, p) => p.status === 'Success' ? sum + Number(p.amount || 0) : sum, 0);
        booking.pending_balance = Math.max(0, (booking.total_amount || 0) - booking.total_paid);

        // Map Transport Data for Legacy Template Compatibility
        let flightData = null;
        let trainData = null;
        let busData = null;
        let selfArranged = false;

        if (transportRaw) {
            const desc = transportRaw.transport_description || '';
            const pickupMatch = desc.match(/PICKUP.*?: (.*?) \((.*?)\) \| Driver: (.*?)($|\n)/);
            const arrivalMatch = desc.match(/ARRIVAL.*?: (.*?) \((.*?)\) \| Driver: (.*?)($|\n)/);

            const logisticsMap = {
                pickup_vehicle: pickupMatch ? pickupMatch[1] : null,
                pickup_driver: pickupMatch ? pickupMatch[3] : null,
                arrival_vehicle: arrivalMatch ? arrivalMatch[1] : null,
                arrival_driver: arrivalMatch ? arrivalMatch[3] : null,
            };

            const mapped = {
                ...transportRaw,
                ...logisticsMap,
                airline_name: transportRaw.transport_name || transportRaw.airline_name || 'Assigned Logistics',
                flight_number: transportRaw.transport_number || transportRaw.flight_number || 'TBD',
                seats_number_all_traveler: transportRaw.seat_numbers || transportRaw.seats_number_all_traveler || 'ANY',
                train_name: transportRaw.transport_name || transportRaw.train_name || 'Assigned Train',
                train_number: transportRaw.transport_number || transportRaw.train_number || 'TBD',
                train_class: transportRaw.travel_class || transportRaw.train_class || 'Standard',
                train_seats: transportRaw.seat_numbers || transportRaw.train_seats || 'ANY',
                train_fare: transportRaw.price || transportRaw.train_fare || 0,
                train_type: transportRaw.transport_description || transportRaw.train_type || 'Express',
                bus_name: transportRaw.transport_name || transportRaw.bus_name || transportRaw.bus_operator || 'Assigned Bus',
                bus_number: transportRaw.transport_number || transportRaw.bus_number || 'TBD',
                bus_class: transportRaw.transport_description || transportRaw.bus_class || 'Economy',
                bus_type: transportRaw.travel_class || transportRaw.bus_type || 'Standard',
                bus_seats: transportRaw.seat_numbers || transportRaw.bus_seats || 'ANY',
                bus_fare: transportRaw.price || transportRaw.bus_fare || 0
            };

            if (transportRaw.transport_type === 'Flight') flightData = mapped;
            else if (transportRaw.transport_type === 'Train') trainData = mapped;
            else if (transportRaw.transport_type === 'Bus') busData = mapped;
            else if (transportRaw.transport_type === 'Self Arranged') selfArranged = true;
        }

        // [NEW] Merge JSON metadata for Logistics Fallback (If transport table entry is missing or partial)
        let metaLogistics = {};
        try {
            const requirements = booking.requirements || booking.description;
            metaLogistics = typeof requirements === 'string' ? JSON.parse(requirements) : (requirements || {});
        } catch (e) { }

        // [NEW] Fallback: If no transport assignment in DB, check User Preferences in Meta
        if (!flightData && !trainData && !busData && !selfArranged) {
            const pref = metaLogistics.transport || {};
            const mode = pref.mode || metaLogistics.transport_mode || metaLogistics.mode_of_transport;

            if (mode && mode !== 'Self Arranged') {
                const fallbackMapped = {
                    transport_type: mode,
                    airline_name: pref.provider || pref.airline || 'Requested ' + mode,
                    flight_number: pref.number || 'Pending Assignment',
                    seats_number_all_traveler: pref.seats || 'ANY',
                    train_name: pref.provider || pref.name || 'Requested Train',
                    train_number: pref.number || 'Pending',
                    train_class: pref.class || 'Standard',
                    train_seats: pref.seats || 'ANY',
                    bus_name: pref.provider || pref.operator || 'Requested Bus',
                    bus_number: pref.number || 'Pending',
                    bus_class: pref.class || 'Standard',
                    bus_type: pref.class || 'Semi-Sleeper',
                    bus_seats: pref.seats || 'ANY',
                    is_requested_only: true
                };

                const m = mode.toLowerCase();
                if (m.includes('flight')) flightData = fallbackMapped;
                else if (m.includes('train')) trainData = fallbackMapped;
                else if (m.includes('bus')) busData = fallbackMapped;
            } else if (mode === 'Self Arranged') {
                selfArranged = true;
            }
        }

        const fillLogistics = (target) => {
            if (!target) return target;
            const fields = ['pickup_vehicle', 'pickup_driver', 'pickup_address', 'arrival_vehicle', 'arrival_driver', 'arrival_address'];
            fields.forEach(field => {
                if (!target[field]) {
                    if (metaLogistics[field]) target[field] = metaLogistics[field];
                    else if (field.endsWith('_vehicle') && metaLogistics[field + '_name']) target[field] = metaLogistics[field + '_name'];
                    else if (field.endsWith('_driver') && metaLogistics[field + '_name']) target[field] = metaLogistics[field + '_name'];
                }
            });
        };

        if (busData) fillLogistics(busData);
        if (trainData) fillLogistics(trainData);
        if (flightData) fillLogistics(flightData);

        // Determine city for contextual data
        const city = packageDetail?.p_city || packageDetail?.destination_city || booking.package?.p_city || booking.destination_city || booking.destination;

        // Fallback: If no specific landmarks selected, show city highlights
        if (landmarkSelections.length === 0 && !booking.cp_id && city) {
            const { data: fallbackPlaces } = await window.supabaseClient.from('toure_city_places').select('*').eq('city', city).limit(4);
            landmarkSelections = fallbackPlaces || [];
        }

        // Parse day-wise plan with robust fallbacks
        let dayWisePlan = {};
        try {
            if (typeof booking.day_wise_plan === 'string' && booking.day_wise_plan.trim().startsWith('{')) {
                dayWisePlan = JSON.parse(booking.day_wise_plan);
            } else if (booking.day_wise_plan && typeof booking.day_wise_plan === 'object') {
                dayWisePlan = booking.day_wise_plan;
            }
        } catch (e) { console.error("Plan parse error:", e); }

        // Fallback: Check if itinerary is hidden in spe_req JSON (common for custom requests)
        const hasEffectivePlan = dayWisePlan && Object.keys(dayWisePlan).length > 0;
        let fallbackItineraryText = null;

        if (!hasEffectivePlan && booking.spe_req) {
            try {
                const sr = JSON.parse(booking.spe_req);
                if (sr.itinerary) fallbackItineraryText = sr.itinerary;
            } catch (e) { }
        }

        // NEW: If still no plan, build a fallback from city activities/places
        if (!hasEffectivePlan && !fallbackItineraryText && city) {
            try {
                const { data: cityActs } = await window.supabaseClient.from('activity').select('*').ilike('city', city).limit(3);
                const combined = [
                    ...(landmarkSelections.slice(0, 3).map(p => ({ type: 'Place', name: p.place_name, note: p.place_description }))),
                    ...(cityActs || []).map(a => ({ type: 'Activity', name: a.activity_name, note: a.description }))
                ];

                if (combined.length > 0) {
                    dayWisePlan = {};
                    const daysCount = packageDetail?.days || booking.package?.days || 3;
                    for (let i = 1; i <= daysCount; i++) {
                        const item = combined[(i - 1) % combined.length];
                        dayWisePlan[`Day ${i}`] = {
                            place: item.type === 'Place' ? item.name : 'Sightseeing',
                            activity: item.type === 'Activity' ? item.name : 'City Exploration',
                            custom_notes: `Recommended visit to ${item.name}. ${item.note || ''}`,
                            is_auto_generated: true // [NEW] Mark as auto-generated
                        };
                    }
                }
            } catch (e) {
                logAdminError(id, 'RENDER', e);
                console.error("Fallback creation error:", e);
            }
        }

        // Determine user role for UI restrictions
        const currentUser = JSON.parse(localStorage.getItem('tripzaa_current_user'));
        const isAdmin = currentUser && (currentUser.role === 'admin' || currentUser.role === 'Admin' || currentUser.type === 'admin');

        // 4. Render Final Content
        modalContainer.innerHTML = `
            <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
                <div class="modal-content border-0">
                    <div class="modal-header text-white p-4" style="background: linear-gradient(135deg, #ff6b00 0%, #ff8800 100%); border-bottom: none;">
                        <div>
                            <div class="d-flex align-items-center gap-3 mb-1">
                                <h4 class="fw-bold mb-0">Booking Details <span class="text-warning">#${booking.b_id}</span></h4>
                                <span class="badge ${booking.booking_status === 'Confirmed' ? 'bg-success' : 'bg-warning text-dark'}">${booking.booking_status}</span>
                            </div>
                            <p class="mb-0 opacity-75 small"><i class="far fa-calendar-alt me-1"></i> Transaction Date: ${new Date(booking.created_at).toLocaleString()}</p>
                        </div>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body p-0">
                        <!-- Top Banner: Overview -->
                        <div class="bg-light p-4 border-bottom">
                            <!-- [NEW] Visual Timeline -->
                            <div class="row g-0 mb-4 justify-content-center">
                                <div class="col-md-8">
                                    <div class="d-flex justify-content-between position-relative px-2">
                                        <div style="position: absolute; top: 15px; left: 10%; right: 10%; height: 2px; background: #dee2e6; z-index: 1;"></div>
                                        
                                        <!-- Step 1 -->
                                        <div class="text-center position-relative" style="z-index: 2; width: 25%;">
                                            <div class="rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2 bg-dark text-white shadow-sm" style="width: 32px; height: 32px;">
                                                <i class="fas fa-paper-plane small"></i>
                                            </div>
                                            <div class="fw-bold x-small text-dark">Requested</div>
                                            <div class="text-muted" style="font-size: 0.6rem;">${new Date(booking.created_at).toLocaleDateString()}</div>
                                        </div>

                                        <!-- Step 2 -->
                                        <div class="text-center position-relative" style="z-index: 2; width: 25%;">
                                            <div class="rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2 ${booking.booking_status === 'Confirmed' || booking.booking_status === 'Approved' || booking.booking_status === 'Booked' ? 'bg-success text-white' : 'bg-white text-muted border'} shadow-sm" style="width: 32px; height: 32px;">
                                                <i class="fas fa-check-double small"></i>
                                            </div>
                                            <div class="fw-bold x-small ${booking.booking_status === 'Confirmed' || booking.booking_status === 'Approved' || booking.booking_status === 'Booked' ? 'text-success' : 'text-muted'}">Approved</div>
                                        </div>

                                        <!-- Step 3 -->
                                        <div class="text-center position-relative" style="z-index: 2; width: 25%;">
                                            <div class="rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2 ${booking.total_paid > 0 ? 'bg-primary text-white' : 'bg-white text-muted border'} shadow-sm" style="width: 32px; height: 32px;">
                                                <i class="fas fa-wallet small"></i>
                                            </div>
                                            <div class="fw-bold x-small ${booking.total_paid > 0 ? 'text-primary' : 'text-muted'}">Paid</div>
                                            ${booking.total_paid > 0 ? `<div class="text-success fw-bold" style="font-size: 0.6rem;">₹${booking.total_paid.toLocaleString()}</div>` : ''}
                                        </div>

                                        <!-- Step 4 -->
                                        <div class="text-center position-relative" style="z-index: 2; width: 25%;">
                                            <div class="rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2 ${new Date() > new Date(booking.e_date) && booking.booking_status !== 'Cancelled' ? 'bg-warning text-dark' : 'bg-white text-muted border'} shadow-sm" style="width: 32px; height: 32px;">
                                                <i class="fas fa-flag-checkered small"></i>
                                            </div>
                                            <div class="fw-bold x-small ${new Date() > new Date(booking.e_date) && booking.booking_status !== 'Cancelled' ? 'text-warning' : 'text-muted'}">Completed</div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="row g-4 text-center">
                                <div class="col-6 col-md-3">
                                    <small class="text-muted d-block text-uppercase fw-bold mb-1" style="font-size: 0.65rem;">Customer</small>
                                    <div class="fw-bold">${booking.user?.fullName || 'Guest'}</div>
                                    <small class="text-muted">${booking.user?.email || '-'}</small>
                                </div>
                                <div class="col-6 col-md-3">
                                    <small class="text-muted d-block text-uppercase fw-bold mb-1" style="font-size: 0.65rem;">Trip Dates</small>
                                    <div class="fw-bold text-primary">${new Date(booking.s_date).toLocaleDateString()} - ${new Date(booking.e_date).toLocaleDateString()}</div>
                                    <small class="text-muted">${booking.journey_duration || 0} Days Plan</small>
                                </div>
                                <div class="col-6 col-md-3">
                                    <small class="text-muted d-block text-uppercase fw-bold mb-1" style="font-size: 0.65rem;">Total Pax</small>
                                    <div class="fw-bold">${booking.total_travelers} Persons</div>
                                    <small class="text-muted">${travelers ? travelers.length : 0} Profiled</small>
                                </div>
                                <div class="col-6 col-md-3">
                                    <small class="text-muted d-block text-uppercase fw-bold mb-1" style="font-size: 0.65rem;">Financial Status</small>
                                    <div class="fw-bold text-success">₹${booking.total_paid?.toLocaleString()} Paid</div>
                                    <small class="text-danger fw-medium">${booking.pending_balance > 0 ? `₹${booking.pending_balance.toLocaleString()} Due` : 'Fully Settled'}</small>
                                </div>
                            </div>
                        </div>

                        <div class="p-4">
                            <div class="row g-4">
                                <!-- Main Info (Left) -->
                                <div class="col-lg-8">
                                    <!-- Package & Itinerary -->
                                    <div class="card border-0 shadow-sm mb-4 overflow-hidden">
                                        <div class="card-header bg-white py-3">
                                            <h6 class="mb-0 fw-bold"><i class="fas fa-map-marked-alt text-warning me-2"></i>Package & Itinerary</h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="row align-items-center mb-4">
                                                <div class="col-md-4">
                                                    <img src="${packageDetail?.image_url || booking.package?.image_url || 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=2021&auto=format&fit=crop'}" class="img-fluid rounded-3 shadow-sm" style="height: 120px; width: 100%; object-fit: cover;">
                                                </div>
                                                <div class="col-md-8">
                                                    <h5 class="fw-bold text-primary mb-1">${packageDetail?.p_name || packageDetail?.package_name || booking.package?.p_name || 'Custom Trip Request'}</h5>
                                                    <p class="text-muted small mb-2">${packageDetail?.description || 'Personalized itinerary designed for ' + (booking.user?.fullName || 'the traveler') + '.'}</p>
                                                    <div class="d-flex gap-2">
                                                        <span class="badge bg-light text-dark border">${packageDetail?.category || 'Customized'}</span>
                                                        <span class="badge bg-light text-dark border">${packageDetail?.days || booking.package?.days || '-'} Days / ${packageDetail?.nights || booking.package?.nights || '-'} Nights</span>
                                                        ${packageDetail?.hotel_stars ? `<span class="badge bg-warning text-dark">${packageDetail.hotel_stars} ★ Hotel</span>` : ''}
                                                    </div>
                                                </div>
                                            </div>

                                             ${(dayWisePlan && Object.keys(dayWisePlan).length > 0) ? `
                                                <div class="detail-section-title mt-4 mb-2">Detailed Itinerary</div>
                                                <div class="accordion accordion-flush tour-itinerary" id="itineraryAccordion">
                                                    ${Object.entries(dayWisePlan).map(([day, plan], idx) => {
            // Robust Format Detection & Normalization
            let placeNameArray = [];
            let activityNameArray = [];
            let notes = '';
            let estimatedCost = 0;

            if (typeof plan === 'string') {
                placeNameArray = [plan.split(':')[0]];
                notes = plan;
            } else if (plan) {
                // 1. Resolve Places / Visits
                if (Array.isArray(plan.visits) && plan.visits.length > 0) {
                    placeNameArray = plan.visits;
                } else if (plan.place) {
                    placeNameArray = [typeof plan.place === 'object' ? plan.place.name : plan.place];
                }

                // 2. Resolve Activities
                if (Array.isArray(plan.activities) && plan.activities.length > 0) {
                    activityNameArray = plan.activities;
                } else if (plan.activity) {
                    activityNameArray = [typeof plan.activity === 'object' ? plan.activity.name : plan.activity];
                }

                // 3. Resolve Notes
                notes = plan.notes || plan.note || plan.custom_notes || '';

                // 4. Resolve Cost
                estimatedCost = plan.daily_estimated_cost || plan.cost || 0;
            }

            // Final string cleanup
            const finalPlace = placeNameArray.length > 0 ? placeNameArray.join(", ") : 'Free Day';
            const finalActivity = activityNameArray.length > 0 ? activityNameArray.join(", ") : '';
            const headerTitle = (finalPlace === 'Free Day' && finalActivity) ? finalActivity : finalPlace;

            return `
                                                            <div class="accordion-item border rounded-3 mb-2 overflow-hidden text-start">
                                                                 <h2 class="accordion-header">
                                                                    <button class="accordion-button ${idx === 0 ? '' : 'collapsed'} py-2 fw-bold" type="button" data-bs-toggle="collapse" data-bs-target="#day${idx}">
                                                                        <span class="badge bg-dark me-3">${day}</span> ${headerTitle}
                                                                        ${estimatedCost > 0 ? `<span class="badge bg-success-subtle text-success ms-2 border border-success-subtle" style="font-size: 0.65rem;">₹${estimatedCost.toLocaleString()}</span>` : ''}
                                                                        ${plan.is_auto_generated ? `<span class="badge bg-info-subtle text-info ms-2 border border-info border-opacity-25" style="font-size: 0.6rem;">Auto-Generated</span>` : ''}
                                                                    </button>
                                                                </h2>
                                                                <div id="day${idx}" class="accordion-collapse collapse ${idx === 0 ? 'show' : ''}" data-bs-parent="#itineraryAccordion">
                                                                    <div class="accordion-body py-3 small bg-light bg-opacity-50">
                                                                        <div class="mb-2"><strong><i class="fas fa-map-marker-alt text-primary me-2"></i>Place:</strong> ${finalPlace}</div>
                                                                        ${finalActivity ? `<div class="mb-2"><strong><i class="fas fa-skating text-danger me-2"></i>Activity:</strong> ${finalActivity}</div>` : ''}
                                                                        ${notes ? `<div class="mt-2 p-2 bg-white rounded border-start border-primary border-3 italic text-muted">"${notes}"</div>` : ''}
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            `;
        }).join('')}
                                                </div>
                                            ` : (fallbackItineraryText ? `
                                                <div class="detail-section-title mt-4 mb-2">Detailed Itinerary</div>
                                                <div class="p-3 border rounded-3 bg-light bg-opacity-50 small text-start shadow-sm" style="white-space: pre-line;">
                                                    <i class="fas fa-info-circle text-primary me-2"></i><strong>Plan Details:</strong>\n${fallbackItineraryText}
                                                </div>
                                            ` : '<div class="alert alert-light border-0 py-2 small fw-medium">No day-wise itinerary provided.</div>')}
                                        </div>
                                    </div>

                                    <!-- Travelers manifest -->
                                    <div class="card border-0 shadow-sm mb-4">
                                        <div class="card-header bg-white py-3">
                                            <h6 class="mb-0 fw-bold"><i class="fas fa-users text-primary me-2"></i>Passenger Manifest</h6>
                                        </div>
                                        <div class="card-body p-0">
                                            <div class="table-responsive">
                                                <table class="table table-hover mb-0 align-middle">
                                                    <thead class="bg-light">
                                                        <tr>
                                                            <th class="ps-4 py-3 small fw-bold">Name</th>
                                                            <th class="py-3 small fw-bold">Age/Gender</th>
                                                            <th class="pe-4 py-3 small fw-bold">ID Details</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        ${travelers && travelers.length > 0 ? travelers.map(t => `
                                                                    <tr>
                                                                        <td class="ps-4 fw-bold text-dark">${t.full_name}</td>
                                                                        <td>${t.age} yrs / ${t.gender}</td>
                                                                        <td class="pe-4">
                                                                            <div class="small fw-bold">${t.id_proof_type}</div>
                                                                            <div class="text-muted small">${t.id_proof_num || 'Not uploaded'}</div>
                                                                        </td>
                                                                    </tr>
                                                        `).join('') : '<tr><td colspan="4" class="text-center py-4 text-muted">No traveler data synced</td></tr>'}
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Transport Details -->
                                    <div class="card border-0 shadow-sm mb-4">
                                        <div class="card-header bg-white py-3">
                                            <h6 class="mb-0 fw-bold"><i class="fas fa-route text-success me-2"></i>Logistics & Transfers</h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="row g-3">
                                                <!-- Flight -->
                                                ${flightData ? `
                                                    <div class="col-md-6">
                                                        <div class="p-3 border rounded-4 h-100 bg-warning bg-opacity-10 border-warning border-opacity-25 shadow-sm">
                                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                                <h6 class="mb-0 fw-bold"><i class="fas fa-plane me-2 text-warning"></i>Flight</h6>
                                                                <span class="badge ${flightData.is_requested_only ? 'bg-secondary' : 'bg-warning'} text-dark">${flightData.is_requested_only ? 'Requested' : 'Assigned'}</span>
                                                            </div>
                                                            <div class="fw-bold fs-5 mb-1 text-primary">${flightData.airline_name} <small class="text-muted">#${flightData.flight_number}</small></div>
                                                            <div class="small mb-3">Class: <strong>${flightData.travel_class || flightData.class}</strong> | Seats: <strong>${flightData.seats_number_all_traveler || flightData.seat_no || 'N/A'}</strong></div>
                                                            
                                                            <div class="d-flex justify-content-between align-items-center mb-2 bg-white p-2 border rounded-3">
                                                                <div class="text-center flex-fill">
                                                                    <div class="x-small text-muted fw-bold">Outbound Departure</div>
                                                                    <div class="fw-bold text-dark" style="font-size: 0.85rem;">${flightData.departure_time || 'N/A'}</div>
                                                                    <div class="x-small text-muted">${flightData.departure_city || 'Origin'}</div>
                                                                </div>
                                                                <div class="flex-grow-1 border-top border-dark border-opacity-25 mx-2 position-relative" style="height: 1px;">
                                                                    <i class="fas fa-plane position-absolute top-50 start-50 translate-middle bg-white px-1 text-muted" style="font-size: 0.7rem;"></i>
                                                                </div>
                                                                <div class="text-center flex-fill">
                                                                    <div class="x-small text-muted fw-bold">Outbound Arrival</div>
                                                                    <div class="fw-bold text-dark" style="font-size: 0.85rem;">${flightData.arrival_time || 'N/A'}</div>
                                                                    <div class="x-small text-muted">${flightData.destination_city || 'Destination'}</div>
                                                                </div>
                                                            </div>
                                                            ${flightData.price ? `<div class="text-end x-small fw-bold text-success mt-2">Flight Value: ₹${flightData.price.toLocaleString()}</div>` : ''}
                                                        </div>
                                                    </div>
                                                ` : ''}

                                                <!-- Train -->
                                                ${trainData ? `
                                                    <div class="col-md-6">
                                                        <div class="p-3 border rounded-4 h-100 bg-primary bg-opacity-10 border-primary border-opacity-25 shadow-sm">
                                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                                <h6 class="mb-0 fw-bold text-primary"><i class="fas fa-train me-2"></i>Train</h6>
                                                                <span class="badge ${trainData.is_requested_only ? 'bg-secondary' : 'bg-primary'} text-white">${trainData.is_requested_only ? 'Requested' : 'Assigned'}</span>
                                                            </div>
                                                            <div class="fw-bold fs-5 mb-1 text-primary">${trainData.train_name} <small class="text-muted">#${trainData.train_number}</small></div>
                                                            <div class="small mb-3">Class: <strong>${trainData.train_class || trainData.class}</strong> | Seats: <strong>${trainData.train_seats || trainData.berth_no || 'N/A'}</strong></div>
                                                            
                                                            <div class="bg-white p-2 border rounded-3 mb-2">
                                                                <div class="row g-0 align-items-center">
                                                                    <div class="col-5 text-center px-1">
                                                                        <div class="x-small text-muted fw-bold">Outbound From</div>
                                                                        <div class="fw-bold text-dark text-truncate" style="font-size: 0.8rem;" title="${trainData.pickup_address || trainData.origin_station}">${trainData.pickup_address || trainData.origin_station || 'Origin'}</div>
                                                                        <div class="x-small text-muted">${trainData.departure_time || 'N/A'}</div>
                                                                    </div>
                                                                    <div class="col-2 text-center">
                                                                        <i class="fas fa-long-arrow-alt-right text-muted"></i>
                                                                    </div>
                                                                    <div class="col-5 text-center px-1">
                                                                        <div class="x-small text-muted fw-bold">Outbound To</div>
                                                                        <div class="fw-bold text-dark text-truncate" style="font-size: 0.8rem;" title="${trainData.arrival_address || 'Destination'}">${trainData.arrival_address || 'Destination'}</div>
                                                                        <div class="x-small text-muted">${trainData.arrival_time || 'N/A'}</div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="d-flex justify-content-between x-small fw-bold">
                                                                <span class="text-muted">Type: ${trainData.train_type || 'Express'}</span>
                                                                <span class="text-success">Fare: ₹${(trainData.train_fare || trainData.price || 0).toLocaleString()}</span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                ` : ''}

                                                <!-- Bus -->
                                                ${busData ? `
                                                    <div class="col-md-6">
                                                        <div class="p-3 border rounded-4 h-100 bg-dark bg-opacity-10 border-dark border-opacity-25 shadow-sm">
                                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                                <h6 class="mb-0 fw-bold text-dark"><i class="fas fa-bus me-2"></i>Bus</h6>
                                                                <span class="badge ${busData.is_requested_only ? 'bg-secondary' : 'bg-dark'} text-white">${busData.is_requested_only ? 'Requested' : 'Assigned'}</span>
                                                            </div>
                                                            <div class="fw-bold fs-5 mb-1 text-dark">${busData.bus_name || busData.bus_operator} <small class="text-muted">#${busData.bus_number}</small></div>
                                                            <div class="small mb-2">Type: <strong>${busData.bus_type}</strong> | Class: <strong>${busData.bus_class || 'Standard'}</strong></div>
                                                            <div class="bg-white p-2 border rounded-3 mb-2 text-center">
                                                                <div class="x-small text-muted fw-bold">Assigned Capacity</div>
                                                                <div class="fw-bold text-dark">${busData.bus_seats || busData.seat_no} Travelers</div>
                                                            </div>
                                                            <div class="text-end x-small fw-bold text-success">Bus Fare: ₹${(busData.bus_fare || busData.price || 0).toLocaleString()}</div>
                                                        </div>
                                                    </div>
                                                ` : ''}

                                                ${selfArranged ? `
                                                    <div class="col-12">
                                                        <div class="p-4 border rounded-4 bg-success-subtle text-center text-dark">
                                                            <div class="mb-2">
                                                                <i class="fas fa-user-check fa-2x text-success"></i>
                                                            </div>
                                                            <h6 class="fw-bold text-success mb-1">Self Arranged Transport</h6>
                                                            <p class="small mb-0 opacity-75">Use your extensive local knowledge to guide them if requested.</p>
                                                        </div>
                                                    </div>
                                                ` : ''}

                                                ${!flightData && !trainData && !busData && !selfArranged ? `
                                                    <div class="col-12">
                                                        <div class="p-4 border border-dashed rounded-4 bg-light bg-opacity-50 text-center text-muted">
                                                            <i class="fas fa-route fa-2x mb-2 opacity-50"></i>
                                                            <p class="small mb-0 italic">No transport assignment found for this booking.</p>
                                                        </div>
                                                    </div>
                                                ` : ''}
                                            </div>

                                            <!-- Logistics Section (Pickup/Dropoff) - REMOVED -->
                                        </div>
                                    </div>
                                </div>

                                <!-- Right Column: Hotel, Activity & Places -->
                                <div class="col-lg-4">
                                    <!-- Accommodation Card -->
                                    <div class="card border-0 shadow-sm mb-4 bg-dark text-white">
                                        <div class="card-body p-4">
                                            <div class="d-flex justify-content-between align-items-start mb-4">
                                                <div>
                                                    <small class="text-warning text-uppercase fw-bold ls-1" style="font-size: 0.65rem;">Accommodation</small>
                                                    <h5 class="fw-bold mb-0 text-white">${hotelDetail?.hotel_name || booking.hotel?.hotel_name || 'Assigned Property'}</h5>
                                                    <p class="text-white text-opacity-100 small mb-0"><i class="fas fa-map-marker-alt me-1 text-warning"></i> ${hotelDetail?.hotel_city || booking.hotel?.hotel_city || 'Destination'}</p>
                                                </div>
                                                <div class="bg-warning text-dark rounded-pill px-3 py-1 fw-bold small">
                                                    ${hotelDetail?.hotel_stars || booking.hotel?.hotel_stars || 4} ★
                                                </div>
                                            </div>
                                            
                                            <div class="bg-white bg-opacity-10 rounded-3 p-3 mb-3">
                                                <div class="row g-2 text-center">
                                                    <div class="col-6 border-end border-white border-opacity-10">
                                                        <small class="d-block text-white text-opacity-75 text-uppercase x-small">Room (${booking.number_of_rooms || 1})</small>
                                                        <div class="fw-bold small">${booking.room_type || hotelDetail?.room_type || booking.hotel?.room_type || 'Standard'}</div>
                                                    </div>
                                                    <div class="col-6">
                                                        <small class="d-block text-white text-opacity-75 text-uppercase x-small">Meal</small>
                                                        <div class="fw-bold small">${booking.meal_plan || hotelDetail?.meal_plan || booking.hotel?.meal_plan || 'All incl.'}</div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="mb-3">
                                                <small class="d-block text-white text-opacity-75 text-uppercase x-small mb-1">Amenities</small>
                                                <div class="small text-white text-opacity-75">${hotelDetail?.details_for_hotel || 'Premium amenities, WiFi, Pool, and Breakfast included.'}</div>
                                            </div>

                                            <div class="border-top border-white border-opacity-10 pt-3 text-warning">
                                                <small class="d-block text-white text-opacity-75 text-uppercase x-small mb-1">Special Request</small>
                                                <div class="small fw-bold">
                                                    "${(() => {
                if (!booking.spe_req) return 'No specific requests.';
                try {
                    const parsed = JSON.parse(booking.spe_req);
                    if (parsed.itinerary) return 'Custom Itinerary Requested (See Plan)';
                    if (parsed.msg) return parsed.msg;
                    return 'Custom Package Details Provided';
                } catch (e) {
                    return booking.spe_req;
                }
            })()}"
                                                </div>
                                            </div>
                                        </div>
                                    </div>



                                    <!-- Financial Ledger Summary -->
                                    <div class="card border-0 shadow-sm bg-success bg-opacity-10">
                                        <div class="card-body p-4">
                                            <h6 class="fw-bold mb-3 d-flex justify-content-between">
                                                Financial Ledger
                                                <i class="fas fa-receipt text-success"></i>
                                            </h6>
                                            <div class="d-flex justify-content-between small mb-2">
                                                <span class="text-muted">Package Base</span>
                                                <span class="fw-bold">₹${(booking.amount || (booking.total_amount - (booking.tax || 0)) || 0).toLocaleString()}</span>
                                            </div>
                                            <div class="d-flex justify-content-between small mb-3">
                                                <span class="text-muted">Tax & Convenience</span>
                                                <span class="fw-bold">₹${(booking.tax || 0).toLocaleString()}</span>
                                            </div>
                                            <div class="d-flex justify-content-between border-top pt-3">
                                                <h5 class="fw-bold text-dark mb-0">Grand Total</h5>
                                                <h5 class="fw-bold text-success mb-0">₹${(booking.total_amount || 0).toLocaleString()}</h5>
                                            </div>
                                            <hr class="my-3">
                                            <div class="text-center">
                                                <span class="badge ${booking.payment_status === 'Success' || booking.payment_status === 'Completed' ? 'bg-success' : booking.payment_status === 'Pending' ? 'bg-warning text-dark' : 'bg-danger'} w-100 p-2 fs-6">
                                                    Payment: ${booking.payment_status}
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer bg-light p-4 shadow-sm">
                        <div class="d-flex w-100 justify-content-between align-items-center">
                            <div class="d-flex gap-4">
                                <div>
                                    <small class="text-muted text-uppercase fw-bold ls-1 d-block" style="font-size: 0.65rem;">Reference ID</small>
                                    <div class="fw-bold small text-dark">${booking.cp_id ? 'CP-' + booking.cp_id : 'STD-' + (booking.p_id || booking.b_id)}</div>
                                </div>
                                <div>
                                    <small class="text-muted text-uppercase fw-bold ls-1 d-block" style="font-size: 0.65rem;">Accountable Admin</small>
                                    <div class="fw-bold small text-dark">Tripzza Desk 01</div>
                                </div>
                            </div>
                            <div class="d-flex gap-2">
                                <button type="button" class="btn btn-outline-dark px-3 rounded-pill fw-bold" onclick="window.print()"><i class="fas fa-print me-2"></i>Report</button>
                                
                                ${isAdmin && ['Pending', 'pending', 'Requested'].includes(booking.booking_status) ? `
                                    <button type="button" class="btn btn-success px-4 rounded-pill fw-bold shadow-sm" onclick="handleDeepDiveAction(${booking.b_id}, 'Approve')">Approve</button>
                                    <button type="button" class="btn btn-danger px-4 rounded-pill fw-bold shadow-sm" onclick="handleDeepDiveAction(${booking.b_id}, 'Cancel')">Cancel</button>
                                ` : ''}

                                ${isAdmin && (booking.payment_status === 'Pending' || booking.pending_balance > 0) ? `
                                    <button type="button" class="btn btn-warning px-4 rounded-pill fw-bold shadow-sm" onclick="handleDeepDiveAction(${booking.b_id}, 'MarkPaid')">Mark Paid</button>
                                ` : ''}

                                <button type="button" class="btn btn-dark px-4 rounded-pill fw-bold shadow" data-bs-dismiss="modal">Close Console</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>`;

    } catch (err) {
        logAdminError(id, 'RENDER', err);
        modalContainer.innerHTML = `
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content border-0 shadow p-5 text-center">
                    <i class="fas fa-exclamation-triangle text-danger fa-3x mb-3"></i>
                    <h5 class="fw-bold">Deep-Dive Failed</h5>
                    <p class="text-muted">${err.message}</p>
                    <button class="btn btn-dark rounded-pill px-4 mt-2" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        `;
    }
}

/**
 * [NEW] Handle Admin Actions from the Deep-Dive Console
 */
window.handleDeepDiveAction = async function (id, action) {
    if (!confirm(`Are you sure you want to perform: ${action}?`)) return;

    try {
        let updateData = {};
        let table = 'booking';
        let idCol = 'b_id';

        if (action === 'Approve') updateData = { booking_status: 'Confirmed' };
        else if (action === 'Cancel') updateData = { booking_status: 'Cancelled' };
        else if (action === 'MarkPaid') updateData = { payment_status: 'Success' };

        const { error } = await window.supabaseClient
            .from(table)
            .update(updateData)
            .eq(idCol, id);

        if (error) throw error;

        // Clear Cache to force refresh next time
        window.bookingDeepDiveCache.delete(id);

        alert(`${action} successful! Re-opening console...`);

        // Re-open to show updated state
        window.viewBookingDeepDive(id);

    } catch (err) {
        logAdminError(id, 'PERMISSION', err);
        alert("Action failed: " + err.message);
    }
};


