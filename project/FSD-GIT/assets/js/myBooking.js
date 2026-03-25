document.addEventListener('DOMContentLoaded', async () => {
    // 1. Check Auth & Load Sidebar (Similar to Profile)
    const user = Auth.getCurrentUser();
    if (!user) {
        window.location.href = 'login.html';
        return;
    }

    // Update Sidebar
    updateSidebar(user);

    // 2. Fetch Bookings (All Types)
    const userId = user.u_id || user.id;
    await fetchAllBookings(userId);
});

async function updateSidebar(user) {
    const sidebarName = document.getElementById('sidebarName');
    const sidebarEmail = document.getElementById('sidebarEmail');
    const sidebarAvatar = document.getElementById('sidebarAvatar');
    const detailsContainer = document.getElementById('sidebarProfileDetails');

    // Basic Session Info
    if (sidebarName) sidebarName.textContent = user.name || 'User';
    if (sidebarEmail) sidebarEmail.textContent = user.email || '';
    if (sidebarAvatar && user.name) sidebarAvatar.textContent = user.name.charAt(0).toUpperCase();

    if (!detailsContainer) return;

    try {
        // Fetch detailed info from DB (flexible select)
        const { data: userData, error: userError } = await window.supabaseClient
            .from('user')
            .select('*')
            .eq('u_id', user.u_id || user.id)
            .maybeSingle();

        let detailsHtml = '';
        if (userData) {
            // Helper to get value regardless of case
            const cols = Object.keys(userData);
            const getV = (key) => {
                const match = cols.find(c => c.toLowerCase() === key.toLowerCase());
                return match ? userData[match] : null;
            };

            const phone = getV('phoneNo') || getV('phoneno') || getV('phone_no');
            const gender = getV('gender');
            const city = getV('city');

            if (phone) {
                detailsHtml += `
                    <div class="mb-2 d-flex align-items-center gap-2">
                        <i class="fas fa-phone text-orange" style="width: 16px;"></i>
                        <div>
                            <div class="text-muted" style="font-size: 0.7rem;">Phone</div>
                            <div class="fw-semibold">${phone}</div>
                        </div>
                    </div>`;
            }
            if (gender) {
                detailsHtml += `
                    <div class="mb-2 d-flex align-items-center gap-2">
                        <i class="fas fa-venus-mars text-orange" style="width: 16px;"></i>
                        <div>
                            <div class="text-muted" style="font-size: 0.7rem;">Gender</div>
                            <div class="fw-semibold">${gender}</div>
                        </div>
                    </div>`;
            }
            if (city) {
                detailsHtml += `
                    <div class="mb-2 d-flex align-items-center gap-2">
                        <i class="fas fa-city text-orange" style="width: 16px;"></i>
                        <div>
                            <div class="text-muted" style="font-size: 0.7rem;">Location</div>
                            <div class="fw-semibold">${city}</div>
                        </div>
                    </div>`;
            }
        }

        detailsContainer.innerHTML = detailsHtml || '<div class="text-muted text-center py-2">No extra profile info set.</div>';
    } catch (err) {
        console.error("Sidebar loading error:", err);
        detailsContainer.innerHTML = '<div class="text-danger small">Failed to load bio.</div>';
    }
}

