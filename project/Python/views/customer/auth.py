import streamlit as st
import time
from datetime import datetime
from views.utils import validate_email, validate_phone, validate_password, validate_name

def show_auth_page(db):
    st.title("Tripzza Tours")
    st.subheader("Your gateway to extraordinary adventures.")

    # Centered container using columns
    _, col_auth, _ = st.columns([1, 2, 1])
    
    with col_auth:
        tab_login, tab_signup = st.tabs(["🔐 Login", "📝 Register"])

        with tab_login:
            with st.form("login_form"):
                st.write("### Sign In")
                email = st.text_input("Email Address", placeholder="e.g. wanderer@example.com")
                password = st.text_input("Password", type="password", placeholder="••••••••")
                submitted = st.form_submit_button("Sign In to Journey", use_container_width=True)
                
                if submitted:
                    if not email or not password:
                        st.error("Missing credentials.")
                    elif email == "admin@tripzza.com" and password == "admin":
                        st.session_state['user'] = {
                            'role': 'admin', 
                            'email': 'admin@tripzza.com', 
                            'u_id': 'admin-001', 
                            'full_name': 'Administrator'
                        }
                        st.success("Authorized! Redirecting...")
                        time.sleep(1)
                        st.rerun()
                    else:
                        success, result = db.verify_user(email, password)
                        if success:
                            st.session_state['user'] = result
                            st.success(f"Welcome back, {result.get('full_name', 'Traveler')}!")
                            time.sleep(1)
                            st.rerun()
                        else:
                            st.error(result)

        with tab_signup:
            with st.form("signup_form"):
                st.write("### Create Account")
                new_full_name = st.text_input("Full Name", placeholder="Enter your full name")
                new_email = st.text_input("Email", placeholder="e.g. explorer@travel.com")
                new_phone = st.text_input("Mobile Number", placeholder="10-digit mobile number")
                new_pass = st.text_input("Create Password", type="password", placeholder="Minimum 8 characters")
                confirm_pass = st.text_input("Confirm Password", type="password", placeholder="Repeat your password")
                signup_submitted = st.form_submit_button("Create My Account", use_container_width=True)
                
                if signup_submitted:
                    if not new_full_name:
                        st.error("Full name is required.")
                    elif not new_email:
                        st.error("Email address is required.")
                    elif not validate_email(new_email):
                        st.error("Invalid email format. Please enter a valid email.")
                    elif not new_phone:
                        st.error("Mobile number is required.")
                    elif not validate_phone(new_phone):
                        st.error("Invalid mobile number. Please enter a 10-digit numeric value.")
                    elif not new_pass:
                        st.error("Password is required.")
                    else:
                        is_valid_pass, pass_msg = validate_password(new_pass)
                        if not is_valid_pass:
                            st.error(pass_msg)
                        elif new_pass != confirm_pass:
                            st.error("Passwords do not match.")
                        else:
                            success, msg = db.create_user(new_full_name, new_email, new_pass, new_phone)
                            if success:
                                st.success("Registration complete! You can now log in.")
                            else:
                                st.error(msg)
