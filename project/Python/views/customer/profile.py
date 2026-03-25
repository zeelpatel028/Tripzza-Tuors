import streamlit as st
from datetime import datetime, date
from views.utils import format_datetime, ensure_date

def render_profile(db):
    user_session = st.session_state['user']
    u_id = user_session.get('u_id')
    
    # Fetch fresh data from DB
    user_data = db.get_user_by_id(u_id)
    if not user_data:
        st.error("Unable to load profile data. Please try again.")
        return

    st.title("👤 My Profile")
    st.write("Manage your personal details and travel documentation.")
    st.divider()

    # Custom styling for profile sections
    st.markdown("""
        <style>
            .profile-header {
                background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
                color: white;
                padding: 30px;
                border-radius: 15px;
                margin-bottom: 25px;
                display: flex;
                align-items: center;
                gap: 20px;
            }
            .section-label {
                font-size: 0.8rem;
                font-weight: 700;
                color: #64748b;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 15px;
                display: block;
            }
            .doc-card {
                background: #f8fafc;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 20px;
            }
        </style>
    """, unsafe_allow_html=True)

    # Profile Hero Section
    st.markdown(f"""
        <div class="profile-header">
            <div style="background:#ff6700; width:60px; height:60px; border-radius:50%; display:flex; align-items:center; justify-content:center; font-size:1.5rem; font-weight:800;">
                {user_data.get('full_name', 'U')[0].upper() if user_data.get('full_name') else 'U'}
            </div>
            <div>
                <h2 style="margin:0; color:white;">{user_data.get('full_name', 'Traveler')}</h2>
                <p style="margin:0; opacity:0.7; font-size:0.9rem;">{user_data.get('email')} • Member since {format_datetime(user_data.get('add_time'), '%Y') if user_data.get('add_time') else '2024'}</p>
            </div>
        </div>
    """, unsafe_allow_html=True)

    with st.form("profile_form"):
        col1, col2 = st.columns([1, 1], gap="large")

        with col1:
            with st.container(border=True):
                st.markdown('<span class="section-label">👤 Core Identity</span>', unsafe_allow_html=True)
                new_name = st.text_input("Full Name", value=user_data.get('full_name', ''), help="Your legal name for travel bookings")
                
                p_col1, p_col2 = st.columns(2)
                with p_col1:
                    new_phone = st.text_input("📞 Mobile Number", value=user_data.get('phone', ''))
                    new_gender = st.selectbox("🚻 Gender", ["Male", "Female", "Other", "Prefer not to say"], 
                                             index=["Male", "Female", "Other", "Prefer not to say"].index(user_data.get('gender', 'Male')) if user_data.get('gender') in ["Male", "Female", "Other", "Prefer not to say"] else 0)
                with p_col2:
                    current_dob = ensure_date(user_data.get('dob'))
                    if not current_dob: current_dob = date(1990, 1, 1)
                    new_dob = st.date_input("📅 Date of Birth", 
                                            value=current_dob,
                                            min_value=date(1900, 1, 1),
                                            max_value=date.today())
                    st.caption("Required for Airline verification")
            
            st.write("")
            with st.container(border=True):
                st.markdown('<span class="section-label">🏠 Residential Details</span>', unsafe_allow_html=True)
                new_address = st.text_area("Street Address", value=user_data.get('address', ''), height=80, placeholder="Flat/House No., Building, Area")
                
                a_col1, a_col2 = st.columns(2)
                with a_col1:
                    new_city = st.text_input("🏙️ City", value=user_data.get('city', ''))
                with a_col2:
                    new_state = st.text_input("🗺️ State/Province", value=user_data.get('state', ''))

        with col2:
            with st.container(border=True):
                st.markdown('<span class="section-label">🛂 Identity Assets</span>', unsafe_allow_html=True)
                
                st.markdown("**🛡️ National Documentation**")
                new_aadhaar = st.text_input("🆔 Aadhaar Number", value=user_data.get('aadhaar_number', ''), placeholder="XXXX XXXX XXXX")
                new_pan = st.text_input("💳 PAN Card Number", value=user_data.get('pan_number', ''), placeholder="ABCDE1234F")
                
                st.write("")
                st.markdown("**✈️ International Passport**")
                new_passport_num = st.text_input("📖 Passport Number", value=user_data.get('passport_number', ''), placeholder="P1234567")
                
                current_expiry = ensure_date(user_data.get('passport_expiry'))
                if not current_expiry: current_expiry = datetime.now().date()
                new_passport_expiry = st.date_input("⏳ Passport Expiry", value=current_expiry)
                
                if new_passport_expiry < datetime.now().date():
                    st.warning("⚠️ Your passport appears to be expired.")

        st.divider()
        b_col1, b_col2, b_col3 = st.columns([1, 1, 1])
        with b_col2:
            if st.form_submit_button("💾 Save Profile Changes", use_container_width=True, type="primary"):
                update_data = {
                    'full_name': new_name,
                    'phone': new_phone,
                    'dob': new_dob,
                    'gender': new_gender,
                    'address': new_address,
                    'city': new_city,
                    'state': new_state,
                    'aadhaar_number': new_aadhaar,
                    'pan_number': new_pan,
                    'passport_number': new_passport_num,
                    'passport_expiry': new_passport_expiry
                }
                success, msg = db.update_user_profile(u_id, update_data)
                if success:
                    st.success(msg)
                    # Update session state as well for immediate UI reflect in sidebar
                    st.session_state['user']['full_name'] = new_name
                    st.session_state['user']['phone'] = new_phone
                    st.rerun()
                else:
                    st.error(msg)

    st.info("🔒 Your sensitive documents are encrypted and only used for airline/hotel bookings.")
