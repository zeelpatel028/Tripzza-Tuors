// --- PDF Download Handler ---
window.downloadBoardingPass = function (shouldClose = false) {
    const element = document.getElementById('boardingPassContainer');
    const opt = {
        margin: 10,
        filename: 'Tripzza-BoardingPass.pdf',
        image: { type: 'jpeg', quality: 0.98 },
        html2canvas: { scale: 2, useCORS: true },
        jsPDF: { unit: 'mm', format: 'a4', orientation: 'landscape' }
    };

    // Check if html2pdf is loaded
    if (typeof html2pdf !== 'undefined') {
        const btn = document.getElementById('btn-download');
        if (btn) {
            var originalText = btn.innerHTML;
            btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i> Generating...';
            btn.disabled = true;
        }

        // Show Full Screen Loader if auto-download
        if (shouldClose) {
            const loader = document.createElement('div');
            loader.id = 'pdf-loader';
            loader.style.position = 'fixed';
            loader.style.top = '0';
            loader.style.left = '0';
            loader.style.width = '100%';
            loader.style.height = '100%';
            loader.style.backgroundColor = '#ffffff';
            loader.style.zIndex = '9999';
            loader.style.display = 'flex';
            loader.style.flexDirection = 'column';
            loader.style.alignItems = 'center';
            loader.style.justifyContent = 'center';
            loader.innerHTML = `
                <div class="spinner-border text-orange mb-3" role="status" style="width: 3rem; height: 3rem;"></div>
                <h5 class="fw-bold text-dark">Preparing your ticket...</h5>
                <p class="text-muted small">This window will close automatically.</p>
            `;
            document.body.appendChild(loader);
        }

        html2pdf().set(opt).from(element).save().then(() => {
            if (btn) {
                btn.innerHTML = originalText;
                btn.disabled = false;
            }
            if (shouldClose) {
                // Close the tab after a slight delay to ensure download starts
                setTimeout(() => window.close(), 2000);
            } else {
                // Remove loader if manual download
                const loader = document.getElementById('pdf-loader');
                if (loader) loader.remove();
            }
        }).catch(err => {
            console.error("PDF Gen Error:", err);
            alert("Error generating PDF. Switched to print mode.");
            window.print();
            if (btn) {
                btn.innerHTML = originalText;
                btn.disabled = false;
            }
            const loader = document.getElementById('pdf-loader');
            if (loader) loader.remove();
        });
    } else {
        window.print();
    }
};