async function fetchAllBookings(userId) {
    const tableBody = document.getElementById('bookingsTableBody');
    tableBody.innerHTML = '<tr><td colspan="7" class="text-center py-5"><div class="spinner-border text-primary"></div></td></tr>';

    try {
        if (!window.supabaseClient) {
            throw new Error("Supabase not initialized");
        }

        // 1. Fetch Package Bookings (Raw)
        const { data: pkgBookings, error: pkgError } = await window.supabaseClient
            .from('booking')
            .select('*')
            .eq('u_id', userId)
            .order('created_at', { ascending: false });

        if (pkgError) console.error("Pkg Error", pkgError);

        // [NEW] Fetch Transport Costs for all bookings (Parallel)
        let transportMap = {};
        let hotelMap = {};
        let activityMap = {};

        if (pkgBookings && pkgBookings.length > 0) {
            const bIds = pkgBookings.map(b => b.b_id);
            const hIds = pkgBookings.map(b => b.h_id).filter(Boolean);

            // Collect Activity & Place IDs separately (Places start with 'P')
            let activityIds = [];
            let placeIds = [];
            pkgBookings.forEach(b => {
                if (b.activity_id) {
                    const ids = b.activity_id.toString().split(',').map(s => s.trim());
                    ids.forEach(id => {
                        if (id.startsWith('P')) {
                            const pid = parseInt(id.substring(1));
                            if (!isNaN(pid)) placeIds.push(pid);
                        } else {
                            const aid = parseInt(id);
                            if (!isNaN(aid)) activityIds.push(aid);
                        }
                    });
                }
            });
            activityIds = [...new Set(activityIds)];
            placeIds = [...new Set(placeIds)];

            // Parallel Fetch: Transports, Hotels, Activities, Places
            const [transRes, hotelRes, actRes, placeRes] = await Promise.all([
                window.supabaseClient.from('transport').select('b_id, price').in('b_id', bIds),
                hIds.length > 0 ? window.supabaseClient.from('hotel').select('h_id, price, hotel_name').in('h_id', hIds) : { data: [] },
                activityIds.length > 0 ? window.supabaseClient.from('activity').select('ac_id, price, activity_name').in('ac_id', activityIds) : { data: [] },
                placeIds.length > 0 ? window.supabaseClient.from('toure_city_places').select('pl_id, place_name').in('pl_id', placeIds) : { data: [] }
            ]);

            // Map Transport
            if (transRes.data) {
                transRes.data.forEach(t => {
                    transportMap[t.b_id] = (transportMap[t.b_id] || 0) + (parseFloat(t.price) || 0);
                });
            }

            // Map Hotels
            if (hotelRes.data) {
                hotelRes.data.forEach(h => {
                    hotelMap[h.h_id] = { price: parseFloat(h.price || 0), name: h.hotel_name };
                });
            }

            // Map Activities
            if (actRes.data) {
                actRes.data.forEach(a => {
                    activityMap[a.ac_id] = {
                        price: parseFloat(a.price || 0),
                        name: a.activity_name
                    };
                });
            }

            // Map Places
            if (placeRes.data) {
                placeRes.data.forEach(p => {
                    activityMap['P' + p.pl_id] = {
                        price: 0, // Schema doesn't have entry_fee/price for places
                        name: p.place_name
                    };
                });
            }
        }

        // Manual Join for Packages & Custom Packages
        let pkgMap = {};
        let custPkgMap = {};

        if (pkgBookings && pkgBookings.length > 0) {
            const packageIds = [...new Set(pkgBookings.map(b => b.p_id).filter(id => id))];
            const customPkgIds = [...new Set(pkgBookings.map(b => b.cp_id).filter(id => id))];

            // A. Fetch Standard Packages
            if (packageIds.length > 0) {
                const { data: packages } = await window.supabaseClient
                    .from('package_details')
                    .select('p_id, p_name, image_url, p_city, per_person_price')
                    .in('p_id', packageIds);

                if (packages) {
                    packages.forEach(p => pkgMap[p.p_id] = p);
                }
            }

            // B. Fetch Custom Packages (NEW)
            if (customPkgIds.length > 0) {
                const { data: customPackages } = await window.supabaseClient
                    .from('custom_packages')
                    .select('cp_id, package_name, destination_city, category, days, nights') // Add specific fields
                    .in('cp_id', customPkgIds);

                if (customPackages) {
                    customPackages.forEach(cp => custPkgMap[cp.cp_id] = cp);
                }
            }
        }

        // 2. Fetch Requests (Parallel)
        const promises = [
            window.supabaseClient
                .from('custom_packages')
                .select('*')
                .eq('u_id', userId)
                .order('created_at', { ascending: false })
        ];

        const [custRes] = await Promise.all(promises);
        const srvRes = { data: [] }; // Service booking deprecated/removed

        const allBookings = [];
        const bookedCpIds = new Set(); // [NEW] Track processed Custom Package IDs

        // Normalize Package Data
        if (pkgBookings) {
            pkgBookings.forEach(b => {
                const pkg = pkgMap[b.p_id] || {};
                const customPkg = custPkgMap[b.cp_id] || {};

                // Track Custom Package ID to prevent duplicates
                if (b.cp_id) bookedCpIds.add(b.cp_id);

                let metadata = {};
                try {
                    metadata = JSON.parse(b.description || '{}');
                } catch (e) {
                    // console.error("Error parsing booking description", e);
                }

                // Determine Name & City (Prioritize Custom Package -> Standard Package -> Metadata)
                let finalName = 'Package';
                let finalCity = '-';
                let finalImg = window.fixImagePath(pkg.image_url); // Default to package image if available

                if (b.cp_id && customPkg.cp_id) {
                    // Custom Package Logic
                    finalName = customPkg.package_name || metadata.package_name || 'Custom Trip';
                    finalCity = customPkg.destination_city || metadata.city || '-';
                    // Use a default custom image if not standard package
                    // Use a random travel image for Custom Packages
                    if (!finalImg) {
                        const randomImages = [
                            "https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?q=80&w=2070&auto=format&fit=crop",
                            "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=2073&auto=format&fit=crop",
                            "https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=2021&auto=format&fit=crop",
                            "https://images.unsplash.com/photo-1530789253388-582c481c54b0?q=80&w=2070&auto=format&fit=crop",
                            "https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=2070&auto=format&fit=crop",
                            "https://images.unsplash.com/photo-1499678329028-101435549a4e?q=80&w=2070&auto=format&fit=crop",
                            "https://images.unsplash.com/photo-1488646953014-85cb44e25828?q=80&w=1935&auto=format&fit=crop"
                        ];
                        finalImg = randomImages[Math.floor(Math.random() * randomImages.length)];
                    }
                } else {
                    // Standard Package Logic
                    finalName = pkg.p_name || metadata.package_name || b.package_name || 'Standard Package';
                    finalCity = pkg.p_city || metadata.destination || '-';
                }

                // Fallback Image
                if (!finalImg) finalImg = 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=2021&auto=format&fit=crop';


                // Calculate Costs
                const totalAmount = parseFloat(b.total_amount || 0);
                const transportCost = transportMap[b.b_id] || 0;

                // Calculate Hotel Cost
                let hotelCost = 0;
                if (b.h_id && hotelMap[b.h_id]) {
                    // Nights = Duration - 1, or calculated from dates
                    let nights = 1;
                    if (b.s_date && b.e_date) {
                        const start = new Date(b.s_date);
                        const end = new Date(b.e_date);
                        const diff = Math.ceil((end - start) / (1000 * 60 * 60 * 24));
                        nights = Math.max(1, diff); // Hotel usually charges per night, but sometimes 'days' used. Assuming nights = duration here or duration-1?
                        // Schema says nothing about logic. Let's assume inclusive nights or just days. 
                        // Usually hotel price is per night.
                    }
                    const rooms = b.number_of_rooms || 1;
                    hotelCost = hotelMap[b.h_id].price * rooms * nights;
                }

                // Calculate Activity Cost
                let activityCost = 0;
                let activityDetails = [];
                if (b.activity_id) {
                    const ids = b.activity_id.toString().split(',').map(s => s.trim());
                    const travelers = (b.num_of_person || 1);
                    ids.forEach(aid => {
                        const actData = activityMap[aid] || activityMap[parseInt(aid)];
                        if (actData) {
                            activityCost += actData.price;
                            activityDetails.push({
                                name: actData.name,
                                price: actData.price * (b.num_of_person || 1)
                            });
                        }
                    });
                    activityCost *= travelers;
                }

                // Base Amount Calculation - PRIORITIZE DB VALUES
                let baseAmount = 0;
                let tax = 0;
                let subtotal = 0;
                let breakdown = {};

                const dbAmount = parseFloat(b.amount || 0);     // Subtotal
                const dbTax = parseFloat(b.tax || 0);           // Tax
                const dbTotal = parseFloat(b.total_amount || b.final_amount || 0); // Total

                if (dbTotal > 0 && dbAmount > 0) {
                    // Source of Truth: Data stored in the booking record
                    tax = dbTax;
                    subtotal = dbAmount;
                    // Deriving base amount: Subtotal - (Hotel + Activity + Transport)
                    baseAmount = subtotal - hotelCost - activityCost - transportCost;
                    // Ensure base is not negative (fallback to 0 if components exceed subtotal for some reason)
                    if (baseAmount < 0) baseAmount = 0;
                } else {
                    // Fallback to Engine for older records or missing data
                    if (pkg && pkg.per_person_price) {
                        breakdown = window.PriceEngine.calculateStandard(
                            parseFloat(pkg.per_person_price),
                            b.num_of_person || 1,
                            hotelCost,
                            activityCost,
                            transportCost || 0
                        );
                    } else if (b.cp_id) {
                        breakdown = window.PriceEngine.calculateCustom(
                            b.num_of_person || 1,
                            hotelCost,
                            activityCost,
                            transportCost || 0
                        );
                    } else {
                        breakdown = window.PriceEngine._buildBreakdown(
                            totalAmount - hotelCost - activityCost - transportCost,
                            hotelCost,
                            activityCost,
                            transportCost
                        );
                    }
                    tax = breakdown.tax;
                    baseAmount = breakdown.base_amount;
                    subtotal = breakdown.subtotal;
                }
                // We use the DB total_amount as the final authority, but display the breakdown from Engine


                allBookings.push({
                    type: b.cp_id ? 'Custom Package' : 'Package',
                    id: b.b_id,
                    ref: metadata.booking_reference || b.booking_reference || 'REF-' + b.b_id,
                    name: finalName,
                    img: finalImg,
                    city: finalCity,
                    date: b.s_date,
                    travelers: b.num_of_person || metadata.adults + metadata.children || 1,
                    status: b.booking_status,
                    payment_status: b.payment_status,
                    amount: totalAmount,
                    base_amount: baseAmount,
                    transport_amount: transportCost,
                    hotel_amount: hotelCost,
                    activity_amount: activityCost,
                    activity_details: activityDetails,
                    tax_amount: tax,
                    subtotal: subtotal,
                    raw: { ...b, metadata }
                });
            });
        }

        if (custRes.data) {
            custRes.data.forEach(b => {
                // [NEW] Skip if already shown in Booking list
                if (bookedCpIds.has(b.cp_id)) return;
                // Calculate Costs for Custom
                const totalAmount = parseFloat(b.budget || b.total_amount || 0);
                const transportCost = transportMap[b.booking_id_ref] || 0; // Assuming link
                // For custom, we might need a better link. Custom table doesn't have b_id directly unless we joined.
                // But wait, the transport table links to b_id. Custom packages map to a booking via cp_id?
                // The `requests.js` logic creates a booking for the custom package.
                // So we should be looking at the BOOKING record for the custom package, not the custom_package record directly?
                // Actually, `fetchAllBookings` fetches `custom_packages` table separately.
                // If `confirmApprovalWithTransport` creates a `booking` entry for the custom package, then `pkgBookings` (which fetches 'booking' table) might ALREADY contain it?
                // `pkgBookings` filters by `u_id`.
                // If `booking` table has `cp_id` set, it's a structural link.

                // If `pkgBookings` already includes the booking record for this custom package (because we inserted it in requests.js), 
                // then we might be double-counting if we also display from `custom_packages` table?

                // Let's check `pkgBookings` query: `.from('booking').select('*')`.
                // This fetches ALL bookings for the user.
                // If `requests.js` inserts a record into `booking` table for a confirmed custom package, it WILL appear in `pkgBookings`.
                // And `myBooking.js` separates them: 
                // `const { data: pkgBookings }`
                // `const { data: custRes } = ... .from('custom_packages')`

                // If a custom package is confirmed and has a booking record, it might show up in BOTH lists if we are not careful.
                // `pkgBookings` iterates and pushes to `allBookings`.
                // `custRes` iterates and pushes to `allBookings`.

                // We need to deduplicate or ignore confirmed custom packages in the `custom_packages` loop if they are already in `booking`.
                // Or maybe just rely on status?

                // If the user has a "Confirmed" custom package, `requests.js` created a `booking` record.
                // So that confirmed trip appears in the FIRST loop.
                // The SECOND loop fetches from `custom_packages`.
                // We should probably filter out `custom_packages` that have a corresponding `booking` entry to avoid duplicates?
                // Or maybe just rely on status?

                // If `requests.js` updates `custom_packages.status` to 'Confirmed', and ALSO creates a `booking`.
                // Then `pkgBookings` has the booking (Status: Confirmed).
                // `custRes` has the custom package (Status: Confirmed).

                // If we show both, the user sees duplicates.
                // `myBooking.js` seems to blindly push both.

                // However, for the purpose of THIS task (showing price), I should focus on the FIRST loop because that's where the "Pay Now" and approved booking lives.
                // The `transportMap` uses `b_id`. The second loop iterates `custom_packages` which has `cp_id`. `transport` table keys on `b_id`.
                // So the second loop CANNOT easily show transport price unless we resolve `cp_id` -> `b_id` -> `transport`.

                // BUT, if the "Confirmed" booking is in the first loop, then the first loop ALREADY handles the display of the confirmed custom trip!
                // So I might not need to update the second loop for *Confirmed* trips with transport.

                // The second loop likely is for "Requests" that are not yet bookings.
                // So I will leave the second loop alone for now, or just add basic fallback.

                // Wait, I should verify if I need to do anything here.
                // If I modify the first loop (which I did), it handles ALL records in `booking` table.
                // `requests.js` inserts into `booking` table when confirming a custom package.
                // So the standard loop covers it.

                // I will just add basic properties to match the shape, but 0 transport.

                allBookings.push({
                    type: 'Custom Request', // Distinguish from 'Custom Package' which is a booking
                    id: b.cp_id,
                    ref: 'REQ-' + b.cp_id,
                    name: b.package_name || `Trip to ${b.destination_city}`,
                    img: '../assets/images/package-placeholder.jpg',
                    city: b.destination_city,
                    date: b.start_date,
                    travelers: (b.adults || 0) + (b.children || 0),
                    status: b.status,
                    payment_status: 'N/A', // Requests don't have payment status until booked
                    amount: b.budget,
                    base_amount: b.budget,
                    transport_amount: 0,
                    raw: b
                });
            });
        }

        if (srvRes.data) {
            srvRes.data.forEach(b => {
                allBookings.push({
                    type: 'Service',
                    id: b.sb_id,
                    ref: 'SRV-' + b.sb_id,
                    name: `${b.service_type} Booking`,
                    img: null,
                    city: '-',
                    date: b.created_at,
                    travelers: 1,
                    status: b.status,
                    payment_status: 'Pending',
                    amount: 0,
                    raw: b
                });
            });
        }

        // Sort by Date Descending
        allBookings.sort((a, b) => new Date(b.date) - new Date(a.date));

        // Update Count
        const countEl = document.getElementById('bookingCount');
        if (countEl) countEl.innerText = allBookings.length;

        renderBookingsTable(allBookings);

    } catch (err) {
        console.error("Error fetching bookings:", err);
        tableBody.innerHTML = `<tr><td colspan="7" class="text-center text-danger py-4">Failed to load bookings. <br> ${err.message}</td></tr>`;
    }
}

