// requests.js - Admin Logic for Approve Requests

document.addEventListener('DOMContentLoaded', () => {
    checkAdmin();
    loadAllRequests(); // Unified loader
    loadMessages();
});

function checkAdmin() {
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || user.role !== 'admin') {
        window.location.href = '../../pages/login.html';
    }
}

// ---------------- CONFIGURATION & UTILITIES ----------------

const STATUS_CONFIG = {
    'Pending': { color: 'warning', icon: 'fa-clock', label: 'Pending' },
    'pending': { color: 'warning', icon: 'fa-clock', label: 'Pending' },
    'Requested': { color: 'info', icon: 'fa-paper-plane', label: 'Requested' },
    'Approved': { color: 'success', icon: 'fa-check-double', label: 'Approved' },
    'Confirmed': { color: 'success', icon: 'fa-check-circle', label: 'Confirmed' },
    'Rejected': { color: 'danger', icon: 'fa-times-circle', label: 'Rejected' },
    'On Hold': { color: 'info', icon: 'fa-pause-circle', label: 'On Hold' },
    'Cancelled': { color: 'secondary', icon: 'fa-ban', label: 'Cancelled' },
    'default': { color: 'secondary', icon: 'fa-question-circle', label: 'Unknown' }
};

const STATUS_RULES = {
    EDITABLE: ['Pending', 'pending', 'Requested', 'On Hold'],
    LOCKED: ['Approved', 'Confirmed', 'Rejected', 'Cancelled'],
    TERMINAL: ['Approved', 'Confirmed', 'Cancelled'],
    isEditable: (status) => STATUS_RULES.EDITABLE.includes(status),
    isTerminal: (status) => STATUS_RULES.TERMINAL.includes(status)
};

const SafeJSON = {
    parse: (str, fallback = {}) => {
        try {
            return (str && typeof str === 'string') ? JSON.parse(str) : (str || fallback);
        } catch (e) {
            console.warn("JSON Parse Error:", e);
            return fallback;
        }
    },
    stringify: (obj) => {
        try {
            return JSON.stringify(obj);
        } catch (e) {
            console.error("JSON Stringify Error:", e);
            return "{}";
        }
    }
};

const LoadingState = {
    active: false,
    start: () => { LoadingState.active = true; },
    stop: () => { LoadingState.active = false; }
};

const RequestService = {
    async fetchStandardBookings() {
        const { data: bookings, error } = await window.supabaseClient
            .from('booking')
            .select('*')
            .not('p_id', 'is', null)
            // Removed strict status filter to show all bookings (Total count fix)
            .order('created_at', { ascending: false })
            .limit(1000);

        if (error) throw error;
        return bookings || [];
    },

    async fetchCustomBookings() {
        const { data: bookings, error } = await window.supabaseClient
            .from('custom_packages')
            .select('*')
            // Removed strict status filter to show all custom requests (Total count fix)
            .order('created_at', { ascending: false })
            .limit(1000);

        if (error) throw error;
        return bookings || [];
    },

    async updateStatus(table, idCol, id, status, note = null) {
        const admin = SafeJSON.parse(localStorage.getItem('tripzaa_current_user'), { fullName: 'Admin' });

        // Fetch current record for history
        const { data: existing, error: fetchErr } = await window.supabaseClient
            .from(table).select('description, requirements').eq(idCol, id).single();

        if (fetchErr) throw fetchErr;

        const metaKey = table === 'booking' ? 'description' : 'requirements';
        let metadata = SafeJSON.parse(existing[metaKey]);

        metadata.status_history = metadata.status_history || [];
        metadata.status_history.push({
            status,
            note: note || '',
            updated_by: admin.fullName || 'Admin',
            updated_at: new Date().toISOString()
        });

        const { error: updateErr } = await window.supabaseClient
            .from(table)
            .update({
                [table === 'booking' ? 'booking_status' : 'status']: status,
                [metaKey]: SafeJSON.stringify(metadata)
            })
            .eq(idCol, id);

        if (updateErr) throw updateErr;
    },

    async saveTransport(data) {
        const { error } = await window.supabaseClient
            .from('transport')
            .upsert(data, { onConflict: 'b_id' });

        if (error) throw error;
    }
};

