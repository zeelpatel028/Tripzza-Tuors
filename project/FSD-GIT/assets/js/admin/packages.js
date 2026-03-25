
// packages.js - Admin Logic for Package Management

document.addEventListener('DOMContentLoaded', () => {
    checkAdmin();
    loadPackages();

    const addForm = document.getElementById('addPackageForm');
    if (addForm) {
        addForm.addEventListener('submit', handleAddPackage);
    }
});

// Admin Check
function checkAdmin() {
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || (user.role?.toLowerCase() !== 'admin' && user.type?.toLowerCase() !== 'admin' && user.role !== 'admin')) {
        console.warn("Unauthorized access attempt", user);
        alert("Access Denied: Admin privileges required.");
        window.location.href = '../../index.html';
    }
}

// Fetch and Render Packages
// Update dynamic package count in header
function updateDashboardStats(count) {
    const el = document.getElementById('totalPkgsCount');
    if (el) el.innerText = count;
}

// Load packages from Supabase
async function loadPackages() {
    const tbody = document.getElementById('packagesTableBody');
    if (!tbody) return;

    tbody.innerHTML = '<tr><td colspan="6" class="text-center py-5"><div class="spinner-border text-orange" role="status"></div></td></tr>';

    try {
        console.log("Attempting to load packages from Supabase...");
        const { data: packages, error } = await window.supabaseClient
            .from('package_details')
            .select('*')
            .order('created_at', { ascending: false });

        if (error) {
            console.error("Supabase Load Error:", error);
            alert("Database Error while loading: " + (error.message || JSON.stringify(error)));
            tbody.innerHTML = `<tr><td colspan="6" class="text-center py-5 text-danger fw-bold">Sync Error: ${error.message}</td></tr>`;
            return;
        }

        console.log("Fetched packages successfully:", packages?.length || 0);

        // Cache for Edit
        allPackages = packages || [];
        updateDashboardStats(allPackages.length);

        if (!packages || packages.length === 0) {
            tbody.innerHTML = '<tr><td colspan="6" class="text-center py-5 text-muted">No packages found in inventory.</td></tr>';
            return;
        }

        tbody.innerHTML = packages.map(pkg => `
        <tr>
            <td>
                <div class="d-flex align-items-center gap-3">
                    <img src="${pkg.image_url || 'https://via.placeholder.com/150'}" class="pkg-img-preview">
                </div>
            </td>
            <td>
                <div class="fw-bold text-dark">${pkg.p_name}</div>
                <div class="text-muted small">${pkg.category} • ${pkg.p_type || 'Tour'}</div>
            </td>
            <td>
                <div class="d-flex align-items-center gap-2">
                    <i class="fas fa-map-marker-alt text-orange small"></i>
                    <span>${pkg.p_city}</span>
                </div>
            </td>
            <td>
                <div class="fw-bold text-dark">₹${pkg.per_person_price.toLocaleString()}</div>
                <div class="text-muted small" style="font-size: 0.7rem;">Per Person</div>
            </td>
            <td>
                <span class="status-badge ${pkg.is_active !== false ? 'status-active' : 'status-inactive'}">
                    ${pkg.is_active !== false ? 'Active' : 'Inactive'}
                </span>
            </td>
            <td class="text-end pe-4">
                <div class="action-btn-group justify-content-end">
                    <button class="btn-action btn-edit" title="Edit Catalog" onclick="editPackage(${pkg.p_id})">
                        <i class="fas fa-pen-nib"></i>
                    </button>
                    <button class="btn-action btn-delete" title="Remove" onclick="deletePackage(${pkg.p_id})">
                        <i class="fas fa-trash-alt"></i>
                    </button>
                </div>
            </td>
        </tr>
    `).join('');
    } catch (err) {
        console.error("Critical error in loadPackages:", err);
        alert("System error while fetching packages. Check console.");
    }
}