function renderBookingsTable(bookings) {
    const listContainer = document.getElementById('bookingsTableBody');
    const filter = arguments[1] || 'all';

    // Store full list for filtering, but ONLY on initial load or "all" filter
    if (filter === 'all') {
        window.allBookings = bookings;
    }

    listContainer.innerHTML = '';

    // [NEW] Filter UI rendering
    if (!document.getElementById('bookingFiltersRow')) {
        const filtersHtml = `
            <div class="row g-2 mb-4" id="bookingFiltersRow">
                <div class="col-auto">
                    <button class="btn btn-sm btn-outline-orange rounded-pill px-3 active filter-btn" data-filter="all">All Trips</button>
                </div>
                <div class="col-auto">
                    <button class="btn btn-sm btn-outline-orange rounded-pill px-3 filter-btn" data-filter="upcoming">Upcoming</button>
                </div>
                <div class="col-auto">
                    <button class="btn btn-sm btn-outline-orange rounded-pill px-3 filter-btn" data-filter="completed">Completed</button>
                </div>
                <div class="col-auto">
                    <button class="btn btn-sm btn-outline-orange rounded-pill px-3 filter-btn" data-filter="cancelled">Cancelled</button>
                </div>
            </div>
        `;
        listContainer.parentElement.insertAdjacentHTML('afterbegin', filtersHtml);

        // Add Filter Event Listeners
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.addEventListener('click', (e) => {
                document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active', 'bg-orange', 'text-white'));
                e.target.classList.add('active', 'bg-orange', 'text-white');
                const filter = e.target.dataset.filter;
                renderBookingsTable(window.allBookings, filter);
            });
        });
    }

    let filteredBookings = bookings;
    // filter is already declared at the top of the function

    if (filter !== 'all') {
        const now = new Date();
        filteredBookings = bookings.filter(b => {
            const st = (b.status || '').toLowerCase();
            const travelEndDate = b.raw.e_date ? new Date(b.raw.e_date) : null;

            if (filter === 'upcoming') {
                return st !== 'cancelled' && (!travelEndDate || now < new Date(b.date));
            } else if (filter === 'completed') {
                return st !== 'cancelled' && travelEndDate && now > travelEndDate;
            } else if (filter === 'cancelled') {
                return st === 'cancelled';
            }
            return true;
        });
    }

    if (!filteredBookings || filteredBookings.length === 0) {
        listContainer.innerHTML = `
            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                <i class="fas fa-suitcase-rolling fa-4x text-muted mb-3 opacity-25"></i>
                <h5>No Bookings Found</h5>
                <p class="text-muted">You haven't booked any trips yet.</p>
                <a href="packages.html" class="btn btn-primary rounded-pill px-4 mt-2">Explore Packages</a>
            </div>
        `;
        return;
    }

    filteredBookings.forEach(b => {
        let statusClass = 'bg-secondary';
        const st = (b.status || '').toLowerCase().trim();
        const isConfirmed = st === 'confirmed' || st === 'booked' || st === 'approved';

        if (isConfirmed) statusClass = 'bg-success';
        else if (st === 'pending') statusClass = 'bg-warning text-dark';
        else if (st === 'requested') statusClass = 'bg-info text-white'; // [NEW] Info blue for requests
        else if (st === 'cancelled') statusClass = 'bg-danger text-white';

        let payBadge = '<span class="badge bg-light text-muted border">Unpaid</span>';
        const pStatus = (b.payment_status || '').toLowerCase();
        if (pStatus === 'completed' || pStatus === 'success' || pStatus === 'paid') {
            payBadge = '<span class="badge bg-success-subtle text-success border border-success-subtle">Paid</span>';
        }

        // Action Buttons
        const isPaid = pStatus === 'completed' || pStatus === 'success' || pStatus === 'paid';
        // [MODIFIED] Show Pay Now if status is confirmed, booked, or approved
        const canPay = (st === 'confirmed' || st === 'booked' || st === 'approved') && !isPaid && st !== 'cancelled' && st !== 'requested';

        const pkgImg = b.img || '../assets/images/package-placeholder.jpg';
        const displayImg = b.img ? `<img src="${b.img}" alt="${b.name}" onerror="handleImageError(this, 'packages')">` : `<i class="fas fa-mountain fa-2x text-muted opacity-50"></i>`;

        // Logic for Travel Status & Feedback
        const now = new Date();
        const endDate = b.raw.e_date ? new Date(b.raw.e_date) : null;
        let travelStatus = 'Upcoming';
        let feedbackBtn = '';

        if (endDate) {
            if (now > endDate) {
                travelStatus = 'Completed';
                feedbackBtn = `
                    <button class="btn btn-action-outline w-100 mt-2 d-flex align-items-center justify-content-center gap-2" style="border-color: #ff6700; color: #ff6700; background: transparent; border-radius: 10px; padding: 10px;" onclick="giveFeedback('${b.id}')">
                        <i class="fas fa-comment-dots"></i> <span class="fw-bold">Give Feedback</span>
                    </button>
                `;
            } else {
                const startDate = b.date ? new Date(b.date) : null;
                if (startDate && now >= startDate) {
                    travelStatus = 'Ongoing';
                }
            }
        }

        // [NEW] Timeline Generation - Simple Preview
        const steps = [
            { id: 'requested', label: 'Requested', icon: 'fa-paper-plane', active: true },
            { id: 'approved', label: 'Approved', icon: 'fa-check-double', active: isConfirmed },
            { id: 'paid', label: 'Paid', icon: 'fa-wallet', active: isPaid },
            { id: 'completed', label: 'Completed', icon: 'fa-flag-checkered', active: travelStatus === 'Completed' }
        ];

        const timelineHtml = `
            <div class="booking-timeline mb-3 d-flex align-items-center justify-content-between position-relative px-2">
                <div class="timeline-line" style="position: absolute; top: 12px; left: 10%; right: 10%; height: 2px; background: #eee; z-index: 1;"></div>
                ${steps.map(step => `
                    <div class="timeline-step text-center position-relative" style="z-index: 2;">
                        <div class="rounded-circle d-flex align-items-center justify-content-center mx-auto mb-1 ${step.active ? 'bg-orange text-white' : 'bg-white text-muted border'}" style="width: 24px; height: 24px; font-size: 0.7rem;">
                            <i class="fas ${step.icon}"></i>
                        </div>
                        <div class="fw-bold" style="font-size: 0.6rem; color: ${step.active ? 'var(--brand-orange)' : '#999'}">${step.label}</div>
                    </div>
                `).join('')}
            </div>
        `;

        const card = document.createElement('div');
        card.className = 'booking-card animate-fade-in animate-up mb-4';
        card.innerHTML = `
            <div class="row g-0">
                <!-- Left: Package Identity -->
                <div class="col-md-4 p-3 border-end">
                    <div class="d-flex align-items-center gap-3">
                        <div class="booking-img-wrapper">
                            ${displayImg}
                        </div>
                        <div class="details-stack">
                            <small class="text-uppercase fw-bold text-muted-custom" style="font-size: 0.6rem;">${b.type} • ${b.ref}</small>
                            <h5 class="fw-bold text-black mb-1">${b.name}</h5>
                            <div class="d-flex gap-2 small text-muted">
                                <span><i class="far fa-calendar-alt me-1 text-orange"></i>${b.date ? new Date(b.date).toLocaleDateString() : '-'}</span>
                                <span><i class="fas fa-users me-1 text-orange"></i>${b.travelers}</span>
                            </div>
                            <!-- [NEW] Status & Type Badges -->
                            <div class="mt-2 d-flex flex-wrap gap-1">
                                <span class="badge rounded-pill bg-light text-dark border py-1 px-2" style="font-size: 0.6rem;">${b.type}</span>
                                <span class="badge rounded-pill ${statusClass} py-1 px-2" style="font-size: 0.6rem;">${b.status || 'Pending'}</span>
                            </div>
                            ${b.raw.spe_req ? `
                                <div class="mt-2 small text-muted fst-italic border-start border-3 border-warning ps-2" style="font-size: 0.75rem;">
                                    <i class="fas fa-comment-dots me-1 text-warning"></i> ${b.raw.spe_req}
                                </div>
                            ` : ''}
                            <div class="mt-2 d-flex gap-2">
                                <button class="btn btn-action-outline" onclick="viewBookingDetails('${b.id}', '${b.type}')">Details</button>
                                ${(isPaid) ? `
                                    <button class="btn btn-action-orange" onclick="viewTransportTicket('${b.id}')">Download Ticket</button>
                                ` : ''}
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Center: Status Tracking -->
                <div class="col-md-5 px-4 py-3 border-end d-flex flex-column justify-content-center">
                    ${timelineHtml}
                    <div class="status-row mb-2">
                        <div class="status-label"><i class="fas fa-user-check me-2 text-gray-dark"></i>Admin Approval</div>
                        <div class="status-value fw-bold ${isConfirmed ? 'text-success' : 'text-warning'}">${b.status || 'Pending'}</div>
                    </div>
                    <div class="status-row mb-2">
                        <div class="status-label"><i class="fas fa-wallet me-2 text-gray-dark"></i>Payment</div>
                        <div class="status-value">${payBadge}</div>
                    </div>
                    <div class="status-row">
                        <div class="status-label"><i class="fas fa-route me-2 text-gray-dark"></i>Travel Status</div>
                        <div class="status-value fw-bold text-dark">${travelStatus}</div>
                    </div>
                    ${feedbackBtn}
                </div>

                <!-- Right: Financials -->
                <div class="col-md-3 p-3 d-flex flex-column justify-content-center bg-gray-light">
                    <div class="price-summary-header mb-3">
                        <h6 class="fw-bold mb-0 text-dark" style="font-size: 0.85rem;">Price Summary</h6>
                        <div class="border-bottom border-2 border-orange w-25 mt-1"></div>
                    </div>

                    <div class="price-row mb-2">
                        <span class="small text-muted">Package Amount</span>
                        <span class="fw-semibold text-gray-dark">${window.PriceEngine.formatPrice(b.subtotal - b.transport_amount)}</span>
                    </div>

                    ${b.transport_amount > 0 ? `
                    <div class="price-row mb-2 text-primary">
                        <span class="small">Transport (Admin)</span>
                        <span class="fw-semibold">+ ${window.PriceEngine.formatPrice(b.transport_amount)}</span>
                    </div>
                    ` : ''}

                    <div class="border-top border-dashed my-2"></div>
                    
                    <div class="price-row mb-2">
                         <span class="small text-muted">Tax (GST)</span>
                         <span class="fw-semibold text-gray-dark">${window.PriceEngine.formatPrice(b.tax_amount)}</span> 
                    </div>
                    
                    <div class="price-row-total mt-2 bg-white p-2 rounded-3 border border-orange-subtle">
                        <span class="fw-bold text-black small">Total Amount</span>
                        <span class="price-total text-orange fw-bold" style="font-size: 1.1rem;">${window.PriceEngine.formatPrice(b.amount || 0)}</span>
                    </div>
                    ${canPay ? `
                        <button class="btn btn-pay-now w-100 mt-3 shadow-sm" onclick="payForBooking('${b.id}', '${b.type}', ${b.amount})">
                            Pay Now <i class="fas fa-arrow-right ms-2"></i>
                        </button>
                    ` : ''}
                </div>
            </div>
        `;
        listContainer.appendChild(card);
    });
}

