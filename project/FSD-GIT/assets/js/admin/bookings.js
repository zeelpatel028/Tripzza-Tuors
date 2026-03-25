let allBookings = [];
let currentPage = 1;
const itemsPerPage = 10;

document.addEventListener('DOMContentLoaded', () => {
    // Auth Check
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || user.role !== 'admin') {
        window.location.href = '../../pages/login.html';
        return;
    }
    fetchBookings();
});

async function fetchBookings() {
    const status = document.getElementById('statusFilter')?.value || 'All';
    const search = document.getElementById('searchInput')?.value.toLowerCase() || '';
    const tbody = document.getElementById('bookingsTableBody');

    if (tbody) tbody.innerHTML = '<tr><td colspan="9" class="text-center py-4"><span class="spinner-border text-primary"></span></td></tr>';

    try {
        // 1. Fetch Bookings with Joins
        let query = window.supabaseClient
            .from('booking')
            .select(`
                *,
                user:u_id (fullName:full_name, email),
                package:p_id (p_name),
                custom_package:cp_id (package_name),
                hotel:h_id (hotel_name)
            `)
            .order('created_at', { ascending: false });

        if (status !== 'All') {
            query = query.eq('booking_status', status);
        }

        const { data: bookingsData, error: bError } = await query;
        if (bError) throw bError;

        // 2. Fetch Transport Modes in parallel (mapping booking_id to transport type)
        const bookingIds = (bookingsData || []).map(b => b.b_id);
        let transportMap = {};

        if (bookingIds.length > 0) {
            const { data: transports } = await window.supabaseClient
                .from('transport')
                .select('b_id, transport_type')
                .in('b_id', bookingIds);

            if (transports) {
                transports.forEach(t => {
                    transportMap[t.b_id] = t.transport_type; // 'Flight', 'Train', 'Bus'
                });
            }
        }

        // 3. Process & Sort Local Data
        allBookings = (bookingsData || []).map(b => ({
            ...b,
            user: b.user || { fullName: 'Guest', email: '-' },
            package: b.package ? { p_name: b.package.p_name } : (b.custom_package ? { p_name: b.custom_package.package_name } : { p_name: 'Custom Request' }),
            hotel: b.hotel || { hotel_name: 'Not Assigned' },
            transportMode: transportMap[b.b_id] || b.transport_type || 'Not Assigned'
        }));

        renderTable();

    } catch (err) {
        console.error("Fetch error:", err);
        if (tbody) tbody.innerHTML = '<tr><td colspan="9" class="text-center text-danger">Error loading bookings: ' + err.message + '</td></tr>';
    }
}

function renderTable() {
    const tbody = document.getElementById('bookingsTableBody');
    if (!tbody) return;

    const start = (currentPage - 1) * itemsPerPage;
    const end = start + itemsPerPage;
    const items = allBookings.slice(start, end);

    // Update stats
    const totalVolume = allBookings.reduce((sum, b) => sum + (b.total_amount || 0), 0);
    const volumeEl = document.getElementById('totalVolumeDisplay');
    if (volumeEl) volumeEl.innerText = `₹${totalVolume.toLocaleString('en-IN')}`;

    if (items.length === 0) {
        tbody.innerHTML = '<tr><td colspan="9" class="text-center py-5 text-muted"><i class="fas fa-folder-open fa-3x mb-3 d-block opacity-25"></i> No bookings found matching your criteria.</td></tr>';
        return;
    }

    tbody.innerHTML = items.map(b => {
        // Booking Status Badges
        let bStatusClass = 'badge-black';
        if (b.booking_status === 'Confirmed') bStatusClass = 'badge-success-alt';
        else if (b.booking_status === 'Pending') bStatusClass = 'badge-orange';
        else if (b.booking_status === 'Cancelled') bStatusClass = 'badge-danger-alt';

        // Payment Status Badges
        let pStatusClass = 'badge-black';
        if (b.payment_status === 'Success' || b.payment_status === 'Paid') pStatusClass = 'badge-success-alt';
        else if (b.payment_status === 'Pending') pStatusClass = 'badge-orange';

        return `
            <tr>
                <td><small class="fw-bold text-dark">#${b.b_id}</small></td>
                <td><div class="fw-bold text-dark small">${b.user.fullName}</div></td>
                <td><span class="text-dark fw-medium small">${b.package.p_name}</span></td>
                <td><span class="text-muted small">${b.hotel.hotel_name}</span></td>
                <td>
                    <span class="badge ${b.transportMode === 'Flight' ? 'bg-primary' : b.transportMode === 'Train' ? 'bg-info text-white' : b.transportMode === 'Bus' ? 'bg-dark' : b.transportMode === 'Self Arranged' ? 'bg-success text-white' : 'bg-light text-muted border'}">
                        <i class="fas ${b.transportMode === 'Flight' ? 'fa-plane' : b.transportMode === 'Train' ? 'fa-train' : b.transportMode === 'Bus' ? 'fa-bus' : b.transportMode === 'Self Arranged' ? 'fa-user-check' : 'fa-clock'} me-1"></i>
                        ${b.transportMode}
                    </span>
                </td>
                <td><small class="text-muted"><i class="far fa-calendar-alt me-1"></i> ${b.s_date ? new Date(b.s_date).toLocaleDateString('en-IN', { day: '2-digit', month: 'short' }) : '-'}</small></td>
                <td><div class="fw-bold text-dark">₹${(b.total_amount || 0).toLocaleString('en-IN')}</div></td>
                <td><span class="badge bg-light text-dark border">${b.num_of_person || 0} Travelers</span></td>
                <td><span class="badge ${bStatusClass}">${b.booking_status || 'Pending'}</span></td>
                <td><span class="badge ${pStatusClass}">${b.payment_status || 'Pending'}</span></td>
                <td class="text-end">
                    <div class="d-flex gap-2 justify-content-end">
                        <button class="btn-action btn-view" onclick="viewDetails(${b.b_id})" title="View Details">
                            <i class="fas fa-info-circle"></i> Details
                        </button>
                        ${b.booking_status === 'Pending' ? `
                            <button class="btn-action btn-confirm" onclick="updateStatus(${b.b_id}, 'Confirmed')" title="Confirm">
                                <i class="fas fa-check"></i>
                            </button>
                            <button class="btn-action btn-cancel" onclick="updateStatus(${b.b_id}, 'Cancelled')" title="Reject">
                                <i class="fas fa-times"></i>
                            </button>
                        ` : ''}
                    </div>
                </td>
            </tr>
        `;
    }).join('');

    // Update page number
    const pageEl = document.getElementById('currentPage');
    if (pageEl) pageEl.innerText = currentPage;
}

async function updateStatus(id, newStatus) {
    if (!confirm(`Are you sure you want to mark this booking as ${newStatus}?`)) return;

    try {
        const { error } = await window.supabaseClient
            .from('booking') // Changed from package_booking
            .update({ booking_status: newStatus })
            .eq('b_id', id);

        if (error) throw error;

        // Update local data
        const booking = allBookings.find(b => b.b_id === id);
        if (booking) booking.booking_status = newStatus;
        renderTable();

    } catch (err) {
        alert("Update failed: " + err.message);
    }
}


async function viewDetails(id) {
    const booking = allBookings.find(b => b.b_id === id);
    if (!booking) return;

    // Call the shared deep-dive modal controller
    window.viewBookingDeepDive(id, booking);
}

function nextPage() {
    if ((currentPage * itemsPerPage) < allBookings.length) {
        currentPage++;
        renderTable();
    }
}

function prevPage() {
    if (currentPage > 1) {
        currentPage--;
        renderTable();
    }
}


