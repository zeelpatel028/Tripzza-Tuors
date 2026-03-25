
document.addEventListener('DOMContentLoaded', () => {
    const sidebarContainer = document.getElementById('sidebar-container');
    if (!sidebarContainer) return;

    const currentPath = window.location.pathname;
    const page = currentPath.split('/').pop();

    const menuItems = [
        { name: 'Dashboard', icon: 'fa-tachometer-alt', link: 'dashboard.html' },
        { name: 'Requests', icon: 'fa-paper-plane', link: 'requests.html' },
        { name: 'Bookings', icon: 'fa-ticket-alt', link: 'bookings.html' },
        { name: 'Users', icon: 'fa-users', link: 'users.html' },
        { name: 'Packages', icon: 'fa-box', link: 'packages.html' },
        { name: 'Gallery', icon: 'fa-image', link: 'gallery.html' },
        { name: 'Analytics', icon: 'fa-chart-pie', link: 'analytics.html' },
        { name: 'Transactions', icon: 'fa-credit-card', link: 'transactions.html' }
    ];

    let html = `
        <div class="sidebar d-flex flex-column" id="adminSidebar">
            <div class="sidebar-header">
                <div class="logo-container">
                    <img src="${(window.layoutEngine ? window.layoutEngine.basePath : '../../') + 'assets/images/tripzaa.png'}" alt="Logo" class="sidebar-logo">
                    <span class="brand-name">Tripzza</span>
                </div>
                <button class="toggle-btn" id="sidebarToggle">
                    <i class="fas fa-angle-double-left"></i>
                </button>
            </div>
            <div class="sidebar-body">
                <ul class="nav flex-column">
    `;

    menuItems.forEach(item => {
        const isActive = page === item.link ? 'active' : '';
        html += `
            <li class="nav-item">
                <a href="${item.link}" class="nav-link ${isActive}" title="${item.name}">
                    <i class="fas ${item.icon}"></i>
                    <span class="nav-text">${item.name}</span>
                </a>
            </li>
        `;
    });

    html += `
                </ul>
            </div>
            <div class="sidebar-footer">
                <a href="../../index.html" class="nav-link" title="View Website">
                    <i class="fas fa-external-link-alt"></i>
                    <span class="nav-text">View Website</span>
                </a>
                <button class="nav-link logout-btn text-danger" onclick="logoutAdmin()" title="Logout">
                    <i class="fas fa-sign-out-alt"></i>
                    <span class="nav-text">Logout</span>
                </button>
            </div>
        </div>
    `;

    sidebarContainer.innerHTML = html;

    // Toggle functionality
    const toggleBtn = document.getElementById('sidebarToggle');
    const sidebar = document.getElementById('adminSidebar');

    // Check local storage for preference
    if (localStorage.getItem('sidebarCollapsed') === 'true') {
        sidebar.classList.add('collapsed');
        sidebarContainer.classList.add('collapsed'); // Apply to container too
    }

    if (toggleBtn) {
        toggleBtn.addEventListener('click', () => {
            sidebar.classList.toggle('collapsed');
            sidebarContainer.classList.toggle('collapsed'); // Ensure container also toggles
            const contentArea = document.querySelector('.flex-grow-1');
            if (contentArea) contentArea.classList.toggle('sidebar-collapsed');

            const isCollapsed = sidebar.classList.contains('collapsed');
            localStorage.setItem('sidebarCollapsed', isCollapsed);
        });
    }
});

function logoutAdmin() {
    localStorage.removeItem('tripzaa_current_user');
    window.location.href = '../../pages/login.html';
}