// Payment Function
// Payment Modal State
let currentPayId = null;
let currentPayType = null;
let currentPayAmount = 0;

// Open Payment Modal
// Open Payment Modal
window.payForBooking = function (id, type, amount) {
    console.log(`Initiating payment for ${type} #${id}, Amount: ${amount}`);
    currentPayId = id;
    currentPayType = type;
    currentPayAmount = amount;

    // 1. Find Booking Data
    // We try to find the full booking object to show details
    const booking = window.allBookings ? window.allBookings.find(b => String(b.id) === String(id)) : null;
    const user = Auth.getCurrentUser();

    // 2. Populate User Info (Billing To)
    if (user) {
        setTextSafe('pay-user-name', user.name || 'Guest');
        setTextSafe('pay-user-email', user.email || '-');
    }

    // 3. Populate Order Summary
    if (booking) {
        setTextSafe('pay-pkg-name', booking.name);
        setTextSafe('pay-pkg-city', booking.city);
        setTextSafe('pay-ref-badge', `REF: ${booking.ref}`); // Using ref property from object

        // Image
        const imgEl = document.getElementById('pay-summary-img');
        if (imgEl && booking.img) imgEl.src = booking.img;

    } else {
        // Fallback
        setTextSafe('pay-pkg-name', `${type} Booking`);
        setTextSafe('pay-pkg-city', 'Tripzaa Service');
    }

    // 4. Populate Financials (Simulated Breakdown)
    // Assuming 'amount' passed is Total. 
    // Let's reverse calculate for display: Base = Amount / 1.05
    const total = parseFloat(amount);
    const base = Math.round(total / 1.05);
    const tax = total - base;
    const discount = 0; // Future feature

    setTextSafe('pay-item-price', total.toLocaleString('en-IN')); // Item Price
    setTextSafe('pay-base-amount', base.toLocaleString('en-IN'));
    setTextSafe('pay-tax-amount', tax.toLocaleString('en-IN'));
    setTextSafe('pay-discount-amount', discount.toLocaleString('en-IN'));
    setTextSafe('pay-total-amount', total.toLocaleString('en-IN'));

    // Pay Button
    setTextSafe('pay-btn-amount-display', total.toLocaleString('en-IN'));


    // 5. Reset UI State
    document.getElementById('pm_card').checked = true;
    togglePaymentUI('Card');


    // Show Modal (Robust)
    const modalEl = document.getElementById('paymentModal');
    if (modalEl) {
        let modal = bootstrap.Modal.getInstance(modalEl);
        if (!modal) {
            modal = new bootstrap.Modal(modalEl);
        }
        modal.show();
    }
};

