
document.addEventListener('DOMContentLoaded', function () {
    // Check if user is admin
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || user.role !== 'admin') {
        window.location.href = '../../index.html';
        return;
    }

    fetchAnalyticsData();
});

async function fetchAnalyticsData() {
    const dailyBody = document.getElementById('dailyTableBody');
    const weeklyBody = document.getElementById('weeklyTableBody');
    const monthlyBody = document.getElementById('monthlyTableBody');
    const yearlyBody = document.getElementById('yearlyTableBody');

    // Loading State
    dailyBody.innerHTML = '<tr><td colspan="4" class="text-center">Loading...</td></tr>';
    weeklyBody.innerHTML = '<tr><td colspan="4" class="text-center">Loading...</td></tr>';
    if (monthlyBody) monthlyBody.innerHTML = '<tr><td colspan="4" class="text-center">Loading...</td></tr>';
    yearlyBody.innerHTML = '<tr><td colspan="4" class="text-center">Loading...</td></tr>';

    try {
        const { data: payments, error } = await window.supabaseClient
            .from('payments_transactions')
            .select('created_at, amount, status, booking_type')
            .in('status', ['Success', 'Completed']);

        if (error) throw error;

        // Data Structure
        const dailyData = {};
        const weeklyData = {};
        const monthlyData = {};
        const yearlyData = {};

        if (payments && payments.length > 0) {
            payments.forEach(payment => {
                const type = (payment.booking_type || 'Package').toLowerCase();
                if (type === 'service') return; // Skip service revenue

                const dateObj = new Date(payment.created_at);
                if (isNaN(dateObj.getTime())) return;
                const amount = parseFloat(payment.amount) || 0;

                const updateData = (target, key) => {
                    if (!target[key]) target[key] = { revenue: 0, count: 0, packageRev: 0 };
                    target[key].revenue += amount;
                    target[key].count += 1;
                    target[key].packageRev += amount;
                };

                // 1. Daily
                updateData(dailyData, dateObj.toISOString().split('T')[0]);

                // 2. Weekly
                const year = dateObj.getFullYear();
                updateData(weeklyData, `${year}-W${getWeekNumber(dateObj)}`);

                // 3. Monthly
                updateData(monthlyData, `${year}-${String(dateObj.getMonth() + 1).padStart(2, '0')}`);

                // 4. Yearly
                updateData(yearlyData, `${year}`);
            });

            // Calculate Global Stats
            let totalRev = 0, totalPkg = 0, totalCount = 0;
            payments.forEach(p => {
                if ((p.booking_type || '').toLowerCase() === 'service') return;
                const amt = parseFloat(p.amount) || 0;
                totalRev += amt;
                totalCount++;
                totalPkg += amt;
            });

            document.getElementById('statTotalRev').innerText = `₹${totalRev.toLocaleString('en-IN')}`;
            document.getElementById('statPkgRev').innerText = `₹${totalPkg.toLocaleString('en-IN')}`;
            const avg = totalCount > 0 ? (totalRev / totalCount) : 0;
            const statAvgVal = document.getElementById('statAvgVal');
            if (statAvgVal) statAvgVal.innerText = `₹${Math.round(avg).toLocaleString('en-IN')}`;

            // Helper to render rows
            const renderRows = (dataObj, bodyElem) => {
                if (!bodyElem) return;
                const sortedKeys = Object.keys(dataObj).sort().reverse(); // Newest first
                if (sortedKeys.length === 0) {
                    bodyElem.innerHTML = '<tr><td colspan="4" class="text-center py-4 text-muted small italic">No successful transactions recorded for this period.</td></tr>';
                    return;
                }
                bodyElem.innerHTML = sortedKeys.map(key => `
                <tr>
                    <td class="ps-4 fw-bold text-dark">${key}</td>
                    <td><span class="fw-bold">${dataObj[key].count}</span> <small class="text-muted">Bookings</small></td>
                    <td class="pe-4 text-end">
                        <div class="fs-5 fw-black text-success">₹${dataObj[key].revenue.toLocaleString('en-IN')}</div>
                    </td>
                </tr>
            `).join('');
            };

            renderRows(dailyData, dailyBody);
            renderRows(weeklyData, weeklyBody);
            renderRows(monthlyData, monthlyBody);
            renderRows(yearlyData, yearlyBody);
        } else {
            // No payments at all
            const emptyMsg = '<tr><td colspan="4" class="text-center py-5 text-muted">No successful transaction history found.</td></tr>';
            dailyBody.innerHTML = emptyMsg;
            weeklyBody.innerHTML = emptyMsg;
            if (monthlyBody) monthlyBody.innerHTML = emptyMsg;
            yearlyBody.innerHTML = emptyMsg;
        }
    } catch (error) {
        console.error('Error fetching analytics:', error);
        const errorMsg = `<tr><td colspan="4" class="text-center text-danger py-4">Error loading data: ${error.message}</td></tr>`;
        dailyBody.innerHTML = errorMsg;
        weeklyBody.innerHTML = errorMsg;
        if (monthlyBody) monthlyBody.innerHTML = errorMsg;
        yearlyBody.innerHTML = errorMsg;
    }
}

// Helper for Week Number
function getWeekNumber(d) {
    d = new Date(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()));
    d.setUTCDate(d.getUTCDate() + 4 - (d.getUTCDay() || 7));
    var yearStart = new Date(Date.UTC(d.getUTCFullYear(), 0, 1));
    var weekNo = Math.ceil((((d - yearStart) / 86400000) + 1) / 7);
    return weekNo;
}