// Global state for edit mode
let currentEditId = null;
let allPackages = [];

// Handle Add/Update Package
async function handleAddPackage(e) {
    e.preventDefault();
    const btn = e.target.querySelector('button[type="submit"]');
    const oldText = btn.innerHTML;
    btn.disabled = true;
    btn.innerText = currentEditId ? "Updating..." : "Adding...";

    try {
        const payload = {
            p_name: document.getElementById('pkgName').value,
            category: document.getElementById('pkgCategory').value,
            p_city: document.getElementById('pkgCity').value,
            days: parseInt(document.getElementById('pkgDays').value),
            nights: parseInt(document.getElementById('pkgNights').value),
            per_person_price: parseFloat(document.getElementById('pkgPrice').value),
            description: document.getElementById('pkgDesc').value,
            image_url: document.getElementById('pkgImage').value,
            p_type: document.getElementById('pkgType').value,
            hotel_stars: parseInt(document.getElementById('pkgHotelStars').value),
            is_active: document.getElementById('pkgActive').checked
        };

        let savedPid = currentEditId;
        let pError;

        if (currentEditId) {
            // UPDATE Package
            const { error: updateError } = await window.supabaseClient
                .from('package_details')
                .update(payload)
                .eq('p_id', currentEditId);
            pError = updateError;
        } else {
            // INSERT Package
            const { data: insertData, error: insertError } = await window.supabaseClient
                .from('package_details')
                .insert([payload])
                .select();

            console.log("Insert Attempt Results:", { insertData, insertError });
            pError = insertError;
            if (insertData && insertData[0]) savedPid = insertData[0].p_id;
        }

        if (pError) {
            console.error("Supabase Package Save Error:", pError);
            throw pError;
        }

        console.log("Package saved successfully, ID:", savedPid);

        // --- Handle Hotel Info ---
        const hotelPayload = {
            p_id: savedPid,
            hotel_name: document.getElementById('hotelName').value,
            hotel_city: document.getElementById('hotelCity').value,
            total_room: parseInt(document.getElementById('hotelRooms').value) || 0,
            room_type: document.getElementById('hotelRoomType').value,
            meal_plan: document.getElementById('hotelMealPlan').value,
            ex_req_hotel: document.getElementById('hotelExReq').value,
            details_for_hotel: document.getElementById('hotelDetails').value,
            hotel_img: document.getElementById('hotelImg').value,
            price: parseFloat(document.getElementById('pkgPrice').value) // Linking to pkg price for consistency
        };

        // UPSERT Hotel (Try to find existing hotel for this p_id)
        const { data: existingHotel } = await window.supabaseClient
            .from('hotel')
            .select('h_id')
            .eq('p_id', savedPid)
            .maybeSingle();

        if (existingHotel) {
            const { error: hError } = await window.supabaseClient
                .from('hotel')
                .update(hotelPayload)
                .eq('h_id', existingHotel.h_id);
            if (hError) throw hError;
        } else {
            const { error: hError } = await window.supabaseClient
                .from('hotel')
                .insert([hotelPayload]);
            if (hError) throw hError;
        }

        alert(currentEditId ? "Package & Hotel updated successfully!" : "Package & Hotel added successfully!");

        // Reset Form & State
        e.target.reset();
        resetFormState();

        // Refresh & Switch Tab
        loadPackages();
        const viewTabEl = document.querySelector('[data-bs-target="#viewPackages"]');
        if (viewTabEl) {
            const viewTab = new bootstrap.Tab(viewTabEl);
            viewTab.show();
        }

    } catch (err) {
        console.error("Comprehensive Save Error:", err);
        const errorMsg = err.message || JSON.stringify(err);
        alert("Failed to save package: " + errorMsg);
    } finally {
        btn.disabled = false;
        btn.innerHTML = oldText;
    }
}