window.togglePaymentUI = function (method) {
    // 1. Update Hidden Select (for existing submit logic)
    const select = document.getElementById('paymentMethodSelect');
    if (select) select.value = method;

    // 2. Toggle Forms
    document.getElementById('ui-card-form').classList.add('d-none');
    document.getElementById('ui-upi-form').classList.add('d-none');

    // Reset Checks visuals
    document.querySelectorAll('.check-icon').forEach(el => el.style.display = 'none');
    document.querySelectorAll('.btn-outline-light').forEach(el => {
        el.classList.remove('border-orange', 'bg-orange-subtle'); // Add custom active style if needed
        el.classList.add('border');
    });

    // Active State
    if (method === 'Card') {
        document.getElementById('ui-card-form').classList.remove('d-none');
        // Visuals
        const lbl = document.querySelector(`label[for="pm_card"]`);
        if (lbl) {
            lbl.classList.add('border-orange');
            lbl.querySelector('.check-icon').style.display = 'block';
        }
    } else if (method === 'UPI') {
        document.getElementById('ui-upi-form').classList.remove('d-none');
        const lbl = document.querySelector(`label[for="pm_upi"]`);
        if (lbl) {
            lbl.classList.add('border-orange');
            lbl.querySelector('.check-icon').style.display = 'block';
        }
    }
};

