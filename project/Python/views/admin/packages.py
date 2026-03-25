import streamlit as st
import pandas as pd
from views.utils import render_safe_image

def render_admin_packages(db):
    st.title("Inventory & Packages 📦")
    st.write("Create and manage your travel catalog and pricing.")
    st.divider()
    
    tab1, tab2 = st.tabs(["✨ Create New Journey", "📋 Active Inventory"])
    
    with tab1:
        with st.form("add_package_form", border=True):
            st.subheader("🏮 Basic Information")
            c1, c2 = st.columns(2)
            with c1:
                name = st.text_input("Name of Adventure", placeholder="e.g. Majestic Maldives Getaway")
                category = st.selectbox("Market Category", ["International", "Domestic", "Weekend Header"])
                city = st.text_input("Destination City", placeholder="e.g. Male")
            
            with c2:
                pkg_type = st.selectbox("Experience Type", ["Honeymoon", "Adventure", "Family", "Solo", "Religious"])
                price = st.number_input("Base Price (₹ per person)", min_value=0.0, step=500.0)
                country = st.text_input("Country", value="India")
            
            st.divider()
            st.subheader("#### 🕒 Duration & Logistics")
            col_d1, col_d2, col_d3 = st.columns(3)
            with col_d1:
                days = st.number_input("Days", min_value=1, step=1, value=3)
                nights = st.number_input("Nights", min_value=0, step=1, value=2)
                transport = st.text_input("Transport Provided", value="SIC Transfers")
            with col_d2:
                hotel_name = st.text_input("Hotel Name", value="Premium Regency")
                meal = st.selectbox("Meal Plan", ["Breakfast Only", "Half Board", "Full Board", "All Inclusive"], index=0)
                hotel_stars = st.selectbox("Hotel Stars ⭐", [1, 2, 3, 4, 5], index=2)
            with col_d3:
                room_type = st.selectbox("Room Category", ["Standard", "Deluxe", "Suite", "Villa"], index=0)
                total_rooms = st.number_input("Available Inventory (Rooms)", min_value=1, value=10)
                h_price = st.number_input("Hotel Base Price (₹)", min_value=0.0, step=100.0)
            
            st.divider()
            st.subheader("#### 🖼️ Media & Additional Specs")
            c_m1, c_m2 = st.columns(2)
            with c_m1:
                img = st.text_input("Package Banner URL", placeholder="https://...")
                h_img = st.text_input("Hotel Gallery Image URL", placeholder="https://...")
            with c_m2:
                ex_req = st.text_input("Extra Hotel Req.", placeholder="e.g. Near Beach")
                h_details = st.text_area("Hotel Narrative Details", placeholder="Special features of this hotel...")

            desc = st.text_area("Package Narrative", placeholder="Write a compelling story about this trip...")
            
            submitted = st.form_submit_button("🚀 Publish Package & Hotel", use_container_width=True, type="primary")
            if submitted:
                if name and city and price:
                    success, msg = db.add_package_admin(
                        name, category, pkg_type, city, days, nights, price, desc, 
                        hotel_name, meal, transport, img, hotel_stars,
                        total_rooms, room_type, h_img, h_price, ex_req, h_details
                    )
                    if success:
                        st.success(f"🎉 {msg}")
                        st.balloons()
                    else:
                        st.error(msg)
                else:
                    st.warning("Please fill required fields (Name, City, Price)")
                    
    with tab2:
        packages = db.get_all_packages()
        if packages:
            for p in packages:
                with st.container(border=True):
                    c_img, c_info, c_acts = st.columns([1.5, 3, 1])
                    
                    with c_img:
                        img_path = p.get('image_url') or "https://via.placeholder.com/150x100"
                        render_safe_image(img_path)
                    
                    with c_info:
                        stars = "⭐" * int(p.get('hotel_stars', 3))
                        st.subheader(f"{p['p_name']}")
                        st.write(f"Grade: {stars}")
                        st.write(f"📍 **{p['p_city']}** | {p['days']}D/{p['nights']}N")
                        st.write(f"💰 **₹{p['per_person_price']:,.0f}** / person")
                        st.caption(f"Category: {p['category']} • Type: {p['p_type']}")
                    
                    with c_acts:
                        if st.button("🗑️ Remove", key=f"del_pkg_{p['p_id']}", use_container_width=True):
                            if db.delete_package_admin(p['p_id']):
                                st.success("Removed!")
                                st.rerun()
                            else:
                                st.error("Failed")
                        
                        with st.expander("📝 Desc"):
                            st.write(p['description'])
        else:
            st.info("Your catalog is currently empty.")