const ApprovalService = {
    // 1. Provision / Resolve Master Booking for any request
    async getOrCreateMasterBooking(request, type) {
        const isPackage = type === 'package';
        const idCol = isPackage ? 'b_id' : 'cp_id';
        const id = isPackage ? (request.b_id || request.id) : (request.request_id || request.cp_id);

        if (isPackage) return { b_id: id, total_amount: request.total_amount };

        // For Custom: Check if booking entry already exists
        const { data: existing } = await window.supabaseClient
            .from('booking')
            .select('b_id, total_amount')
            .eq('cp_id', id)
            .maybeSingle();

        if (existing) return existing;

        // Auto-provision if missing
        const { data: newB, error } = await window.supabaseClient
            .from('booking')
            .insert({
                cp_id: id,
                u_id: request.u_id || request.user_id,
                booking_status: 'Confirmed', // Set to Confirmed as part of final authorization flow
                payment_status: 'Pending',
                total_amount: request.budget || 0,
                num_of_person: (parseInt(request.adults || 0) + parseInt(request.children || 0)) || 1,
                s_date: request.start_date
            })
            .select('b_id, total_amount')
            .single();

        if (error) throw new Error("Failed to provision master booking: " + error.message);
        return newB;
    },

    // 2. Atomic Approval Workflow
    async executeApproval({ id, type, transportData, adminNote }) {
        const isPackage = type === 'package';
        const table = isPackage ? 'booking' : 'custom_packages';
        const idCol = isPackage ? 'b_id' : 'cp_id';
        const statusField = isPackage ? 'booking_status' : 'status';

        // A. RE-VERIFY STATUS (Prevent Race Condition)
        const { data: fresh, error: fetchErr } = await window.supabaseClient
            .from(table).select('*').eq(idCol, id).single();

        if (fetchErr) throw fetchErr;
        const currentStatus = isPackage ? fresh.booking_status : fresh.status;

        if (STATUS_RULES.isTerminal(currentStatus)) {
            throw new Error(`This request is already ${currentStatus} and cannot be modified.`);
        }

        // B. PROVISION BOOKING
        const master = await ApprovalService.getOrCreateMasterBooking(fresh, type);

        // [NEW] Idempotency Check & Financial Calculation (FETCH BEFORE SAVE)
        // Step: New Total = Current Total - Old Transport Price + New Transport Fee
        const { data: oldTransport } = await window.supabaseClient
            .from('transport')
            .select('price')
            .eq('b_id', master.b_id)
            .maybeSingle();

        const oldPrice = parseFloat(oldTransport?.price || 0);
        const currentTotal = parseFloat(isPackage ? fresh.total_amount : fresh.budget) || 0;
        const newTotal = currentTotal - oldPrice + (parseFloat(transportData.price) || 0);

        // C. SAVE TRANSPORT
        await RequestService.saveTransport({
            b_id: master.b_id,
            ...transportData
        });

        // D. UPDATE MAIN REQUEST ATOMICALLY
        const admin = SafeJSON.parse(localStorage.getItem('tripzaa_current_user'), { fullName: 'Admin' });
        const metadata = SafeJSON.parse(isPackage ? fresh.description : fresh.requirements);

        metadata.approved_by = admin.fullName;
        metadata.approved_at = new Date().toISOString();
        metadata.status_history = metadata.status_history || [];
        metadata.status_history.push({
            status: 'Confirmed',
            note: adminNote || 'Confirmed with logistics blueprint.',
            updated_by: admin.fullName,
            updated_at: new Date().toISOString()
        });

        const updatePayload = {
            [statusField]: 'Confirmed',
            [isPackage ? 'description' : 'requirements']: SafeJSON.stringify(metadata),
            [isPackage ? 'total_amount' : 'budget']: newTotal,
            [isPackage ? 'final_amount' : 'final_total']: newTotal // Align final amount columns
        };

        const { error: updErr } = await window.supabaseClient
            .from(table)
            .update(updatePayload)
            .eq(idCol, id)
            .in(statusField, STATUS_RULES.EDITABLE); // ATOMIC GUARD


        if (updErr) throw updErr;

        // [NEW] Synchronization for Custom Packages: Update Booking Total & Final Amount
        if (!isPackage) {
            const { error: syncErr } = await window.supabaseClient
                .from('booking')
                .update({
                    total_amount: newTotal,
                    final_amount: newTotal,
                    booking_status: 'Confirmed'
                })
                .eq('cp_id', id); // Link via Custom Package ID

            if (syncErr) {
                console.error("Failed to sync booking total:", syncErr);
            }
        }

        // E. NOTIFY USER
        await window.supabaseClient.from('notifications').insert([{
            u_id: fresh.u_id || fresh.user_id,
            title: 'Booking Confirmed!',
            msg: `Your trip has been confirmed! Transport reserved: ${transportData.transport_name}.`,
            notification_type: 'Approval'
        }]);

        return { b_id: master.b_id, newTotal };
    }
};

// Global cache for filtering
window.allUnifiedRequests = [];
window.allUsersMap = {};

async function loadAllRequests() {
    const container = document.getElementById('unifiedRequestsContainer');
    if (!container || LoadingState.active) return;

    try {
        LoadingState.start();
        container.innerHTML = `
            <div class="text-center py-5">
                <div class="spinner-border text-theme-orange" role="status"></div>
                <p class="mt-2 text-muted">Fetching and merging all requests...</p>
            </div>`;

        // Parallel fetch using service layer
        const [pkgData, customData] = await Promise.all([
            RequestService.fetchStandardBookings(),
            RequestService.fetchCustomBookings()
        ]);

        // Merge and Sort by created_at desc (Safe Date Handling)
        const unifiedList = [...pkgData, ...customData].sort((a, b) => {
            const dateA = new Date(a.created_at || 0).getTime();
            const dateB = new Date(b.created_at || 0).getTime();
            return dateB - dateA;
        });

        if (unifiedList.length === 0) {
            container.innerHTML = `
                <div class="alert alert-info rounded-4 border-0 shadow-sm p-5 text-center">
                    <i class="fas fa-info-circle fa-2x mb-3 opacity-50"></i>
                    <h5 class="fw-bold">No booking requests found</h5>
                    <p class="text-muted mb-0">New requests from users will appear here automatically.</p>
                </div>`;
            return;
        }

        // Fetch dependent maps for standard packages (batch users)
        const userIds = [...new Set(unifiedList.map(b => b.u_id || b.user_id).filter(id => id))];
        let usersMap = {};
        if (userIds.length > 0) {
            const { data: users } = await window.supabaseClient.from('user').select('u_id, fullName').in('u_id', userIds);
            if (users) users.forEach(u => usersMap[u.u_id] = u);
        }

        // Cache for filtering and detail modals
        window.allUnifiedRequests = unifiedList;
        window.allUsersMap = usersMap;
        window.packageRequestsCache = pkgData;
        window.customRequestsCache = customData;

        renderFilteredRequests('all');

    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Load Requests');
        container.innerHTML = `
            <div class="alert alert-danger rounded-4 border-0 shadow-sm p-4 text-center">
                <i class="fas fa-exclamation-triangle fa-2x mb-3 text-danger"></i>
                <h5 class="fw-bold">Failed to load requests</h5>
                <p class="mb-0 small">${err.message}</p>
                <button class="btn btn-sm btn-outline-danger mt-3" onclick="loadAllRequests()">Retry Connection</button>
            </div>`;
    } finally {
        LoadingState.stop();
    }
}

/**
 * Filter the cached list and render
 * @param {string} type - 'all', 'package', 'custom'
 */
function filterRequests(type) {
    // UI Feedback: Update active button
    document.querySelectorAll('.filter-btn').forEach(btn => btn.classList.remove('active'));
    const activeBtn = document.getElementById(`filter-${type}`);
    if (activeBtn) activeBtn.classList.add('active');

    renderFilteredRequests(type);
}