// Deprecated old toggle
window.togglePaymentFields = function () {
    // No-op or redirect to new UI
};

window.handlePaymentSubmit = async function () {
    const btn = document.getElementById('btn-confirm-pay');
    const method = document.getElementById('paymentMethodSelect').value;

    // Validation
    if (method === 'UPI') {
        const upiId = document.querySelector('#field-upi input[type="text"]').value;
        const upiPin = document.getElementById('upi-pin-input').value;

        if (!upiId || !upiId.includes('@')) {
            alert('Please enter a valid UPI ID');
            return;
        }
        if (!upiPin || upiPin.length < 4) {
            alert('Please enter a valid 4 or 6 digit UPI PIN');
            return;
        }
    } else if (method === 'NetBanking') {
        const bank = document.querySelector('#field-netbanking select').value;
        if (!bank || bank.includes('Select')) {
            alert('Please select your bank');
            return;
        }
    } else if (method === 'Wallet') {
        const wallet = document.querySelector('#field-wallet select').value;
        if (!wallet || wallet.includes('Select')) {
            alert('Please select a wallet');
            return;
        }
    } else if (method === 'Card') {
        // Basic check
        const cardNum = document.querySelector('#field-card input').value;
        if (!cardNum || cardNum.length < 10) {
            alert("Please enter a valid card number");
            return;
        }
    }

    // 1. Update Booking Status & Transaction
    const originalText = btn.innerHTML;
    btn.disabled = true;
    btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Processing...';

    // Verification check: Ensure booking is still actionable
    const currentBooking = window.allBookings ? window.allBookings.find(b => String(b.id) === String(currentPayId)) : null;
    if (currentBooking && (currentBooking.payment_status === 'Success' || currentBooking.payment_status === 'Paid')) {
        alert("This booking has already been paid for.");
        location.reload();
        return;
    }

    // Simulate 2s delay
    await new Promise(r => setTimeout(r, 2000));

    try {
        if (!window.supabaseClient) throw new Error("Supabase not initialized");

        // 1. Update Booking Status
        // Correct table is 'booking' for packages
        let table = 'booking';
        let idCol = 'b_id';

        if (currentPayType === 'Custom') {
            table = 'custom_packages';
            idCol = 'cp_id';
            // For custom, typically we might update status or separate payment column if exists
            // Since user wants "Working", let's assume no change to status here, just record payment
        } else if (currentPayType === 'Service') {
            table = 'service_booking';
            idCol = 'sb_id';
        }

        // Update Payment Status in Main Table
        if (table === 'booking' || table === 'service_booking') {
            const { error } = await window.supabaseClient
                .from(table)
                .update({
                    payment_status: 'Success'
                })
                .eq(idCol, currentPayId);

            if (error) throw error;
        }

        // 2. Record Transaction in 'payments_tranjestions'
        const txnId = 'TXN-' + Date.now() + '-' + Math.floor(Math.random() * 1000);
        const currentUser = Auth.getCurrentUser();

        // Prepare Payment Payload matching Schema
        const paymentPayload = {
            b_id: currentPayId,
            u_id: currentUser.u_id || currentUser.id,
            booking_type: currentPayType, // 'Package', 'Custom Package', 'Service'
            status: 'Success',
            payment_method: method,
            transaction_id: txnId,
            amount: currentPayAmount,
            description: `Payment for ${currentPayType} Ref: ${currentPayId} `,
            // [NEW] Added fields for full schema compliance
            currency: 'INR',
            payer_name: currentUser.name || 'Unknown',
            payer_email: currentUser.email || 'Unknown',
            gateway_name: 'Razorpay', // Simulated Gateway
            created_at: new Date().toISOString()
        };

        // Check if payment already exists (Mock check, essentially we want to UPSERT or INSERT)
        const { data: existingPay } = await window.supabaseClient
            .from('payments_transactions')
            .select('payment_id')
            .eq('b_id', currentPayId)
            .maybeSingle();

        if (existingPay) {
            await window.supabaseClient
                .from('payments_transactions')
                .update({
                    status: 'Success',
                    payment_method: method,
                    transaction_id: txnId,
                    created_at: new Date().toISOString() // Update timestamp
                })
                .eq('payment_id', existingPay.payment_id);
        } else {
            const { error: insertError } = await window.supabaseClient
                .from('payments_transactions')
                .insert([paymentPayload]);

            if (insertError) throw insertError;
        }

        // Close Modal
        const modalEl = document.getElementById('paymentModal');
        const modal = bootstrap.Modal.getInstance(modalEl);
        modal.hide();

        alert(`Payment Successful via ${method} ! \nTransaction ID: ${txnId} \n\nWaiting for Admin Approval.`);
        location.reload();

    } catch (err) {
        console.error("Payment Error:", err);
        alert("Payment Failed: " + err.message);
        btn.disabled = false;
        btn.innerHTML = originalText;
    }
};

// Global to store current booking for Invoice Generation & Ticket
let currentBookingData = null;
let currentTicketData = null;

// Helper to safely set text content
function setTextSafe(id, text) {
    const el = document.getElementById(id);
    if (el) {
        el.textContent = text;
    }
    // Silent fail if element missing, or log if debugging needed
}