// Edit Package - Called by clicking Edit button
window.editPackage = async function (id) {
    // 1. Find package data
    const pkg = allPackages.find(p => p.p_id === id);
    if (!pkg) {
        alert("Package data not found. Please refresh.");
        return;
    }

    // 2. Populate Package Form
    document.getElementById('pkgName').value = pkg.p_name;
    document.getElementById('pkgCategory').value = pkg.category || 'International';
    document.getElementById('pkgType').value = pkg.p_type || 'Family';
    document.getElementById('pkgCity').value = pkg.p_city;
    document.getElementById('pkgPrice').value = pkg.per_person_price;
    document.getElementById('pkgDays').value = pkg.days;
    document.getElementById('pkgNights').value = pkg.nights;
    document.getElementById('pkgImage').value = pkg.image_url || '';
    document.getElementById('pkgDesc').value = pkg.description || '';
    document.getElementById('pkgHotelStars').value = pkg.hotel_stars || 3;
    document.getElementById('pkgActive').checked = pkg.is_active !== false;

    // 3. Fetch and Populate Hotel Data
    try {
        const { data: hotel, error } = await window.supabaseClient
            .from('hotel')
            .select('*')
            .eq('p_id', id)
            .maybeSingle();

        if (hotel) {
            document.getElementById('hotelName').value = hotel.hotel_name || '';
            document.getElementById('hotelCity').value = hotel.hotel_city || '';
            document.getElementById('hotelRooms').value = hotel.total_room || 10;
            document.getElementById('hotelRoomType').value = hotel.room_type || '';
            document.getElementById('hotelMealPlan').value = hotel.meal_plan || '';
            document.getElementById('hotelImg').value = hotel.hotel_img || '';
            document.getElementById('hotelExReq').value = hotel.ex_req_hotel || '';
            document.getElementById('hotelDetails').value = hotel.details_for_hotel || '';
        } else {
            // Clear hotel fields if not found
            document.getElementById('hotelName').value = '';
            document.getElementById('hotelCity').value = '';
            document.getElementById('hotelRooms').value = 10;
            document.getElementById('hotelRoomType').value = '';
            document.getElementById('hotelMealPlan').value = '';
            document.getElementById('hotelImg').value = '';
            document.getElementById('hotelExReq').value = '';
            document.getElementById('hotelDetails').value = '';
        }
    } catch (err) {
        console.error("Error fetching hotel details:", err);
    }

    // 4. Set Edit Mode
    currentEditId = id;

    // 5. Update UI
    const submitBtn = document.querySelector('#addPackageForm button[type="submit"]');
    if (submitBtn) submitBtn.innerHTML = '<i class="fas fa-save me-2"></i>Update Package';

    // 6. Switch to Form Tab
    const addTabEl = document.querySelector('[data-bs-target="#addPackage"]');
    if (addTabEl) {
        const addTab = new bootstrap.Tab(addTabEl);
        addTab.show();
    }

    // Scroll to top
    window.scrollTo({ top: 0, behavior: 'smooth' });
};

// Reset UI state
function resetFormState() {
    currentEditId = null;
    const submitBtn = document.querySelector('#addPackageForm button[type="submit"]');
    if (submitBtn) {
        submitBtn.innerHTML = '<i class="fas fa-check-circle"></i> Publish Package';
    }
}

// Hook up Reset Button manually to ensure state clears
const resetBtn = document.querySelector('#addPackageForm button[type="reset"]');
if (resetBtn) {
    resetBtn.addEventListener('click', () => {
        setTimeout(resetFormState, 10); // Generic clear
    });
}

// Delete Package
window.deletePackage = async function (id) {
    if (!confirm("Are you sure you want to delete this package?")) return;

    try {
        const { error } = await window.supabaseClient
            .from('package_details')
            .delete()
            .eq('p_id', id);

        if (error) throw error;

        alert("Package deleted.");
        loadPackages();
    } catch (err) {
        alert("Delete failed: " + err.message);
    }
};


