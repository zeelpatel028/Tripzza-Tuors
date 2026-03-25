
// gallery.js - Admin Logic for Gallery Management

document.addEventListener('DOMContentLoaded', () => {
    checkAdmin();
    loadPhotos();

    const addForm = document.getElementById('addPhotoForm');
    if (addForm) {
        addForm.addEventListener('submit', handleAddPhoto);
    }
});

// Admin Check
function checkAdmin() {
    const user = JSON.parse(localStorage.getItem('tripzaa_current_user'));
    if (!user || (user.role !== 'admin' && user.type !== 'admin')) {
        alert("Access Denied");
        window.location.href = '../../index.html';
    }
}

// Fetch and Render Photos
async function loadPhotos() {
    const grid = document.getElementById('galleryGrid');
    if (!grid) return;

    const { data, error } = await window.supabaseClient
        .from('photo_gallery')
        .select('*')
        .order('g_id', { ascending: false });

    if (error) {
        console.error("Error loading photos:", error);
        grid.innerHTML = '<div class="col-12 text-center text-danger">Failed to load photos.</div>';
        return;
    }

    if (!data || data.length === 0) {
        grid.innerHTML = '<div class="col-12 text-center text-muted">No photos found. Add some above!</div>';
        return;
    }

    let html = '';
    data.forEach(photo => {
        html += `
        <div class="col-md-6 col-lg-3">
            <div class="card h-100 shadow-sm border-0 position-relative rounded-4 overflow-hidden">
                <img src="${photo.img_url}" class="card-img-top gallery-img" alt="${photo.title}" onerror="this.src='https://via.placeholder.com/300x200?text=Error'">
                <div class="card-body p-3">
                    <h6 class="card-title fw-bold text-truncate mb-1" title="${photo.title}">${photo.title}</h6>
                    <small class="text-muted d-block mb-2"><i class="fas fa-map-marker-alt me-1 text-primary"></i>${photo.city_name || 'Global'}</small>
                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle">${photo.category}</span>
                </div>
                <button class="btn btn-danger btn-sm position-absolute top-0 end-0 m-2 rounded-circle shadow" 
                        onclick="deletePhoto('${photo.g_id}')" title="Delete Photo">
                    <i class="fas fa-trash"></i>
                </button>
            </div>
        </div>
        `;
    });

    grid.innerHTML = html;
}

// Handle Add Photo
async function handleAddPhoto(e) {
    e.preventDefault();
    const btn = e.target.querySelector('button[type="submit"]');
    const oldText = btn.innerHTML;
    btn.disabled = true;
    btn.innerText = "Uploading...";

    try {
        const payload = {
            title: document.getElementById('photoTitle').value,
            category: document.getElementById('photoCategory').value,
            city_name: document.getElementById('photoLocation').value,
            img_url: document.getElementById('photoUrl').value,
            description: document.getElementById('photoDesc').value
        };

        const { error } = await window.supabaseClient
            .from('photo_gallery')
            .insert([payload]);

        if (error) throw error;

        alert("Photo added successfully!");
        e.target.reset();
        loadPhotos(); // Refresh Grid

    } catch (err) {
        console.error("Add Photo Error:", err);
        alert("Failed to add photo: " + err.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = oldText;
    }
}

// Delete Photo
window.deletePhoto = async function (id) {
    if (!confirm("Are you sure you want to delete this photo permanently?")) return;

    try {
        const { error } = await window.supabaseClient
            .from('photo_gallery')
            .delete()
            .eq('g_id', id);

        if (error) throw error;

        // Optimistic Remove or Refresh
        loadPhotos();
    } catch (err) {
        alert("Delete failed: " + err.message);
    }
};