function renderFilteredRequests(type) {
    const container = document.getElementById('unifiedRequestsContainer');
    if (!container) return;

    let filtered = window.allUnifiedRequests;
    if (type === 'package') {
        filtered = window.allUnifiedRequests.filter(req => req.p_id || req.u_type === 'Package Booking');
    } else if (type === 'custom') {
        filtered = window.allUnifiedRequests.filter(req => !req.p_id && req.u_type !== 'Package Booking');
    }

    if (filtered.length === 0) {
        container.innerHTML = `
            <div class="alert alert-light border rounded-4 p-5 text-center">
                <i class="fas fa-search fa-2x mb-3 text-muted"></i>
                <h6 class="fw-bold">No ${type === 'all' ? '' : type} requests found</h6>
                <p class="text-muted small mb-0">Try selecting a different category.</p>
            </div>`;
        return;
    }

    container.innerHTML = filtered.map(req => {
        // Ensure user info is attached using the cached map
        req.u_user = window.allUsersMap[req.u_id || req.user_id] || { fullName: 'Guest' };
        return renderUnifiedCard(req);
    }).join('');
}

// Make globally accessible
window.filterRequests = filterRequests;

// ---------------- SHARED STATUS UPDATE ----------------
// Old functions removed - Logic moved to RequestService

function renderUnifiedCard(req) {
    const isPackage = req.p_id || req.u_type === 'Package Booking';
    const bid = isPackage ? (req.b_id || req.id) : (req.request_id || req.cp_id);
    const date = new Date(req.created_at).toLocaleDateString();

    const currentStatus = isPackage ? req.booking_status : req.status;
    const config = STATUS_CONFIG[currentStatus] || STATUS_CONFIG['default'];

    const amount = Number(isPackage ? (req.total_amount || 0) : (req.budget || 0)).toLocaleString('en-IN');
    const persons = isPackage ? (req.num_of_person || 1) : ((parseInt(req.adults) || 0) + (parseInt(req.children) || 0) || 1);

    const typeLabel = isPackage ? 'Package Booking' : 'Custom Request';
    const typeColor = isPackage ? 'primary' : 'warning';

    const isEditable = STATUS_RULES.isEditable(currentStatus);

    return `
    <div class="request-card p-4 priority-high mb-4">
        <div class="d-flex justify-content-between align-items-start mb-4">
            <div>
                <div class="badge bg-${typeColor}-subtle text-${typeColor} mb-2 px-3 py-2 rounded-pill fw-bold text-uppercase" style="font-size: 0.7rem;">
                    <i class="fas ${isPackage ? 'fa-box-open' : 'fa-route'} me-1"></i> ${typeLabel}
                </div>
                <h5 class="fw-bold text-theme-black mb-1">
                    ${req.u_title || (isPackage ? 'Standard Package' : 'Custom Trip')}
                    <span class="text-muted small ms-2 fw-normal">#${bid}</span>
                </h5>
                <p class="text-muted mb-0 small">
                    Requested by <span class="text-theme-orange fw-bold">${req.u_user?.fullName || 'Guest'}</span> 
                    <span class="mx-2">•</span> <i class="far fa-calendar-alt me-1 text-secondary"></i> ${date}
                </p>
            </div>
            <div class="badge bg-${config.color}-subtle text-${config.color} px-3 py-2 rounded-pill fw-bold">
                <i class="fas ${config.icon} me-1"></i> ${config.label}
            </div>
        </div>

        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="info-pill p-3 bg-light rounded-4 d-flex align-items-center">
                    <i class="fas fa-users text-primary me-3"></i>
                    <div>
                        <small class="text-muted d-block fw-bold text-uppercase" style="font-size: 0.65rem;">Group Size</small>
                        <span class="fw-bold text-dark">${persons} Travelers</span>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-pill p-3 bg-light rounded-4 d-flex align-items-center">
                    <i class="fas fa-wallet text-success me-3"></i>
                    <div>
                        <small class="text-muted d-block fw-bold text-uppercase" style="font-size: 0.65rem;">${isPackage ? 'Total Fare' : 'Est. Budget'}</small>
                        <span class="fw-bold text-success">₹${amount}</span>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-pill p-3 bg-light rounded-4 d-flex align-items-center">
                    <i class="fas fa-clock text-orange me-3"></i>
                    <div>
                        <small class="text-muted d-block fw-bold text-uppercase" style="font-size: 0.65rem;">Status</small>
                        <span class="fw-bold text-theme-black">${config.label}</span>
                    </div>
                </div>
            </div>
        </div>

        <div class="d-flex justify-content-end gap-2 align-items-center mt-3 pt-3 border-top border-light-subtle">
            <button class="btn btn-link text-muted text-decoration-none fw-bold me-auto px-0" 
                onclick="${isPackage ? `openPackageDetailsModal('${bid}')` : `openCustomDetailsModal('${bid}')`}">
                View Details <i class="fas fa-chevron-right ms-1"></i>
            </button>

            <button class="btn-message-pill btn btn-outline-dark rounded-pill px-3 fw-bold" 
                onclick="openNotificationModal('${req.u_id || req.user_id}', '${(req.u_user?.fullName || 'User').replace(/'/g, "\\'")}')">
                <i class="fas fa-envelope me-1"></i> Message
            </button>
            
            ${isEditable ? `
            <button class="btn btn-outline-warning rounded-pill px-3 fw-bold" 
                onclick="RequestService.updateStatus('${isPackage ? 'booking' : 'custom_packages'}', '${isPackage ? 'b_id' : 'cp_id'}', '${bid}', 'On Hold').then(() => loadAllRequests())">
                Hold
            </button>
            <button class="btn btn-outline-danger rounded-pill px-3 fw-bold" 
                onclick="RequestService.updateStatus('${isPackage ? 'booking' : 'custom_packages'}', '${isPackage ? 'b_id' : 'cp_id'}', '${bid}', 'Rejected').then(() => loadAllRequests())">
                Reject
            </button>
            <button class="btn btn-theme-primary rounded-pill px-4 fw-bold shadow-sm" 
                onclick="openApproveModal('${bid}', '${isPackage ? 'package' : 'custom'}')">
                Approve
            </button>
            ` : `
            <button class="btn btn-${config.color} rounded-pill px-4 fw-bold shadow-sm" style="cursor: default;">
                <i class="fas ${config.icon} me-1"></i> ${config.label}
            </button>
            `}
        </div>
    </div>`;
}









