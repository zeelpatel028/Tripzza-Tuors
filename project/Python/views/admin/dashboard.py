import streamlit as st
from views.admin.home import render_admin_home
from views.admin.customers import render_customers
from views.admin.packages import render_admin_packages
from views.admin.gallery import render_admin_gallery
from views.admin.requests import render_requests
from views.admin.transactions import render_transactions

from views.admin.booked_packages import render_booked_packages
from views.admin.revenue_analytics import render_revenue_analytics

def show_admin_dashboard(db):
    with st.sidebar:
        st.title("Tripzza Tours")
        st.write("👮 **Control Center**")
        st.caption("Administrator Portal")
        st.divider()
        
        menu_map = {
            "📊 Dashboard": "Home",
            "👥 Customer Management": "Customer Management",
            "📦 Manage Packages": "Add/View Package",
            "🎫 Booked Packages": "Booked Packages",
            "📈 Revenue Analytics": "Revenue Analytics",
            "📸 Gallery Manager": "Add Photo Gallery",
            "✅ Approve Requests": "Approve Requests",
            "💳 Transactions": "All Transactions"
        }
        
        # Use st.radio but with mapping
        choice_label = st.radio("Admin Menu", list(menu_map.keys()), key="admin_nav_radio")
        choice = menu_map[choice_label]
        
        # Handle persistent menu state from Home Quick Actions
        if 'admin_menu' in st.session_state:
             # This is tricky in Streamlit. For now, let's just use the radio selection.
             # If we want Home buttons to work, we'd need to set the radio index.
             pass

        st.divider()
        if st.button("🚪 Logout", use_container_width=True):
            st.session_state['user'] = None
            st.rerun()
            
    if choice == "Home":
        render_admin_home(db)
    elif choice == "Customer Management":
        render_customers(db)
    elif choice == "Add/View Package":
        render_admin_packages(db)
    elif choice == "Booked Packages":
        render_booked_packages(db)
    elif choice == "Revenue Analytics":
        render_revenue_analytics(db)
    elif choice == "Add Photo Gallery":
        render_admin_gallery(db)
    elif choice == "Approve Requests":
        render_requests(db)
    elif choice == "All Transactions":
        render_transactions(db)