// Global function for "View" button with Type Support
window.viewBookingDetails = async function (bookingId, type) {
    // Attempt to find the full object from our local cache to avoid re-fetching
    // and to ensure we pass the correct object structure (especially for Custom trips)
    const booking = window.allBookings ? window.allBookings.find(b => String(b.id) === String(bookingId)) : null;

    if (booking && booking.raw) {
        // Pass the raw DB object directly
        await window.viewBookingDeepDive(bookingId, booking.raw);
    } else {
        // Fallback to ID-based fetch (might fail for Custom if not handled in modal)
        await window.viewBookingDeepDive(bookingId);
    }
};





// ==========================================
// TICKET LOGIC
// ==========================================


// --- Feedback System ---
window.giveFeedback = async function (bookingId) {
    console.log("giveFeedback called for:", bookingId);
    const b = (window.allBookings || []).find(x => x.id == bookingId);
    if (!b) {
        console.error("Booking not found in allBookings");
        return;
    }

    const bookingIdEl = document.getElementById('feedbackBookingId');
    const nameEl = document.getElementById('feedbackPackageName');
    const formEl = document.getElementById('feedbackForm');

    if (!bookingIdEl || !nameEl || !formEl) {
        console.error("Feedback modal elements missing from DOM");
        alert("Feedback form is not correctly loaded. Please refresh.");
        return;
    }

    // [NEW] Check for Duplicate Feedback
    const submitBtn = document.querySelector('#feedbackModal .btn-pay-now');
    const user = Auth.getCurrentUser();

    try {
        if (submitBtn) {
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i> Checking...';
        }

        const { data: existingFeedback } = await window.supabaseClient
            .from('contact')
            .select('c_id')
            .eq('u_id', user.u_id || user.id)
            .eq('status', 'Feedback')
            .ilike('msg', `%Booking ID: ${bookingId}%`)
            .maybeSingle();

        if (existingFeedback) {
            alert("You have already submitted feedback for this booking. Thank you!");
            if (submitBtn) {
                submitBtn.disabled = true;
                submitBtn.innerHTML = 'Feedback Submitted';
            }
            return;
        }

        if (submitBtn) {
            submitBtn.disabled = false;
            submitBtn.innerHTML = 'Submit Feedback <i class="fas fa-paper-plane ms-2"></i>';
        }
    } catch (e) {
        console.error("Feedback check error", e);
    }

    bookingIdEl.value = bookingId;
    nameEl.innerText = b.name;

    // Reset form
    formEl.reset();
    resetStars();

    const modalEl = document.getElementById('feedbackModal');
    if (modalEl) {
        const modal = new bootstrap.Modal(modalEl);
        modal.show();
    } else {
        console.error("feedbackModal missing");
    }
};

function resetStars() {
    const stars = document.querySelectorAll('.star-icon');
    stars.forEach(s => {
        s.classList.remove('fas', 'text-orange');
        s.classList.add('far');
    });
    const ratingEl = document.getElementById('feedbackRating');
    if (ratingEl) ratingEl.value = '';
}

// Star Rating Interaction
document.addEventListener('click', (e) => {
    if (e.target.classList.contains('star-icon')) {
        const ratingEl = document.getElementById('feedbackRating');
        if (!ratingEl) return;

        const value = parseInt(e.target.dataset.value);
        ratingEl.value = value;
        const stars = document.querySelectorAll('.star-icon');
        stars.forEach((s, idx) => {
            if (idx < value) {
                s.classList.remove('far');
                s.classList.add('fas', 'text-orange');
            } else {
                s.classList.remove('fas', 'text-orange');
                s.classList.add('far');
            }
        });
    }
});

window.submitFeedback = async function () {
    const bookingIdEl = document.getElementById('feedbackBookingId');
    const ratingEl = document.getElementById('feedbackRating');
    const stayEl = document.getElementById('feedbackStay');
    const recommendChecked = document.querySelector('input[name="recommend"]:checked');
    const nameEl = document.getElementById('feedbackPackageName');

    if (!bookingIdEl || !ratingEl || !stayEl || !nameEl) {
        alert("Error: Feedback form elements are missing.");
        return;
    }

    const bookingId = bookingIdEl.value;
    const rating = ratingEl.value;
    const stay = stayEl.value.trim();
    const recommend = recommendChecked ? recommendChecked.value : 'Yes'; // Default if none selected
    const packageName = nameEl.innerText;

    if (!rating) {
        alert("Please provide a rating by clicking on the stars!");
        return;
    }

    const submitBtn = document.querySelector('#feedbackModal .btn-pay-now');
    const originalText = submitBtn ? submitBtn.innerHTML : "Submit Feedback";

    try {
        if (submitBtn) {
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i> Submitting...';
        }

        const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
        if (!user) {
            alert("Please login to submit feedback.");
            return;
        }

        const formattedMsg = `
            ★ Rating: ${rating}/5
            🏨 Accommodation: ${stay || 'N/A'}
            👍 Recommend: ${recommend}
            📦 Package: ${packageName}
            🆔 Booking ID: ${bookingId}
        `.trim();

        const { error } = await window.supabaseClient
            .from('contact')
            .insert([{
                u_id: user.u_id || user.id,
                sub: `Trip Feedback: ${packageName}`,
                msg: formattedMsg,
                status: 'Feedback'
            }]);

        if (error) throw error;

        alert("Thank you for your feedback! It means a lot to us.");

        const modalEl = document.getElementById('feedbackModal');
        if (modalEl) {
            const modal = bootstrap.Modal.getInstance(modalEl);
            if (modal) modal.hide();
        }

    } catch (err) {
        console.error("Feedback Error:", err);
        alert("Submission failed: " + (err.message || 'Unknown error'));
    } finally {
        if (submitBtn) {
            submitBtn.disabled = false;
            submitBtn.innerHTML = originalText;
        }
    }
};