// ---------------- CONTACT MESSAGES ----------------
let allMessages = [];

async function loadMessages() {
    const container = document.getElementById('messagesContainer');
    try {
        console.log("Fetching messages...");
        const { data, error } = await window.supabaseClient
            .from('contact')
            .select('*')
            .order('created_at', { ascending: false });

        if (error) {
            console.error("Supabase Error (contact):", error);
            throw error;
        }

        // Fetch user info for messages that have u_id
        const userIds = [...new Set(data.map(m => m.u_id).filter(id => id))];
        let usersMap = {};
        if (userIds.length > 0) {
            const { data: users } = await window.supabaseClient
                .from('user')
                .select('u_id, fullName:full_name, email')
                .in('u_id', userIds);
            if (users) users.forEach(u => usersMap[u.u_id] = u);
        }

        allMessages = data;

        if (!data || data.length === 0) {
            container.innerHTML = '<div class="alert alert-info rounded-4 border-0 shadow-sm p-4 text-center">No messages found.</div>';
            return;
        }

        container.innerHTML = data.map(msg => {
            const user = usersMap[msg.u_id] || { fullName: msg.name || 'Guest', email: msg.email || '-' };
            const displayName = user.fullName;
            const displayEmail = user.email;

            return `
    <div class="request-card p-4">
                 <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h5 class="fw-bold text-dark mb-1">
                            <i class="fas fa-envelope-open-text me-2 text-warning"></i> ${msg.sub || 'No Subject'}
                        </h5>
                        <p class="text-muted mb-0">
                            From <span class="text-primary fw-bold">${displayName}</span> 
                            <span class="text-muted small">(${displayEmail})</span>
                            <span class="mx-2">•</span> ${msg.created_at ? new Date(msg.created_at).toLocaleString() : 'N/A'}
                        </p>
                    </div>
                    <div class="request-status-badge bg-warning-subtle text-warning">${msg.status || 'Pending'}</div>
                 </div>
                 <div class="bg-light p-4 rounded-4 mb-4" style="border-left: 4px solid var(--action-blue);">
                    <p class="mb-0 text-dark" style="font-size: 0.95rem; line-height: 1.6;">${msg.msg || 'No message content'}</p>
                 </div>
                 <div class="d-flex justify-content-end gap-2">
                    <button class="btn-message-pill" onclick="openNotificationModal('${msg.u_id}', '${displayName.replace(/'/g, "\\'")}')" title="App Notification" ${!msg.u_id ? 'disabled' : ''}>
                        <i class="fas fa-envelope"></i> <span>Message</span>
                    </button>
                    <a href="mailto:${displayEmail}?subject=Re: ${encodeURIComponent(msg.sub || '')}" class="btn btn-outline-primary rounded-pill px-4 fw-bold">
                        <i class="fas fa-reply me-2"></i> Email Reply
                    </a>
                    <button class="btn btn-success rounded-pill px-4 fw-bold shadow-sm" onclick="markAsRead(${msg.c_id})">
                        Mark Read
                    </button>
                 </div>
            </div>
    `;
        }).join('');

    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Load Messages');
        container.innerHTML = `<div class="alert alert-danger rounded-4 border-0 shadow-sm p-4 text-center" >
            <h5 class="fw-bold">Failed to load messages</h5>
            <p class="mb-0 small">${err.message || 'The contact table might be missing or inaccessible.'}</p>
        </div> `;
    }
}

async function markAsRead(id) {
    if (!confirm("Mark this message as read?")) return;
    try {
        const { error } = await window.supabaseClient
            .from('contact')
            .delete() // Assuming unread messages are deleted or moved
            .eq('c_id', id);

        if (error) throw error;
        alert("Message marked as read.");
        loadMessages();
    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Mark Message Read');
        alert("Action failed: " + err.message);
    }
}

// ---------------- NOTIFICATION SYSTEM ----------------
window.openNotificationModal = (userId, userName) => {
    if (!userId || userId === 'null' || userId === 'undefined') {
        alert("Cannot message a Guest without a registered account. Please use Email Reply.");
        return;
    }
    document.getElementById('notifUserId').value = userId;
    document.getElementById('notifUserName').value = userName;
    document.getElementById('notifMessage').value = '';
    const modalEl = document.getElementById('notificationModal');
    const modal = bootstrap.Modal.getOrCreateInstance(modalEl);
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
        btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Sending...';

        const { error } = await window.supabaseClient
            .from('notifications')
            .insert([{
                u_id: userId,
                msg: message,
                title: 'Admin Message',
                notification_type: 'Direct'
            }]);

        if (error) throw error;

        alert("Message sent successfully!");
        bootstrap.Modal.getInstance(document.getElementById('notificationModal')).hide();
    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Send Notification');
        alert("Failed to send message: " + err.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = 'Send Message <i class="fas fa-paper-plane ms-1"></i>';
    }
};

// ---------------- TRAVELER MANAGEMENT ----------------

