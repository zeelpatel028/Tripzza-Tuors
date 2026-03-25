// transactions.js - Logic for Transaction History

document.addEventListener('DOMContentLoaded', () => {
    checkAdmin();
    loadTransactions();
});

// Admin Check
function checkAdmin() {
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || user.role !== 'admin') {
        window.location.href = '../../pages/login.html';
    }
}

// Load Transactions
async function loadTransactions() {
    const tbody = document.getElementById('transactionsTableBody');
    if (tbody) tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4"><span class="spinner-border text-primary spinner-border-sm me-2"></span>Loading transactions...</td></tr>';

    try {
        // 1. Fetch Payments with User Join
        const { data: payments, error: paymentError } = await window.supabaseClient
            .from('payments_transactions')
            .select(`
                *,
                user:u_id (fullName:full_name, email)
            `)
            .order('created_at', { ascending: false });

        if (paymentError) throw paymentError;

        if (!payments || payments.length === 0) {
            if (tbody) tbody.innerHTML = '<tr><td colspan="6" class="text-center py-5 text-muted italic">No transaction records found in the ledger.</td></tr>';
            return;
        }

        // 2. Render
        if (tbody) {
            tbody.innerHTML = payments.map(t => {
                let badgeClass = 'badge-orange'; // Default
                if (t.status === 'Success' || t.status === 'Completed') badgeClass = 'badge-success-alt text-success';
                else if (t.status === 'Failed') badgeClass = 'bg-danger-subtle text-danger';
                else if (t.status === 'Pending') badgeClass = 'bg-warning-subtle text-warning-emphasis';

                const userData = t.user || { fullName: 'Guest', email: '-' };

                return `
                <tr>
                    <td class="ps-4">${new Date(t.created_at).toLocaleDateString('en-IN', { day: '2-digit', month: 'short', year: 'numeric' })}</td>
                    <td><small class="text-muted fw-bold">#${t.transaction_id || t.payment_id}</small></td>
                    <td>
                        <div class="fw-bold text-dark">${userData.fullName}</div>
                        <small class="text-muted">${userData.email}</small>
                    </td>
                    <td class="fw-bold text-dark">₹${parseFloat(t.amount).toLocaleString('en-IN')}</td>
                    <td>
                        <span class="small border px-2 py-1 rounded bg-light">${t.payment_method}</span>
                    </td>
                    <td class="pe-4">
                        <span class="badge ${badgeClass} border-0 px-3 py-2">${t.status}</span>
                    </td>
                </tr>
                `;
            }).join('');
        }

    } catch (err) {
        console.error("Error loading transactions:", err);
        if (tbody) tbody.innerHTML = '<tr><td colspan="6" class="text-center text-danger py-4">Failed to load transactions: ' + err.message + '</td></tr>';
    }
}