// --- Transport Ticket Modal ---
window.viewTransportTicket = async function (bookingId) {
    const modal = new bootstrap.Modal(document.getElementById('transportTicketModal'));
    const contentBody = document.getElementById('ticket-details-body');
    const logisticsRow = document.getElementById('ticket-logistics-row');
    const genDate = document.getElementById('ticket-gen-date');
    const refEl = document.getElementById('ticket-modal-ref');
    const statusEl = document.getElementById('ticket-status');

    // Reset Content
    contentBody.innerHTML = '<div class="text-center py-5"><div class="spinner-border text-primary"></div><p class="mt-2 text-muted">Retrieving Ticket...</p></div>';
    logisticsRow.innerHTML = '';

    modal.show();

    try {
        // Fetch Transport Details
        const { data: transport, error } = await window.supabaseClient
            .from('transport')
            .select('*')
            .eq('b_id', bookingId)
            .maybeSingle();

        if (error) throw error;

        // Fetch Booking Details for Fallback
        const booking = window.allBookings.find(b => String(b.id) === String(bookingId));
        if (!booking) throw new Error("Booking not found locally");

        if (refEl) refEl.textContent = booking.ref;
        if (genDate) genDate.textContent = new Date().toLocaleString();

        // Status Badge Logic
        if (statusEl) {
            statusEl.className = 'badge bg-white text-dark fw-bold px-3 py-2 rounded-pill border';
            if (booking.status === 'Confirmed') {
                statusEl.className = 'badge bg-success-subtle text-success fw-bold px-3 py-2 rounded-pill border border-success-subtle';
                statusEl.innerHTML = '<i class="fas fa-check-circle me-1"></i> CONFIRMED';
            } else {
                statusEl.innerHTML = booking.status;
            }
        }

        if (!transport) {
            // Self Arranged or No Transport Data
            contentBody.innerHTML = `
                <div class="text-center py-4">
                    <div class="mb-3">
                        <i class="fas fa-walking fa-3x text-muted opacity-50"></i>
                    </div>
                    <h5 class="fw-bold text-dark">Self-Arranged Transport</h5>
                    <p class="text-muted small px-4">
                        This booking does not include transport services arranged by Tripzza. 
                        Please refer to your personal travel arrangements for transit details.
                    </p>
                    <div class="alert alert-light border small text-start d-inline-block mt-2">
                        <strong>Note:</strong> Your hotel and activity bookings are confirmed separately.
                    </div>
                </div>
            `;
            return;
        }

        // Render Transport Ticket
        const typeIcon = getTransportIcon(transport.transport_type);
        const depDate = new Date(transport.departure_date).toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' });
        const depTime = transport.departure_time ? transport.departure_time.slice(0, 5) : '10:00';
        const arrTime = transport.arrival_time ? transport.arrival_time.slice(0, 5) : '14:00'; // Mock if missing

        contentBody.innerHTML = `
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div class="d-flex align-items-center gap-3">
                    <div class="bg-orange-subtle p-3 rounded-circle text-orange">
                        <i class="fas ${typeIcon} fa-2x"></i>
                    </div>
                    <div>
                        <h5 class="fw-bold mb-0 text-dark">${transport.transport_name || 'Standard Transport'}</h5>
                        <small class="text-muted text-uppercase fw-bold">${transport.transport_type} • ${transport.travel_class || 'Economy'}</small>
                    </div>
                </div>
                <div class="text-end">
                    <div class="small text-muted text-uppercase fw-bold">PNR / Ticket No</div>
                    <div class="fs-5 fw-bold text-dark tracking-wide">${transport.transport_number || 'TR-' + bookingId}</div>
                </div>
            </div>

            <!-- Journey Row -->
            <div class="d-flex justify-content-between align-items-center position-relative py-3">
                <!-- Line -->
                <div class="position-absolute top-50 start-0 w-100 border-top border-2 border-dashed text-gray-300" style="z-index: 0;"></div>
                
                <!-- Origin -->
                <div class="bg-white pe-3 position-relative text-start" style="z-index: 1;">
                    <div class="display-6 fw-bold text-dark">${(transport.departure_city || 'SRC').substring(0, 3).toUpperCase()}</div>
                    <div class="small text-muted fw-bold text-uppercase">${transport.departure_city || 'Origin'}</div>
                    <div class="badge bg-light text-dark mt-2 border">${depTime}</div>
                    <div class="small text-muted mt-1">${depDate}</div>
                </div>

                <!-- Icon -->
                <div class="bg-white px-2 position-relative text-center" style="z-index: 1;">
                    <i class="fas ${typeIcon} text-orange fa-lg transform-rotate-90"></i>
                    <div class="small text-muted mt-1 fw-bold">Direct</div>
                </div>

                <!-- Destination -->
                <div class="bg-white ps-3 position-relative text-end" style="z-index: 1;">
                    <div class="display-6 fw-bold text-dark">${(transport.destination_city || 'DST').substring(0, 3).toUpperCase()}</div>
                    <div class="small text-muted fw-bold text-uppercase">${transport.destination_city || 'Destination'}</div>
                    <div class="badge bg-light text-dark mt-2 border">${arrTime}</div>
                    <div class="small text-muted mt-1">${depDate}</div> <!-- Assuming same day for simplification if arrival date missing -->
                </div>
            </div>

            <!-- Extra Details Grid -->
            <div class="row g-3 mt-4">
                 <div class="col-6 col-md-3">
                    <label class="small text-muted fw-bold text-uppercase">Seat</label>
                    <div class="fw-bold fs-5 text-dark">${transport.seat_numbers || 'Any'}</div>
                </div>
                 <div class="col-6 col-md-3">
                    <label class="small text-muted fw-bold text-uppercase">Transport Fare</label>
                    <div class="fw-bold fs-5 text-dark">₹${(transport.price || 0).toLocaleString('en-IN')}</div>
                </div>
                 <div class="col-6 col-md-3">
                    <label class="small text-muted fw-bold text-uppercase">Passengers</label>
                    <div class="fw-bold fs-5 text-dark">${booking.travelers}</div>
                </div>
                 <div class="col-6 col-md-3">
                    <label class="small text-muted fw-bold text-uppercase">Status</label>
                    <div class="fw-bold fs-5 text-success">Confirmed</div>
                </div>
            </div>
        `;

        // Logistics (Pickup/Drop) - Mock or Real if available
        if (transport.pickup_location || transport.drop_location) {
            console.log("Logistics found");
        }

        // Save current view ID for PDF download
        window.currentTicketId = bookingId;

    } catch (err) {
        console.error("Ticket View Error:", err);
        contentBody.innerHTML = `<div class="alert alert-danger">Failed to load ticket details: ${err.message}</div>`;
    }
};

window.downloadTicketPDF = function () {
    // 1. Check if we have content
    const element = document.getElementById('ticket-content');
    if (!element) return;

    // 2. Use html2pdf (Needs library) or print
    // Since we don't have html2pdf loaded in head, we'll try window.print() approach specialized or warn.
    // Ideally, we redirect to boardingPass.html which handles print better.

    // For now, let's just create a print-friendly window or use the browser print on a new tab
    if (window.currentTicketId) {
        window.open(`../pages/boardingPass.html?bookingId=${window.currentTicketId}&auto=true`, '_blank');
    } else {
        alert("Please load a ticket first.");
    }
};

function getTransportIcon(type) {
    if (!type) return 'fa-plane';
    const t = type.toLowerCase();
    if (t.includes('bus')) return 'fa-bus';
    if (t.includes('train') || t.includes('rail')) return 'fa-train';
    if (t.includes('car') || t.includes('taxi')) return 'fa-car';
    return 'fa-plane';
}
