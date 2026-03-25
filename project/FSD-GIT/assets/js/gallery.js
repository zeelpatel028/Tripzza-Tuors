
document.addEventListener('DOMContentLoaded', async () => {

    // --- Components Loading ---
    if (window.layoutEngine) {
        window.layoutEngine.load('navbar-container', 'components/navbar.html', () => {
            if (typeof initializeNavbar === 'function') initializeNavbar();
        });
        window.layoutEngine.load('footer-container', 'components/footer.html');
    }

    // --- Gallery Logic ---
    const galleryContainer = document.getElementById('galleryContainer');
    const filterContainer = document.getElementById('filterContainer');
    const totalPhotosSpan = document.getElementById('totalPhotos');
    let allPhotos = [];


    // Offcanvas Elements
    const offcanvasEl = document.getElementById('galleryOffcanvas');
    const offcanvas = offcanvasEl ? new bootstrap.Offcanvas(offcanvasEl) : null;
    const canvasImageContainer = document.getElementById('galleryOffcanvasGrid');
    const canvasDestination = document.getElementById('galleryOffcanvasTitle');
    const canvasDescription = document.getElementById('galleryDescription');

    // Fetch Photos from Supabase
    async function fetchPhotos() {
        if (!window.supabaseClient) {
            console.error("Supabase client not initialized");
            return;
        }

        if (!galleryContainer) return; // Silent return if container doesn't exist (e.g. on home page)

        try {
            galleryContainer.innerHTML = '<div class="text-center w-100 py-5"><i class="fas fa-spinner fa-spin fa-2x text-primary"></i></div>';

            const { data, error } = await window.supabaseClient
                .from('photo_gallery')
                .select('*')
                .order('created_at', { ascending: false });

            if (error) throw error;

            allPhotos = data || [];

            // Check for URL filter
            const urlParams = new URLSearchParams(window.location.search);
            const initialFilter = urlParams.get('filter');

            if (initialFilter) {
                const searchInput = document.getElementById('searchInput');
                if (searchInput) searchInput.value = initialFilter;

                const filtered = allPhotos.filter(p => {
                    const searchStr = `${p.category || ''} ${p.city_name || ''} ${p.title || ''}`.toLowerCase();
                    return searchStr.includes(initialFilter.toLowerCase());
                });
                renderGallery(filtered);
            } else {
                renderGallery(allPhotos);
            }

            if (totalPhotosSpan) totalPhotosSpan.innerText = allPhotos.length;

        } catch (err) {
            console.error("Error fetching photos:", err);
            galleryContainer.innerHTML = `<div class="text-center w-100 py-5 text-danger"><i class="fas fa-exclamation-circle me-2"></i>Failed to load gallery.</div>`;
        }
    }

    // Render Gallery Cards
    function renderGallery(photos) {
        galleryContainer.innerHTML = '';

        if (photos.length === 0) {
            galleryContainer.innerHTML = '<div class="text-center w-100 py-5 text-muted">No inspiration found.</div>';
            return;
        }

        photos.forEach((photo, index) => {
            const isLiked = isPhotoLiked(photo.g_id);
            const cardCol = document.createElement('div');
            cardCol.className = 'col-sm-6 col-md-4 col-xl-3';

            cardCol.innerHTML = `
                <div class="dribbble-card" data-id="${photo.g_id}">
                    <div class="card-figure" onclick="openPhotoDetails('${photo.g_id}')">
                        <img src="${window.fixImagePath(photo.img_url)}" alt="${photo.title}" loading="lazy" 
                             onerror="handleImageError(this, 'places')">
                        <div class="card-overlay">
                            <h5 class="text-truncate">${photo.title}</h5>
                        </div>
                        <div class="card-actions">
                             <button class="action-btn" onclick="shareImage(event, '${photo.g_id}')" title="Collection">
                                <i class="fas fa-folder-plus"></i>
                            </button>
                            <button class="action-btn like-trigger ${isLiked ? 'active' : ''}" onclick="toggleLike(event, '${photo.g_id}')" title="Like">
                                <i class="${isLiked ? 'fas' : 'far'} fa-heart"></i>
                            </button>
                        </div>
                    </div>
                    <div class="card-user-info">
                        <div class="user-details">
                            <img src="../assets/img/defaults/user.png" class="user-avatar" alt="User" 
                                 onerror="this.src='https://ui-avatars.com/api/?name=${encodeURIComponent(photo.uploaded_by || 'Guest')}&background=random'">
                            <span class="user-name">${photo.uploaded_by || 'Guest'}</span>
                        </div>
                    </div>
                </div>
            `;
            galleryContainer.appendChild(cardCol);
        });
    }

    // Likes (Local Storage)
    window.toggleLike = function (e, id) {
        e.stopPropagation();
        const likedIds = getLikedPhotos();
        const btn = e.currentTarget;
        const icon = btn.querySelector('i');

        if (likedIds.includes(id)) {
            const index = likedIds.indexOf(id);
            likedIds.splice(index, 1);
            if (icon) icon.className = 'far fa-heart';
            btn.classList.remove('active');
        } else {
            likedIds.push(id);
            if (icon) icon.className = 'fas fa-heart text-danger';
            btn.classList.add('active');

            // Heart pop animation
            if (icon) {
                icon.style.transform = 'scale(1.4)';
                setTimeout(() => icon.style.transform = 'scale(1)', 200);
            }
        }

        localStorage.setItem('tripzaa_liked_photos', JSON.stringify(likedIds));

        // Find all instances of this photo (on overlay and in info bar) and update them
        document.querySelectorAll(`.dribbble-card[data-id="${id}"]`).forEach(card => {
            const triggers = card.querySelectorAll('.like-trigger i, .stat-item i.fa-heart');
            const isNowLiked = likedIds.includes(id);
            triggers.forEach(i => {
                i.className = (isNowLiked ? 'fas' : 'far') + ' fa-heart' + (isNowLiked ? ' text-danger' : '');
            });
            // Update count (visual only for mock)
            const countSpan = card.querySelector('.stat-item span');
            if (countSpan) {
                let base = parseInt(countSpan.innerText);
                countSpan.innerText = isNowLiked ? base + 1 : base - 1;
            }
        });
    }

    function getLikedPhotos() {
        return JSON.parse(localStorage.getItem('tripzaa_liked_photos') || '[]');
    }

    function isPhotoLiked(id) {
        return getLikedPhotos().includes(id);
    }

    // Open Details Modal (Offcanvas)
    window.openPhotoDetails = function (id) {
        const photo = allPhotos.find(p => p.g_id === id);
        if (!photo || !offcanvas) return;

        if (canvasDestination) canvasDestination.innerText = photo.title;

        let descHtml = `<p class="mb-3 px-3"><i class="fas fa-map-pin me-2 text-primary"></i><strong>Location:</strong> ${photo.city_name || 'Global'}</p>`;
        if (photo.description) {
            descHtml += `<div class="bg-light p-3 mx-3 rounded-4"><p class="mb-0 small text-muted">${photo.description}</p></div>`;
        }
        if (canvasDescription) canvasDescription.innerHTML = descHtml;

        if (canvasImageContainer) {
            canvasImageContainer.innerHTML = `
                <div class="col-12 p-3">
                    <img src="${window.fixImagePath(photo.img_url)}" class="img-fluid rounded-4 shadow-sm" alt="${photo.title}">
                </div>
            `;
        }

        offcanvas.show();
    }

    // Search Logic
    const searchInput = document.getElementById('searchInput');
    if (searchInput) {
        searchInput.addEventListener('input', (e) => {
            const term = e.target.value.toLowerCase();
            const filtered = allPhotos.filter(p =>
                (p.title && p.title.toLowerCase().includes(term)) ||
                (p.city_name && p.city_name.toLowerCase().includes(term)) ||
                (p.category && p.category.toLowerCase().includes(term))
            );
            renderGallery(filtered);
        });
    }

    window.shareImage = function (e, id) {
        e.stopPropagation();
        alert("Saved to your collection! (Demo)");
    }

    // -- Initialize --
    await fetchPhotos();

    // --- Add Photo Logic ---
    const addPhotoForm = document.getElementById('addPhotoForm');
    if (addPhotoForm) {
        addPhotoForm.addEventListener('submit', async (e) => {
            e.preventDefault();

            const submitBtn = addPhotoForm.querySelector('button[type="submit"]');
            const originalText = submitBtn.innerText;

            const user = window.Auth ? window.Auth.getCurrentUser() : null;
            const photoData = {
                title: document.getElementById('photoTitle').value,
                img_url: document.getElementById('photoUrl').value,
                city_name: document.getElementById('photoCity').value,
                description: document.getElementById('photoDescription').value,
                uploaded_by: user ? user.name : 'Guest'
            };

            try {
                submitBtn.disabled = true;
                submitBtn.innerText = 'Sharing...';

                if (!window.supabaseClient) throw new Error("Supabase not initialized");

                const { error } = await window.supabaseClient
                    .from('photo_gallery')
                    .insert([photoData]);

                if (error) throw error;

                alert('Thank you for sharing your inspiration!');
                addPhotoForm.reset();

                // Close modal
                const modalEl = document.getElementById('addPhotoModal');
                const modal = bootstrap.Modal.getInstance(modalEl);
                if (modal) modal.hide();

                // Refresh gallery if on gallery page
                await fetchPhotos();

            } catch (err) {
                console.error('Error adding photo:', err);
                alert('Failed to add photo: ' + err.message);
            } finally {
                submitBtn.disabled = false;
                submitBtn.innerText = originalText;
            }
        });
    }

    // -- Handle URL Filter Param --
    const urlParams = new URLSearchParams(window.location.search);
    const urlFilter = urlParams.get('filter');
    if (urlFilter && filterContainer) {
        // Find matching pill
        const pills = filterContainer.querySelectorAll('.filter-pill');
        let found = false;
        pills.forEach(pill => {
            if (pill.getAttribute('data-filter').toLowerCase() === urlFilter.toLowerCase()) {
                pill.click();
                found = true;
            }
        });

        // If no direct matching pill, try searching
        if (!found) {
            const filtered = allPhotos.filter(p => {
                const searchStr = `${p.category || ''} ${p.city_name || ''} ${p.title || ''}`.toLowerCase();
                return searchStr.includes(urlFilter.toLowerCase());
            });
            renderGallery(filtered);

            // Highlight search input if we used generic search
            if (searchInput) {
                searchInput.value = urlFilter;
                searchInput.focus();
            }
        }

        // Clear param without reload to keep URL clean for user
        window.history.replaceState({}, document.title, window.location.pathname);
    }
});


