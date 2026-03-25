import sys
sys.dont_write_bytecode = True

import streamlit as st

from database.manager import DBManager
from views.customer.auth import show_auth_page
from views.customer.dashboard import show_dashboard
from views.admin.dashboard import show_admin_dashboard

# --- DATABASE INITIALIZATION ---
@st.cache_resource
def get_db():
    return DBManager()

db = get_db()

st.set_page_config(page_title="Tripzza Tours", layout="wide", page_icon="✈️")

# --- GLOBAL CSS INJECTION ---
st.markdown("""
<style>
    @import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&display=swap');
    
    html, body, [class*="css"] {
        font-family: 'Outfit', sans-serif;
    }

    /* Modern Light Theme Variables */
    :root {
        --primary: #FF7300;
        --secondary: #00D2FF;
        --bg-light: #F8F9FA;
        --card-bg: #FFFFFF;
        --border-color: #E9ECEF;
    }

    /* Button Styling */
    div.stButton > button {
        border-radius: 10px;
        font-weight: 600;
        transition: all 0.2s ease-in-out;
    }
    
    div.stButton > button:hover {
        border-color: var(--primary);
        color: var(--primary);
        transform: translateY(-1px);
    }
    
    /* Primary Action Buttons */
    div.stButton > button[kind="primary"] {
        background: linear-gradient(135deg, #FF7300 0%, #FF4500 100%);
        border: none;
        color: white;
    }
</style>
""", unsafe_allow_html=True)

def main():
    if 'user' not in st.session_state:
        st.session_state['user'] = None

    if st.session_state['user']:
        # Dashboard Checking
        user = st.session_state['user']
        if user.get('role') == 'admin':
            show_admin_dashboard(db)
        elif 'booking_package_id' in st.session_state:
            from views.customer.booking_process import render_booking_wizard
            render_booking_wizard(db)
        else:
            show_dashboard(db) 
    else:
        # Login/Signup Page
        show_auth_page(db)

@st.cache_data(ttl=3600)  # Run once per hour per session/deployment
def run_background_tasks(_db):
    return _db.process_expired_bookings()

if __name__ == "__main__":
    run_background_tasks(db)
    main()
