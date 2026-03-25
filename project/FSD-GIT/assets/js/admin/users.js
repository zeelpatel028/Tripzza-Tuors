
// users.js - Admin Logic for User Management
let allUsers = [];

document.addEventListener('DOMContentLoaded', () => {
    checkAdmin();
    loadUsers();
});

// Admin Check
function checkAdmin() {
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || (user.role !== 'admin' && user.type !== 'admin')) {
        alert("Access Denied");
        window.location.href = '../../index.html';
    }
}

// Fetch and Render Users
async function loadUsers() {
    const tbody = document.getElementById('usersTableBody');
    if (!tbody) return;

    try {
        console.log("Fetching users...");
        const { data, error } = await window.supabaseClient
            .from('user')
            .select('*')
            .order('u_id', { ascending: false });

        if (error) throw error;

        allUsers = data || [];

        if (allUsers.length === 0) {
            tbody.innerHTML = '<tr><td colspan="6" class="text-center py-5">No users found.</td></tr>';
            return;
        }

        updateStats(allUsers);
        renderTable(allUsers);

    } catch (err) {
        console.error("Error loading users:", err);
        tbody.innerHTML = `<tr><td colspan="6" class="text-center text-danger py-5">
            <h6 class="fw-bold">Failed to load users</h6>
            <p class="small mb-0">${err.message}</p>
        </td></tr>`;
    }
}

function updateStats(users) {
    const totalUsers = users.length;
    const adminCount = users.filter(u => u.role === 'admin' || u.type === 'admin').length;

    // New users in last 30 days
    const thirtyDaysAgo = new Date();
    thirtyDaysAgo.setDate(thirtyDaysAgo.getDate() - 30);
    const newUsers = users.filter(u => {
        const joinDate = u.created_at || u.add_time;
        return joinDate && new Date(joinDate) > thirtyDaysAgo;
    }).length;

    // Unique cities
    const cities = [...new Set(users.map(u => u.city).filter(c => c))].length;

    document.getElementById('statTotalUsers').innerText = totalUsers;
    document.getElementById('statNewUsers').innerText = newUsers;
    document.getElementById('statAdmins').innerText = adminCount;
    document.getElementById('statCities').innerText = cities;
}

function renderTable(users) {
    const tbody = document.getElementById('usersTableBody');
    if (users.length === 0) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center py-4 text-muted">No users matching your search.</td></tr>';
        return;
    }

    tbody.innerHTML = users.map(u => {
        // Fallbacks for column names
        const name = u.full_name || u.fullName || u.fullname || u.username || 'Guest';
        const email = u.email || '-';
        const phone = u.phone || u.phone_no || u.phoneNo || u.phoneno || u.contact || '-';
        const city = u.city || u.location || '-';
        const joinDate = u.created_at || u.add_time || null;
        const status = u.status || 'Active';
        const uid = u.u_id || u.id;

        const init = name.charAt(0).toUpperCase();
        const colors = ['#2276E3', '#0B2149', '#FF6700', '#10b981', '#8b5cf6'];
        const avatarColor = colors[Math.abs(uid.charCodeAt(0)) % colors.length];

        return `
        <tr>
            <td class="ps-4">
                <div class="d-flex align-items-center">
                    <div class="user-avatar text-white me-3" style="background-color: ${avatarColor};">
                        ${init}
                    </div>
                    <div>
                        <div class="fw-bold text-dark mb-0">${name}</div>
                        <div class="text-muted small">UID: #${uid.substring(0, 8)}</div>
                    </div>
                </div>
            </td>
            <td>
                <div class="fw-semibold text-dark small">${email}</div>
                <div class="text-muted x-small mt-1"><i class="fas fa-phone-alt me-1"></i> ${phone}</div>
            </td>
            <td>
                <span class="text-muted small"><i class="fas fa-map-marker-alt me-1 text-primary"></i> ${city}</span>
            </td>
            <td>
                <span class="user-status-active">${status}</span>
            </td>
            <td>
                <div class="text-dark small">${joinDate ? new Date(joinDate).toLocaleDateString() : '-'}</div>
                <div class="text-muted x-small">${joinDate ? new Date(joinDate).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }) : ''}</div>
            </td>
            <td class="text-end pe-4">
                <div class="d-flex justify-content-end gap-2">
                    <button class="btn-message-pill" onclick="openNotificationModal('${uid}', '${name.replace(/'/g, "\\'")}')">
                        <i class="fas fa-envelope"></i> <span>Message</span>
                    </button>
                    <button class="btn btn-outline-danger rounded-circle p-0 d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;" onclick="deleteUser('${uid}')">
                        <i class="fas fa-trash-alt" style="font-size: 0.8rem;"></i>
                    </button>
                </div>
            </td>
        </tr>
        `;
    }).join('');
}

window.filterUsers = function () {
    const query = document.getElementById('userSearch').value.toLowerCase();
    const filtered = allUsers.filter(u => {
        const name = (u.full_name || u.fullName || u.fullname || u.username || '').toLowerCase();
        const email = (u.email || '').toLowerCase();
        const uid = (u.u_id || u.id || '').toLowerCase();
        return name.includes(query) || email.includes(query) || uid.includes(query);
    });
    renderTable(filtered);
};

// Delete User
window.deleteUser = async function (id) {
    if (!confirm("Are you sure you want to delete this user? This action cannot be undone.")) return;

    try {
        const { error } = await window.supabaseClient
            .from('user')
            .delete()
            .eq('u_id', id);

        if (error) throw error;

        // Also delete from Auth if possible/required? 
        // Admin usually deletes from DB manually in this setup.

        alert("User successfully deleted.");
        loadUsers();
    } catch (err) {
        alert("Delete failed: " + err.message);
    }
};

// ---------------- NOTIFICATIONS ----------------
window.openNotificationModal = (userId, userName) => {
    document.getElementById('notifUserId').value = userId;
    document.getElementById('notifUserName').value = userName;
    document.getElementById('notifMessage').value = '';
    const modal = new bootstrap.Modal(document.getElementById('notificationModal'));
    modal.show();
};

window.sendNotification = async () => {
    const userId = document.getElementById('notifUserId').value;
    const message = document.getElementById('notifMessage').value.trim();
    const btn = document.getElementById('btnSendNotif');

    if (!message) {
        alert("Please enter a message.");
        return;
    }

    try {
        btn.disabled = true;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm"></span> Sending...';

        const { error } = await window.supabaseClient
            .from('notifications')
            .insert([{
                u_id: userId,
                title: 'Admin Message',
                msg: message,
                notification_type: 'Message',
                is_read: false
            }]);

        if (error) throw error;

        alert("Message sent successfully!");
        bootstrap.Modal.getInstance(document.getElementById('notificationModal')).hide();

    } catch (err) {
        console.error("Send Error:", err);
        alert("Failed to send message: " + err.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = '<span>Send Message</span> <i class="fas fa-paper-plane ms-2"></i>';
    }
};