window.openTravelerModal = async (bookingId, count) => {
    const container = document.getElementById('travelerFormContainer');
    container.innerHTML = '<div class="text-center py-4"><div class="spinner-border text-primary spinner-border-sm"></div></div>';

    const modal = new bootstrap.Modal(document.getElementById('travelerModal'));
    modal.show();

    try {
        // Fetch existing travelers
        const { data: travelers, error } = await window.supabaseClient
            .from('travelers')
            .select('*')
            .eq('b_id', bookingId);

        if (error) throw error;

        let html = '';
        for (let i = 0; i < count; i++) {
            const t = travelers && travelers[i] ? travelers[i] : {};
            html += `
    <div class="traveler-form-row mb-3" data-index="${i}" data-id="${t.t_id || ''}">
        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label">Full Name</label>
                <input type="text" class="form-control form-control-sm t-name" placeholder="Name" value="${t.full_name || ''}">
            </div>
            <div class="col-md-3">
                <label class="form-label">Gender</label>
                <select class="form-select form-select-sm t-gender">
                    <option value="Male" ${t.gender === 'Male' ? 'selected' : ''}>Male</option>
                    <option value="Female" ${t.gender === 'Female' ? 'selected' : ''}>Female</option>
                    <option value="Other" ${t.gender === 'Other' ? 'selected' : ''}>Other</option>
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label">Age</label>
                <input type="number" class="form-control form-control-sm t-age" placeholder="Age" value="${t.age || ''}">
            </div>
            <div class="col-md-6">
                <label class="form-label">ID Proof Type</label>
                <select class="form-select form-select-sm t-id-type">
                    <option value="Aadhaar" ${t.id_proof_type === 'Aadhaar' ? 'selected' : ''}>Aadhaar</option>
                    <option value="Passport" ${t.id_proof_type === 'Passport' ? 'selected' : ''}>Passport</option>
                    <option value="Voter ID" ${t.id_proof_type === 'Voter ID' ? 'selected' : ''}>Voter ID</option>
                    <option value="Pan Card" ${t.id_proof_type === 'Pan Card' ? 'selected' : ''}>Pan Card</option>
                </select>
            </div>
            <div class="col-md-6">
                <label class="form-label">ID Number</label>
                <input type="text" class="form-control form-control-sm t-id-val" placeholder="ID Number" value="${t.id_proof_num || ''}">
            </div>
        </div>
            </div> `;
        }
        container.innerHTML = html;

        document.getElementById('btnSaveTravelers').onclick = () => saveTravelerData(bookingId, count);

    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Load Travelers');
        container.innerHTML = `<div class="alert alert-danger py-2 small" > Error: ${err.message}</div> `;
    }
};

