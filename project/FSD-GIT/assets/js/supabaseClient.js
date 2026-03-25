
// Initialize Supabase Client
// Credentials provided by user
const SUPABASE_URL = 'https://pihmczncaqiuelzplxhe.supabase.co';
const SUPABASE_KEY = 'sb_publishable_E1sM_2kAUWt8VoDz1RRong_CxsF_AR-'; // Publishable Key

let supabaseClient = null;

if (!SUPABASE_URL || !SUPABASE_KEY || SUPABASE_URL.includes('your-project-url')) {
    console.error('Supabase keys are missing or invalid! Please check js/supabaseClient.js');
}

if (typeof supabase !== 'undefined') {
    try {
        supabaseClient = supabase.createClient(SUPABASE_URL, SUPABASE_KEY);
        console.log('Supabase Client Initialized');
    } catch (e) {
        console.error('Failed to initialize Supabase client:', e);
    }
} else {
    console.error('Supabase library not found. Ensure @supabase/supabase-js is loaded.');
}

// Expose to window for global access
window.supabaseClient = supabaseClient;

// --- Global Supabase Error Handler ---
window.handleSupabaseError = function (error, context = 'Supabase Operation') {
    if (!error) return;

    console.error(`[${context}] Error:`, error);

    // Provide User Feedback via Toast or Console (depending on UI lib available)
    // Here we use a simple console warning or a custom event dispatch
    const errorMsg = error.message || "An unknown error occurred";

    // Check network issues
    if (errorMsg.includes('Failed to fetch') || !navigator.onLine) {
        showConnectionBanner(false);
        return;
    }

    // Optional: Integrate with a toast library if available (e.g. Bootstrap Toasts)
    // alert(`Error: ${errorMsg}`); // Too intrusive, avoid alert unless critical
};

// --- Connection Status check ---
window.checkSupabaseConnection = async function () {
    if (!supabaseClient) return false;
    try {
        const { count, error } = await supabaseClient
            .from('user') // Use a lightweight table or query
            .select('*', { count: 'exact', head: true });

        if (error) throw error;
        return true;
    } catch (e) {
        console.warn("Connection check failed:", e);
        return false;
    }
};

// --- Network Status Listener ---
function showConnectionBanner(isOnline) {
    let banner = document.getElementById('connection-banner');
    if (!banner) {
        banner = document.createElement('div');
        banner.id = 'connection-banner';
        banner.style.position = 'fixed';
        banner.style.bottom = '0';
        banner.style.left = '0';
        banner.style.width = '100%';
        banner.style.padding = '10px';
        banner.style.textAlign = 'center';
        banner.style.zIndex = '9999';
        banner.style.transition = 'transform 0.3s ease';
        document.body.appendChild(banner);
    }

    if (isOnline) {
        banner.style.backgroundColor = '#28a745';
        banner.style.color = 'white';
        banner.innerText = 'Back Online';
        setTimeout(() => {
            banner.style.transform = 'translateY(100%)';
        }, 3000);
    } else {
        banner.style.backgroundColor = '#dc3545';
        banner.style.color = 'white';
        banner.innerHTML = '<i class="fas fa-wifi-slash me-2"></i> You are offline. Changes may not be saved.';
        banner.style.transform = 'translateY(0)';
    }
}

window.addEventListener('online', () => showConnectionBanner(true));
window.addEventListener('offline', () => showConnectionBanner(false));

// Initial Check
if (!navigator.onLine) showConnectionBanner(false);


