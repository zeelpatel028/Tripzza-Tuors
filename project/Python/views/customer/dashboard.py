import streamlit as st
from views.customer.home import render_home, render_favorites, render_contact, render_about
from views.customer.packages import render_packages_list, render_package_details
from views.customer.bookings import render_my_bookings
from views.customer.gallery import render_gallery
from views.customer.services import render_services
from views.customer.notifications import render_notifications
from views.customer.custom_package import render_custom_package
from views.customer.profile import render_profile

def show_dashboard(db):
    user = st.session_state['user']
    
    # --- Sidebar ---
    with st.sidebar:
        st.title("Tripzza Tours")
        st.write(f"Logged in as: **{user.get('full_name', 'User')}**")
        st.caption(user.get('email', ''))
        st.divider()
        
        menu_options = {
            "🏠 Home": "Home",
            "👤 My Profile": "Profile",
            "📦 Packages": "Packages",
            "✨ Custom Package": "Custom Package",
            "🌍 Services": "Services",
            "📸 Photo Gallery": "Photo Gallery",
            "🎫 My Bookings": "My Bookings",
            "🔔 Notifications": "Notifications",
            "📞 Contact Us": "Contact Us",
            "📖 About Us": "About Us"
        }
        
        choice = st.radio("Navigation", list(menu_options.keys()))
        choice = menu_options[choice]
        
        st.divider()
        if st.button("🚪 Logout", use_container_width=True):
            st.session_state['user'] = None
            if 'selected_package_id' in st.session_state:
                del st.session_state['selected_package_id']
            st.rerun()

    # Routing logic
    if choice == "Profile":
        render_profile(db)
    elif choice == "Home":
        render_home(db)
    elif choice == "Packages":
        if 'selected_package_id' in st.session_state:
            render_package_details(db, st.session_state['selected_package_id'])
        else:
            render_packages_list(db)
    elif choice == "Custom Package":
        render_custom_package(db, user)
    elif choice == "Services":
        render_services(db)
    elif choice == "Photo Gallery":
         render_gallery(db)
    elif choice == "My Bookings":
         render_my_bookings(db)
    elif choice == "Notifications":
        render_notifications(db, user)
    elif choice == "Contact Us":
        render_contact(db)
    elif choice == "About Us":
        render_about()