async function saveTravelerData(bookingId, count) {
    const btn = document.getElementById('btnSaveTravelers');
    const originalText = btn.innerHTML;

    try {
        btn.disabled = true;
        btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i> Saving...';

        const rows = document.querySelectorAll('.traveler-form-row');
        const travelerRecords = [];

        rows.forEach(row => {
            const id = row.getAttribute('data-id');
            const record = {
                b_id: bookingId,
                full_name: row.querySelector('.t-name').value.trim(),
                gender: row.querySelector('.t-gender').value,
                age: parseInt(row.querySelector('.t-age').value) || null,
                id_proof_type: row.querySelector('.t-id-type').value,
                id_proof_num: row.querySelector('.t-id-val').value.trim()
            };
            if (id) record.t_id = id;

            if (record.full_name) {
                travelerRecords.push(record);
            }
        });

        if (travelerRecords.length === 0) {
            alert("Please enter at least one traveler's name.");
            return;
        }

        // Upsert travelers
        const { error } = await window.supabaseClient
            .from('travelers')
            .upsert(travelerRecords);

        if (error) throw error;

        alert("Traveler data saved successfully!");
        bootstrap.Modal.getInstance(document.getElementById('travelerModal')).hide();

    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Save Travelers');
        alert("Failed to save travelers: " + err.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = originalText;
    }
}

// ---------------- APPROVAL WITH TRANSPORT ----------------

// ---------------- APPROVAL WITH TRANSPORT ----------------
// Global cache for current booking ID being edited
let currentApproveBookingId = null;

window.updateTransportMode = async (mode) => {
    const input = document.getElementById('approveTransportMode');
    const select = document.getElementById('selectTransportMode');

    // Sync UI
    if (input) input.value = mode;
    if (select) select.value = mode;

    // Toggle Forms
    document.querySelectorAll('.transport-form-section').forEach(el => el.classList.add('d-none'));
    const iconSection = document.getElementById('iconTransportSection');
    const labelSection = document.getElementById('lblTransportSection');

    if (mode === 'Train') {
        iconSection.className = 'fas fa-train';
        labelSection.innerText = 'Train Journey Details';
        document.getElementById('formTrain').classList.remove('d-none');
        document.getElementById('logisticsTabs').classList.remove('d-none');

        // Update Selector Style
        select.className = 'form-select fw-bold text-warning-emphasis bg-warning-subtle border-warning border-opacity-50';
    } else if (mode === 'Bus') {
        iconSection.className = 'fas fa-bus';
        labelSection.innerText = 'Bus Journey Details';
        document.getElementById('formBus').classList.remove('d-none');

        // Hide Pickup/Arrival tabs for Bus (usually point-to-point, simplified)
        document.getElementById('logisticsTabs').classList.add('d-none');

        // Update Selector Style
        select.className = 'form-select fw-bold text-info-emphasis bg-info-subtle border-info border-opacity-50';
    } else if (mode === 'Self Arranged') {
        iconSection.className = 'fas fa-user-check';
        labelSection.innerText = 'No Transport / Self Arranged';

        // Hide all forms
        document.getElementById('formFlight').classList.add('d-none');
        document.getElementById('formTrain').classList.add('d-none');
        document.getElementById('formBus').classList.add('d-none');

        // Hide Logistics Tabs (Optional: hide if not relevant even for pickup)
        // Usually self-arranged means they handle everything, but let's keep tabs partially accessible if they want pickup only?
        // For simplicity request, hide main transport forms.

        select.className = 'form-select fw-bold text-secondary bg-light border-secondary border-opacity-25';
    } else {
        // Flight (Default)
        iconSection.className = 'fas fa-plane';
        labelSection.innerText = 'Flight Journey Details';
        document.getElementById('formFlight').classList.remove('d-none');
        document.getElementById('logisticsTabs').classList.remove('d-none');

        // Update Selector Style
        select.className = 'form-select fw-bold text-primary-emphasis bg-primary-subtle border-primary border-opacity-25';
    }

    // [NEW] Toggle Note Visibility
    const note = document.getElementById('noteSelfArranged');
    if (note) {
        if (mode === 'Self Arranged') note.classList.remove('d-none');
        else note.classList.add('d-none');
    }

    // Trigger Data Load for this mode if ID exists
    if (currentApproveBookingId) {
        // Pass global cached booking/metadata if available
        await loadTransportDataForMode(currentApproveBookingId, mode, window.currentActiveBooking, window.currentActiveMetadata);
    }
};

async function loadTransportDataForMode(bookingId, mode, booking = null, metadata = null) {
    // Clear inputs first to avoid stale data
    // Flight
    document.getElementById('flightName').value = '';
    document.getElementById('flightNumber').value = '';
    document.getElementById('flightClass').value = 'Economy';
    document.getElementById('flightFare').value = '';
    document.getElementById('flightFrom').value = '';
    document.getElementById('flightTo').value = '';
    document.getElementById('flightDepTime').value = '';
    document.getElementById('flightArrTime').value = '';
    document.getElementById('flightDate').value = '';
    document.getElementById('flightSeats').value = '';

    // Train
    document.getElementById('trainName').value = '';
    document.getElementById('trainNumber').value = '';
    document.getElementById('trainClass').value = 'SL';
    document.getElementById('trainFare').value = '';
    document.getElementById('trainSeats').value = '';
    document.getElementById('trainType').value = '';

    // Bus
    document.getElementById('busName').value = '';
    document.getElementById('busNumber').value = '';
    document.getElementById('busType').value = 'AC Sleeper';
    document.getElementById('busFare').value = '';
    document.getElementById('busSeats').value = '';
    document.getElementById('busClass').value = '';

    // Logistics (Shared fields) - Clear them too
    document.getElementById('pickupVehicleName').value = '';
    document.getElementById('pickupVehiclePlate').value = '';
    document.getElementById('pickupDriverName').value = '';
    document.getElementById('pickupDriverPhone').value = '';
    document.getElementById('pickupAddress').value = '';
    document.getElementById('arrivalVehicleName').value = '';
    document.getElementById('arrivalVehiclePlate').value = '';
    document.getElementById('arrivalDriverName').value = '';
    document.getElementById('arrivalDriverPhone').value = '';
    document.getElementById('arrivalAddress').value = '';

    try {
        // Fetch from unified 'transport' table
        const { data, error } = await window.supabaseClient
            .from('transport')
            .select('*, transport_name, travel_class, seat_numbers')
            .eq('b_id', bookingId)
            .ilike('transport_type', mode) // Case-insensitive match 
            .maybeSingle();

        if (error) throw error;

        // [NEW] Fallback Pre-filling from Booking Metadata if no transport record exists
        const displayData = data || {};
        const isNew = !data;

        if (isNew && (booking || metadata)) {
            displayData.destination_city = booking?.destination_city || metadata?.destination || '';
            displayData.departure_date = booking?.s_date || booking?.start_date || metadata?.start_date || '';
            displayData.departure_city = metadata?.pickup_location || '';

            // [NEW] Pre-fill Name and Class from metadata
            displayData.transport_name = metadata?.train_name || metadata?.flight_name || metadata?.airline || metadata?.bus_operator || '';
            displayData.travel_class = metadata?.travel_class || metadata?.class || metadata?.coach || '';
        }

        // Populate Fields based on mode
        if (mode === 'Flight') {
            document.getElementById('flightName').value = displayData.transport_name || '';
            document.getElementById('flightNumber').value = displayData.transport_number || '';
            document.getElementById('flightClass').value = displayData.travel_class || 'Economy';
            document.getElementById('flightFare').value = displayData.price || '';
            document.getElementById('flightFrom').value = displayData.departure_city || '';
            document.getElementById('flightTo').value = displayData.destination_city || '';
            document.getElementById('flightDepTime').value = displayData.departure_time || '';
            document.getElementById('flightArrTime').value = displayData.arrival_time || '';
            document.getElementById('flightDate').value = displayData.departure_date || '';
            document.getElementById('flightSeats').value = displayData.seat_numbers || '';

        } else if (mode === 'Train') {
            document.getElementById('trainName').value = displayData.transport_name || '';
            document.getElementById('trainNumber').value = displayData.transport_number || '';
            document.getElementById('trainClass').value = displayData.travel_class || 'SL';
            document.getElementById('trainFare').value = displayData.price || '';
            document.getElementById('trainSeats').value = displayData.seat_numbers || '';
            document.getElementById('trainFrom').value = displayData.departure_city || '';
            document.getElementById('trainTo').value = displayData.destination_city || '';
            document.getElementById('trainDate').value = displayData.departure_date || '';
            document.getElementById('trainDepTime').value = displayData.departure_time || '';
            document.getElementById('trainArrTime').value = displayData.arrival_time || '';

        } else if (mode === 'Bus') {
            document.getElementById('busName').value = displayData.transport_name || '';
            document.getElementById('busNumber').value = displayData.transport_number || '';
            document.getElementById('busType').value = displayData.travel_class || 'AC Sleeper';
            document.getElementById('busFare').value = displayData.price || '';
            document.getElementById('busSeats').value = displayData.seat_numbers || '';
            document.getElementById('busFrom').value = displayData.departure_city || '';
            document.getElementById('busTo').value = displayData.destination_city || '';
            document.getElementById('busDate').value = displayData.departure_date || '';
            document.getElementById('busDepTime').value = displayData.departure_time || '';
            document.getElementById('busArrTime').value = displayData.arrival_time || '';
        }



    } catch (err) {
        window.handleSupabaseError(err, `Admin/Load ${mode} Data`);
    }
}

window.openApproveModal = async (id, type) => {
    const summaryBox = document.getElementById('approveBookingSummary');
    if (!summaryBox) return;

    try {
        summaryBox.innerHTML = '<div class="text-center p-4"><div class="spinner-border text-theme-orange"></div></div>';
        const modal = new bootstrap.Modal(document.getElementById('approveModal'));
        modal.show();

        const table = type === 'package' ? 'booking' : 'custom_packages';
        const idCol = type === 'package' ? 'b_id' : 'cp_id';

        // Fetch fresh data
        const { data: booking, error: bErr } = await window.supabaseClient.from(table).select('*').eq(idCol, id).single();
        if (bErr) throw bErr;

        const currentStatus = type === 'package' ? booking.booking_status : booking.status;
        const metadata = SafeJSON.parse(type === 'package' ? booking.description : booking.requirements);

        document.getElementById('approveBookingId').value = id;
        document.getElementById('approveBookingType').value = type;
        document.getElementById('approveAdminNote').value = ''; // Reset

        // [NEW] Cache current booking and metadata for form pre-filling
        window.currentActiveBooking = booking;
        window.currentActiveMetadata = metadata;

        const isPackage = type === 'package';
        const title = isPackage ? 'Standard Package Booking' : (booking.package_name || `Trip to ${booking.destination_city} `);
        const totalAmount = isPackage ? (booking.total_amount || 0) : (booking.budget || 0);

        // UI Header
        summaryBox.innerHTML = `
    <div class="p-3 mb-3 bg-light rounded-4 border border-light-subtle" >
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="badge bg-${isPackage ? 'primary' : 'warning'}-subtle text-${isPackage ? 'primary' : 'warning'} rounded-pill fw-bold">
                        ${isPackage ? 'Package' : 'Custom'}
                    </span>
                    <span class="fw-bold text-theme-orange fs-5">₹${totalAmount.toLocaleString('en-IN')}</span>
                </div>
                <h6 class="fw-bold mb-1">${title}</h6>
                <p class="text-muted small mb-0">ID: #${id} • Status: ${currentStatus}</p>
            </div>
    `;

        // [NEW] Resolve correct Booking ID for Transport/Finance Tables
        let transportBid = id; // Default for package (id is b_id)

        if (!isPackage) {
            // For Custom, we need to find the linked Booking ID
            const { data: linkedBooking } = await window.supabaseClient
                .from('booking')
                .select('b_id')
                .eq('cp_id', id)
                .maybeSingle();

            if (linkedBooking) {
                transportBid = linkedBooking.b_id;
            } else {
                transportBid = null; // No booking linked yet
            }
        }

        // [FIX] Update Global State for Helper Functions
        currentApproveBookingId = transportBid;

        // Determine Preferred Transport
        let preferredMode = 'Self Arranged'; // Default fallback
        const modeKeys = ['transport_mode', 'mode_of_transport', 'transportType', 'travel_mode'];
        for (const k of modeKeys) {
            if (metadata[k]) { preferredMode = metadata[k]; break; }
        }

        // Check if transport already saved (using resolved ID)
        if (transportBid) {
            const { data: savedTrans } = await window.supabaseClient
                .from('transport')
                .select('transport_type, transport_name, travel_class, seat_numbers') // Fetch additional columns
                .eq('b_id', transportBid)
                .maybeSingle();

            if (savedTrans) preferredMode = savedTrans.transport_type;
        }

        // Normalize & Validate
        if (preferredMode) {
            const lower = preferredMode.toLowerCase();
            if (lower === 'flight') preferredMode = 'Flight';
            else if (lower === 'train') preferredMode = 'Train';
            else if (lower === 'bus') preferredMode = 'Bus';
            else if (lower === 'self arranged') preferredMode = 'Self Arranged';
            else preferredMode = 'Self Arranged'; // Unknown types fallback to Self Arranged
        } else {
            preferredMode = 'Self Arranged';
        }

        document.getElementById('selectTransportMode').value = preferredMode;
        await updateTransportMode(preferredMode);

        // UI Locking
        const isLocked = STATUS_RULES.isTerminal(currentStatus);
        toggleApprovalUILock(isLocked);

        if (isLocked) {
            summaryBox.innerHTML += `
    <div class="alert alert-success border-0 shadow-sm rounded-4 d-flex align-items-center mb-3" >
                    <i class="fas fa-check-circle fa-lg me-3"></i>
                    <div>
                        <div class="fw-bold">Trip Authorized & Approved</div>
                        <div class="small opacity-75">By ${metadata.approved_by || 'Admin'} on ${new Date(metadata.approved_at).toLocaleString()}</div>
                    </div>
                </div>
    `;
        }

        summaryBox.innerHTML += renderStatusTimeline(metadata.status_history);

    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Open Approve Modal');
        summaryBox.innerHTML = `<div class="alert alert-danger rounded-4" > Failed to load details: ${err.message}</div> `;
    }
};

// function updateApproveLabels removed

window.confirmApprovalWithTransport = async () => {
    const id = document.getElementById('approveBookingId').value;
    const type = document.getElementById('approveBookingType').value;
    const btn = document.getElementById('btnConfirmApprove');
    const mode = document.getElementById('selectTransportMode').value || 'Flight';
    const adminNote = document.getElementById('approveAdminNote').value.trim();

    try {
        btn.disabled = true;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Processing...';

        // 1. Gather Data from UI via helper
        const getVal = (id, defaultValue = '') => {
            const el = document.getElementById(id);
            const val = el ? el.value.trim() : '';
            return val || defaultValue;
        };
        const getFloat = (id) => { const val = getVal(id); return val ? parseFloat(val) : 0; };

        let transportData = {
            transport_type: mode,
            transport_name: '',
            transport_number: '',
            travel_class: '',
            price: 0,
            departure_city: '',
            destination_city: '',
            departure_date: null,
            departure_time: null,
            arrival_time: null,
            seat_numbers: '',
            transport_description: '' // Use description instead of invalid detail col
        };

        if (mode === 'Flight') {
            transportData.transport_name = getVal('flightName');
            transportData.transport_number = getVal('flightNumber');
            transportData.travel_class = getVal('flightClass');
            transportData.price = getFloat('flightFare');
            transportData.departure_city = getVal('flightFrom');
            transportData.destination_city = getVal('flightTo');
            transportData.departure_date = getVal('flightDate', null);
            transportData.departure_time = getVal('flightDepTime', null);
            transportData.arrival_time = getVal('flightArrTime', null);
            transportData.seat_numbers = getVal('flightSeats');
        } else if (mode === 'Train') {
            transportData.transport_name = getVal('trainName');
            transportData.transport_number = getVal('trainNumber');
            transportData.travel_class = getVal('trainClass');
            transportData.price = getFloat('trainFare');
            transportData.departure_city = getVal('trainFrom');
            transportData.destination_city = getVal('trainTo');
            transportData.departure_date = getVal('trainDate', null);
            transportData.departure_time = getVal('trainDepTime', null);
            transportData.arrival_time = getVal('trainArrTime', null);
            transportData.seat_numbers = getVal('trainSeats');
            transportData.transport_description = getVal('trainType');
        } else if (mode === 'Bus') {
            transportData.transport_name = getVal('busName');
            transportData.transport_number = getVal('busNumber');
            transportData.travel_class = getVal('busType');
            transportData.price = getFloat('busFare');
            transportData.departure_city = getVal('busFrom');
            transportData.destination_city = getVal('busTo');
            transportData.departure_date = getVal('busDate', null);
            transportData.departure_time = getVal('busDepTime', null);
            transportData.arrival_time = getVal('busArrTime', null);
            transportData.seat_numbers = getVal('busSeats');
            transportData.transport_description = getVal('busClass');
        } else {
            transportData.transport_name = 'Self Arranged';
        }



        if (mode !== 'Self Arranged' && !transportData.transport_name) {
            throw new Error("Please provide Transport Provider/Airline name.");
        }

        // 2. Delegate to Service
        await ApprovalService.executeApproval({ id, type, transportData, adminNote });

        alert("Booking confirmed and transport details saved successfully!");
        bootstrap.Modal.getInstance(document.getElementById('approveModal')).hide();
        loadAllRequests();

    } catch (err) {
        window.handleSupabaseError(err, 'Admin/Confirm Approval');
        alert("Action failed: " + err.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = 'Confirm & Approve <i class="fas fa-check-circle ms-2"></i>';
    }
};




// ---------------- UI HELPERS ----------------

function toggleApprovalUILock(isLocked) {
    const modal = document.getElementById('approveModal');
    if (!modal) return;

    // Inputs to disable
    const selectors = [
        '#selectTransportMode',
        '#approveAdminNote',
        '#btnConfirmApprove',
        '#logisticsTabs button',
        '.transport-form-section input',
        '.transport-form-section select',
        '.transport-form-section textarea'
    ];

    selectors.forEach(sel => {
        modal.querySelectorAll(sel).forEach(el => {
            el.disabled = isLocked;
            if (isLocked) el.classList.add('bg-light-subtle');
            else el.classList.remove('bg-light-subtle');
        });
    });

    // Hide/Show "Locked" overlay or message if needed
    const lockMsg = document.getElementById('approveLockMessage') || document.createElement('div');
    if (isLocked) {
        lockMsg.id = 'approveLockMessage';
        lockMsg.className = 'alert alert-info py-2 small mb-3 border-0 rounded-3 d-flex align-items-center';
        lockMsg.innerHTML = '<i class="fas fa-lock me-2"></i> This request is confirmed and details are locked.';
        const summary = document.getElementById('approveBookingSummary');
        if (summary && !document.getElementById('approveLockMessage')) {
            summary.parentNode.insertBefore(lockMsg, summary.nextSibling);
        }
    } else if (document.getElementById('approveLockMessage')) {
        document.getElementById('approveLockMessage').remove();
    }
}

function renderStatusTimeline(history) {
    if (!history || history.length === 0) return '';

    return `  <div class="status-timeline mt-4 pt-3 border-top" >
            <h6 class="fw-bold mb-3 small text-uppercase text-muted"><i class="fas fa-history me-1"></i> Status History</h6>
            <div class="timeline-container ps-3 border-start border-2 border-light-subtle ms-2">
                ${history.map((h, i) => `
                    <div class="timeline-item mb-3 position-relative">
                        <div class="timeline-dot position-absolute bg-primary rounded-circle" style="width:10px; height:10px; left:-19px; top:6px;"></div>
                        <div class="small">
                            <span class="badge bg-${(h.status === 'Confirmed' || h.status === 'Approved') ? 'success' : (h.status === 'On Hold' ? 'info' : 'danger')} px-2 py-1 rounded-pill" style="font-size: 0.65rem;">${h.status}</span>
                            <span class="text-muted ms-1" style="font-size: 0.75rem;">by ${h.updated_by} • ${new Date(h.updated_at).toLocaleString()}</span>
                        </div>
                        ${h.note ? `<p class="mb-0 mt-1 text-dark small fst-italic">"${h.note}"</p>` : ''}
                    </div>
                `).reverse().join('')}
            </div>
        </div>
    `;
}

// [NEW] Open Custom Details Modal (Refactored to use Deep-Dive Modal)
window.openCustomDetailsModal = async function (reqId) {
    if (!window.customRequestsCache) return;
    const req = window.customRequestsCache.find(r => (r.request_id || r.cp_id).toString() === reqId.toString());
    if (!req) return;

    // The modal handles normalization, so we pass the cached request object
    // but ensure it has the expected flags for a custom trip.
    req.type = 'Custom';

    // Call the shared deep-dive modal controller
    window.viewBookingDeepDive(reqId, req);
};

// [NEW] Open Deep-Dive Package Details Modal
window.openPackageDetailsModal = async function (bid) {
    // Try to find in cache first for instant load
    let b = null;
    if (window.packageRequestsCache) {
        b = window.packageRequestsCache.find(r => (r.b_id || r.id).toString() === bid.toString());
    }
    // Call the shared deep-dive modal controller
    window.viewBookingDeepDive(bid, b);
};