document.addEventListener('DOMContentLoaded', async () => {
    // Attach listener to new button if exists (or replace onclick in HTML)
    const btn = document.querySelector('button[onclick="window.print()"]');
    if (btn) {
        btn.id = 'btn-download';
        btn.setAttribute('onclick', 'window.downloadBoardingPass()');
    }

    const urlParams = new URLSearchParams(window.location.search);
    const bookingId = urlParams.get('bookingId');
    const isAuto = urlParams.get('auto') === 'true'; // Check for auto download

    if (isAuto) {
        // Hide controls/navbar for cleaner experience if desired, or just notify
        document.body.classList.add('auto-download-mode');
        const nav = document.querySelector('nav');
        if (nav) nav.style.display = 'none';

        const controls = document.querySelector('.d-flex.justify-content-center.gap-3.mb-5.no-print');
        if (controls) controls.style.display = 'none';
    }
    // ... rest of init code ...
    // const urlParams = new URLSearchParams(window.location.search); // REMOVED: Already declared above
    // const bookingId = urlParams.get('bookingId'); // REMOVED: Already declared above

    // Auto Download Trigger
    if (isAuto && bookingId) {
        // Wait for a moment for content to render (images, QR)
        // A better way is to wait for the main logic to finish, but for now a timeout is simple
        // The main logic is async, so we should hook into it.
        // Let's modify the main logic to return a promise or emit an event.
        // OR, just set a generous timeout since the fetch is fast.
        setTimeout(() => {
            // Check if content loaded (e.g. name is not empty)
            window.downloadBoardingPass(true); // true = close after
        }, 1500);
    }

    const container = document.getElementById('boardingPassContainer');

    if (!bookingId) {
        container.innerHTML = `<div class="alert alert-danger shadow-sm rounded-4 p-4 text-center">
            <i class="fas fa-exclamation-circle fa-2x mb-3 text-danger"></i>
            <h5 class="fw-bold">Booking ID Missing</h5>
            <p class="mb-0">Please access this page from your booking history.</p>
        </div>`;
        return;
    }

    try {
        // 1. Fetch Full Booking Data
        // Use .or() to search for the ID in both b_id and cp_id columns
        const { data: booking, error } = await window.supabaseClient
            .from('booking')
            .select(`
                *,
                user (*),
                package_details (*),
                travelers (*),
                transport (*)
            `)
            .or(`b_id.eq.${bookingId},cp_id.eq.${bookingId}`)
            .maybeSingle();

        if (error) {
            console.error("Boarding Pass Fetch Error:", error);
            if (window.handleSupabaseError) window.handleSupabaseError(error, 'boardingPass/fetchBooking');

            container.innerHTML = `<div class="alert alert-danger shadow-sm rounded-4 p-4 text-center">
                <i class="fas fa-wifi fa-2x mb-3 text-danger"></i>
                <h5 class="fw-bold">Connection Error</h5>
                <p class="mb-2">Unable to load your boarding pass details.</p>
                <button class="btn btn-sm btn-outline-danger" onclick="location.reload()">Retry</button>
            </div>`;
            return;
        }

        if (!booking) throw new Error('Booking not found');

        // 2. Process Data & City Mapping
        const userCity = booking.user?.city || '';
        const packageCity = booking.package_details?.p_city || '';

        // [MODIFIED] Handle both array (has-many) and object (one-to-one) joins
        let transportRaw = booking.transport;
        if (Array.isArray(transportRaw)) {
            transportRaw = transportRaw.length > 0 ? transportRaw[0] : null;
        }

        // [NEW] Fallback: If join missed it, try a direct fetch
        if (!transportRaw) {
            const { data: directTrans } = await window.supabaseClient
                .from('transport')
                .select('*')
                .eq('b_id', booking.b_id)
                .maybeSingle();
            if (directTrans) transportRaw = directTrans;
        }

        const transport = transportRaw;

        // Determine proper Source (From)
        const fromCity = (transport?.departure_city && transport.departure_city !== 'User Origin')
            ? transport.departure_city
            : (userCity || 'Origin');

        // Determine proper Destination (To)
        const toCity = transport?.destination_city
            || packageCity
            || booking.package_name
            || 'Destination';

        let isSelfArranged = false;

        // Default Data
        const flightData = {
            mode: 'FLIGHT',
            provider: 'Tripzza Air',
            number: `TR-${booking.b_id}`,
            class: 'Economy',
            seat: 'ANY',
            depDate: formatDate(booking.s_date),
            depTime: '10:00',
            arrTime: '14:00',
            fromCity: fromCity,
            fromCode: fromCity.substring(0, 3).toUpperCase(),
            toCity: toCity,
            toCode: toCity.substring(0, 3).toUpperCase(),
            gate: 'A1'
        };

        if (transport) {
            flightData.mode = transport.transport_type || 'FLIGHT';
            flightData.provider = transport.transport_name || 'Tripzza Air';
            flightData.number = transport.transport_number || `TR-${booking.b_id}`;
            flightData.class = transport.travel_class || 'Economy';
            flightData.seat = transport.seat_numbers || 'ANY';
            flightData.description = transport.transport_description || '';
            flightData.price = transport.price || 0;

            if (transport.departure_date) flightData.depDate = formatDate(transport.departure_date);
            if (transport.departure_time) flightData.depTime = transport.departure_time.slice(0, 5);
            if (transport.arrival_time) flightData.arrTime = transport.arrival_time.slice(0, 5);
        } else {
            isSelfArranged = true;
            flightData.provider = "Self Arranged";
            flightData.number = "N/A";
            flightData.class = "Standard";
            flightData.gate = "-";
        }

        // 3. Generate HTML for EACH Traveler
        let html = '';
        const travelers = booking.travelers && booking.travelers.length > 0
            ? booking.travelers
            : [{ full_name: 'Guest Traveler', age: 'Adult' }];

        container.innerHTML = ''; // Clear loading

        travelers.forEach((traveler, index) => {
            const seatNum = isSelfArranged ? '-' : (flightData.seat !== 'ANY' ? flightData.seat : 'TBD');
            const gateNum = isSelfArranged ? '-' : `B${(index % 5) + 1}`;

            // Create Component
            const card = document.createElement('div');
            card.className = 'boarding-pass-card';
            card.innerHTML = `
                <!-- LEFT STRIP -->
                <div class="pass-strip">
                    <span>${flightData.mode.toUpperCase() === 'FLIGHT' ? 'BOARDING PASS' : 'TRAVEL PASS'}</span>
                </div>

                <!-- MAIN SECTION -->
                <div class="pass-main">
                    <!-- Header -->
                    <div class="pass-header">
                        <div class="airline-logo">
                            <i class="fas fa-${getIcon(flightData.mode)}"></i>
                            <span class="brand">${flightData.provider}</span>
                        </div>
                        <div class="class-badge">${flightData.class}</div>
                    </div>

                    <!-- Body -->
                    <div class="pass-details">
                        <!-- Route -->
                        <div class="route-visual">
                            <div class="city-group">
                                <div class="city-code">${flightData.fromCode}</div>
                                <div class="city-name">${flightData.fromCity}</div>
                            </div>
                            
                            <div class="flight-path">
                                <i class="fas fa-${getIcon(flightData.mode)} flight-icon"></i>
                            </div>

                            <div class="city-group end">
                                <div class="city-code">${flightData.toCode}</div>
                                <div class="city-name">${flightData.toCity}</div>
                            </div>
                        </div>

                        <div class="info-grid">
                            <div class="info-item">
                                <label>Passenger</label>
                                <span>${traveler.full_name}</span>
                            </div>
                            <div class="info-item">
                                <label>Date</label>
                                <span>${flightData.depDate}</span>
                            </div>
                            <div class="info-item">
                                <label>Time</label>
                                <span>${flightData.depTime}</span>
                            </div>
                            <div class="info-item">
                                <label>Fare</label>
                                <span>₹${(flightData.price || 0).toLocaleString('en-IN')}</span>
                            </div>
                            <div class="info-item">
                                <label>${flightData.mode.toUpperCase() === 'FLIGHT' ? 'Flight' : 'Vehicle'} No</label>
                                <span>${flightData.number}</span>
                            </div>
                             <div class="info-item highlight">
                                <label>Seat</label>
                                <span>${seatNum}</span>
                            </div>
                            ${flightData.description ? `
                            <div class="info-item">
                                <label>Detail</label>
                                <span>${flightData.description}</span>
                            </div>
                            ` : ''}
                        </div>
                    </div>

                    <!-- Footer Barcode -->
                    <div class="pass-footer">
                        <div class="barcode-visual"></div>
                    </div>
                </div>

                <!-- STUB (Right Side) -->
                <div class="pass-stub">
                    <div>
                        <div class="stub-header">${flightData.mode.toUpperCase() === 'FLIGHT' ? 'BOARDING PASS' : 'TICKET'}</div>
                        
                        <div class="stub-body">
                             <div class="info-item">
                                <label>PASSENGER</label>
                                <span class="text-truncate d-block" style="max-width: 200px;">${traveler.full_name}</span>
                            </div>
                             <div class="info-item">
                                <label>FROM</label>
                                <span>${(transport?.departure_city || fromCity).substring(0, 3).toUpperCase()}</span>
                            </div>
                             <div class="info-item">
                                <label>TO</label>
                                <span>${(transport?.destination_city || toCity).substring(0, 3).toUpperCase()}</span>
                            </div>
                            <div class="info-item">
                                <label>DATE</label>
                                <span>${flightData.depDate}</span>
                            </div>
                             <div class="info-item">
                                <label>${flightData.mode.toUpperCase() === 'FLIGHT' ? 'FLIGHT' : 'NO'}</label>
                                <span>${flightData.number}</span>
                            </div>
                             <div class="info-item">
                                <label>SEAT</label>
                                <span class="fw-bold text-orange">${seatNum}</span>
                            </div>
                             <div class="info-item">
                                <label>FARE</label>
                                <span class="fw-bold">₹${(flightData.price || 0).toLocaleString('en-IN')}</span>
                            </div>
                        </div>
                    </div>

                    <div class="stub-footer" style="justify-content: flex-end;">
                        <div class="price-tag">
                            <div class="price-label">TOTAL FARE</div>
                            <div class="price-value">₹${(booking.final_amount || booking.total_amount || 0).toLocaleString('en-IN')}</div>
                        </div>
                    </div>
                </div>
            `;

            container.appendChild(card);
        });


    } catch (err) {
        window.handleSupabaseError(err, 'Boarding Pass Generation');
        container.innerHTML = `<div class="alert alert-danger">Application Error: ${err.message}</div>`;
    }
});

// Helper: Format Date
function formatDate(dateString) {
    if (!dateString) return 'TBD';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-GB', {
        day: '2-digit',
        month: 'short',
        year: 'numeric'
    }).toUpperCase();
}

// Helper: Icons
function getIcon(type) {
    if (!type) return 'plane';
    const t = type.toLowerCase();
    if (t.includes('bus')) return 'bus';
    if (t.includes('train')) return 'train';
    return 'plane';
}
