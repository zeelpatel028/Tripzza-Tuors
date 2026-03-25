document.addEventListener('DOMContentLoaded', function () {
    // 1. Check Auth & Load Basic User Info
    const user = Auth.getCurrentUser();
    if (!user) {
        window.location.href = 'login.html';
        return;
    }

    // Update Sidebar/Header Info
    updateHeaderInfo(user);

    // 2. Load Notifications
    loadNotifications(user.id);
});

function updateHeaderInfo(user) {
    const sidebarName = document.getElementById('sidebarName');
    const sidebarEmail = document.getElementById('sidebarEmail');
    const sidebarAvatar = document.getElementById('sidebarAvatar');

    if (sidebarName) sidebarName.textContent = user.name || 'User';
    if (sidebarEmail) sidebarEmail.textContent = user.email || '';
    if (sidebarAvatar && user.name) sidebarAvatar.textContent = user.name.charAt(0).toUpperCase();
}

async function loadNotifications(userId) {
    if (!userId) {
        const currentUser = Auth.getCurrentUser();
        if (currentUser) userId = currentUser.id;
    }

    const container = document.getElementById('notificationsList');
    if (!container) return;

    try {
        if (!window.supabaseClient) throw new Error("Supabase not initialized");

        // Fetch notifications from Supabase
        const { data: notifications, error } = await window.supabaseClient
            .from('notifications')
            .select('*')
            .eq('u_id', userId)
            .order('created_at', { ascending: false });

        if (error) throw error;

        // Update Count In UI
        const countEl = document.getElementById('notifCount');
        if (countEl) countEl.innerText = notifications ? notifications.length : 0;

        if (!notifications || notifications.length === 0) {
            container.innerHTML = `
                <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                    <i class="fas fa-bell-slash fa-4x text-muted mb-3 opacity-25"></i>
                    <h5>All Caught Up!</h5>
                    <p class="text-muted">No new notifications at the moment.</p>
                </div>
            `;
            return;
        }

        // Render Notifications
        container.innerHTML = notifications.map(notif => {
            const isUnread = !notif.is_read;

            // Icon and Color based on type
            let icon = 'fa-bell';
            let iconBg = 'bg-light-blue';

            const type = (notif.notification_type || '').toLowerCase();
            if (type === 'booking') {
                icon = 'fa-calendar-check';
                iconBg = 'bg-light-orange';
            } else if (type === 'payment') {
                icon = 'fa-credit-card';
                iconBg = 'bg-light-green';
            } else if (type === 'promo' || type === 'offer') {
                icon = 'fa-tag';
                iconBg = 'bg-light-purple';
            } else if (type === 'security') {
                icon = 'fa-shield-alt';
                iconBg = 'bg-light-red';
            } else if (type === 'message') {
                icon = 'fa-envelope';
                iconBg = 'bg-light-orange';
            }

            return `
                <div class="notif-item-card ${isUnread ? 'unread' : ''}" 
                     onclick="markAsRead('${notif.nt_id}', this)">
                    <div class="notif-icon ${iconBg}">
                        <i class="fas ${icon}"></i>
                    </div>
                    <div class="notif-content">
                        <div class="notif-title">${notif.title || 'Notification'}</div>
                        <div class="notif-msg">${notif.msg || ''}</div>
                        <div class="notif-time">
                            <i class="far fa-clock me-1"></i> ${new Date(notif.created_at).toLocaleString()}
                        </div>
                    </div>
                    ${isUnread ? '<div class="unread-dot"></div>' : ''}
                </div>
            `;
        }).join('');

    } catch (error) {
        console.error("Error loading notifications:", error);
        container.innerHTML = `
            <div class="alert alert-danger rounded-4">
                <i class="fas fa-exclamation-circle me-2"></i> Failed to load notifications.
            </div>
        `;
    }
}

async function markAsRead(ntId, element) {
    if (!element.classList.contains('unread')) return; // Already read

    try {
        const { error } = await window.supabaseClient
            .from('notifications')
            .update({ is_read: true })
            .eq('nt_id', ntId);

        if (error) throw error;

        // Update UI
        element.classList.remove('unread');
        const dot = element.querySelector('.unread-dot');
        if (dot) dot.remove();

    } catch (error) {
        console.error("Error marking as read:", error);
    }
}


