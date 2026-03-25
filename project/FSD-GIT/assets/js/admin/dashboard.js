
document.addEventListener('DOMContentLoaded', () => {
    // Auth Check
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || user.role !== 'admin') {
        window.location.href = '../../pages/login.html';
        return;
    }

    loadDashboardStats();
});

async function loadDashboardStats() {
    try {
        // 1. Total Users
        const { count: usersCount, error: uError } = await window.supabaseClient
            .from('user')
            .select('*', { count: 'exact', head: true });

        if (uError) throw uError;
        document.getElementById('statUsers').innerText = usersCount || 0;

        // 2. Total Bookings (Fetch from 'booking' table)
        const { count: bookingsCount, error: bError } = await window.supabaseClient
            .from('booking')
            .select('*', { count: 'exact', head: true });

        if (bError) throw bError;
        document.getElementById('statBookings').innerText = bookingsCount || 0;

        // 3. Total Revenue (Fetch from 'payments_transactions' where Success)
        const { data: payments, error: pError } = await window.supabaseClient
            .from('payments_transactions')
            .select('amount, booking_type')
            .in('status', ['Success', 'Completed']);

        if (pError) throw pError;

        const totalRevenue = (payments || [])
            .filter(p => (p.booking_type || '').toLowerCase() !== 'service')
            .reduce((sum, p) => sum + (parseFloat(p.amount) || 0), 0);
        document.getElementById('statRevenue').innerText = '₹' + totalRevenue.toLocaleString('en-IN');

        // 4. Fetch Recent Transactions
        const { data: recent, error: rError } = await window.supabaseClient
            .from('payments_transactions')
            .select('*, user:u_id(fullname:full_name)')
            .order('created_at', { ascending: false })
            .limit(5);

        if (!rError && recent) {
            const listContainer = document.getElementById('recentTransactionsList');
            if (listContainer) {
                if (recent.length === 0) {
                    listContainer.innerHTML = '<div class="p-4 text-center text-muted small">No recent activity detected.</div>';
                } else {
                    listContainer.innerHTML = recent.map(t => {
                        const statusClass = (t.status === 'Success' || t.status === 'Completed') ? 'text-success' : (t.status === 'Failed' ? 'text-danger' : 'text-warning');
                        return `
                            <div class="list-group-item border-0 p-3 px-4 shadow-sm-hover mb-1">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="rounded-circle bg-light d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                                            <i class="fas fa-user text-muted small"></i>
                                        </div>
                                        <div>
                                            <h6 class="mb-0 fw-bold small">${t.user?.fullname || 'Guest'}</h6>
                                            <small class="text-muted" style="font-size: 0.7rem;">${new Date(t.created_at).toLocaleDateString('en-IN', { day: '2-digit', month: 'short' })}</small>
                                        </div>
                                    </div>
                                    <div class="text-end">
                                        <div class="fw-bold small">₹${parseFloat(t.amount).toLocaleString('en-IN')}</div>
                                        <div class="small ${statusClass}" style="font-size: 0.7rem;">● ${t.status}</div>
                                    </div>
                                </div>
                            </div>
                        `;
                    }).join('');
                }
            }
        }

        // Update Sync Time
        const syncElem = document.getElementById('lastSyncTime');
        if (syncElem) syncElem.innerText = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });

    } catch (err) {
        console.error("Dashboard Stats Error:", err);
    }
}


