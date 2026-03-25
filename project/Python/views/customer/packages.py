import streamlit as st
import time
from views.utils import render_safe_image

def render_packages_list(db):
    # Get User
    user = st.session_state.get('user')

    col_head, col_filter = st.columns([2, 1])
    with col_head:
        st.header("🌍 Our Exclusive Packages")
    with col_filter:
        min_stars = st.selectbox("Minimum Service Grade ⭐", [0, 1, 2, 3, 4, 5], index=0, format_func=lambda x: f"{x}+ Stars" if x > 0 else "All Grades")
    
    st.write("Pick your next adventure from our hand-picked curated packages.")
    
    all_packages = db.get_all_packages()
    packages = [p for p in all_packages if int(p.get('hotel_stars', 3)) >= min_stars]
    
    if not packages:
        st.info("No packages available at the moment.")
        return

    # Grid Layout
    st.markdown("""
        <style>
            .pkg-img {
                height: 220px;
                width: 100%;
                object-fit: cover;
                border-radius: 12px;
                margin-bottom: 15px;
            }
        </style>
    """, unsafe_allow_html=True)

    for i in range(0, len(packages), 3):
        cols = st.columns(3)
        batch = packages[i:i+3]
        
        for j, pkg in enumerate(batch):
            with cols[j]:
                linked_hotel = db.get_hotel_by_package_id(pkg['p_id'])
                hotel_name = linked_hotel['hotel_name'] if linked_hotel else "Premium Hotel"
                
                with st.container(border=True):
                    img_url = pkg['image_url'] if pkg['image_url'] else "https://via.placeholder.com/400x300?text=Tripzza+Tours"
                    st.markdown(f'<img src="{img_url}" class="pkg-img">', unsafe_allow_html=True)
                    
                    # Title and Duration Badge
                    head_col, dur_col = st.columns([3, 1])
                    with head_col:
                        st.markdown(f"<h3 style='margin:0; font-size:1.2rem; color:#1e293b;'>{pkg['p_name']}</h3>", unsafe_allow_html=True)
                    with dur_col:
                        st.markdown(f"<div style='background:white; border:1.5px solid #1d4ed8; color:#1d4ed8; border-radius:10px; padding:2px 8px; font-weight:800; font-size:0.75rem; text-align:center;'>{pkg['nights']}N/{pkg['days']}D</div>", unsafe_allow_html=True)
                    
                    st.markdown(f"<div style='color:#64748b; font-size:0.85rem; margin-bottom:15px;'>📍 {pkg['nights']}N {pkg['p_city']}</div>", unsafe_allow_html=True)
                    
                    st.divider()
                    
                    # Icons Grid (2x2)
                    room_t = linked_hotel['room_type'] if linked_hotel and linked_hotel.get('room_type') else "Standard"
                    meal_p = linked_hotel['meal_plan'] if linked_hotel and linked_hotel.get('meal_plan') else "Breakfast"
                    
                    ic1, ic2 = st.columns(2)
                    with ic1:
                        st.markdown(f"<div style='display:flex; align-items:center; gap:8px; font-size:0.8rem; color:#475569; margin-bottom:10px;'>⭐ {pkg.get('hotel_stars', 3)} Star Hotel</div>", unsafe_allow_html=True)
                        st.markdown(f"<div style='display:flex; align-items:center; gap:8px; font-size:0.8rem; color:#475569;'>🍴 {meal_p}</div>", unsafe_allow_html=True)
                    with ic2:
                        st.markdown(f"<div style='display:flex; align-items:center; gap:8px; font-size:0.8rem; color:#475569; margin-bottom:10px;'>🛌 {room_t}</div>", unsafe_allow_html=True)
                        st.markdown(f"<div style='display:flex; align-items:center; gap:8px; font-size:0.8rem; color:#475569;'>🧩 {pkg['p_type']}</div>", unsafe_allow_html=True)
                    
                    st.write("")
                    st.markdown(f"<div style='display:flex; align-items:center; gap:10px;'><span style='font-size:1.2rem;'>🏢</span> <span style='font-weight:600; color:#0369a1;'>Stay at</span> <span style='font-weight:800; color:#1e293b;'>{hotel_name}</span></div>", unsafe_allow_html=True)
                    
                    # Price Area
                    pkg_price = float(pkg['per_person_price'] or 0)
                    hotel_price = float(linked_hotel['price'] or 0) if linked_hotel else 0
                    total_display_price = pkg_price + hotel_price
                    
                    st.markdown(f"""
                        <div style="margin-top:20px;">
                            <span style="font-size:2rem; font-weight:900; color:#1e293b;">₹{total_display_price:,.0f}</span>
                            <div style="color:#64748b; font-size:0.9rem; margin-top:-5px;">per person</div>
                        </div>
                    """, unsafe_allow_html=True)
                    
                    st.warning("Note: Transport and activity price not added this package", icon="ℹ️")
                    
                    if st.button("📅 Book Now", key=f"book_pkg_{pkg['p_id']}", type="primary", use_container_width=True):
                        st.session_state['booking_package_id'] = pkg['p_id']
                        st.rerun()

def render_package_details(db, package_id):
    package = db.get_package_details(package_id)
    itinerary = db.get_package_itinerary(package_id)
    
    if not package:
        st.error("Package not found.")
        if st.button("Back to Packages"):
            del st.session_state['selected_package_id']
            st.rerun()
        return

    if st.button("← Back"):
        del st.session_state['selected_package_id']
        st.rerun()

    c_left, c_right = st.columns([1, 1])
    
    with c_left:
        render_safe_image(package.get('image_url'))
            
    with c_right:
        st.title(package['p_name'])
        st.write(f"**📍 Location:** {package['p_city']}")
        st.write(f"**⏳ Duration:** {package['days']} Days / {package['nights']} Nights")
        st.write(f"**💰 Price:** ₹{package['per_person_price']:,.2f}")
        stars = "⭐" * int(package.get('hotel_stars', 3))
        st.write(f"**🏨 Hotel:** {package.get('hotel_type', 'Standard')} {stars}")
        st.write(f"**🍽️ Meals:** {package.get('meal_plan', 'Not Included')}")
        st.write(f"**🚗 Transport:** {package.get('transport_type', 'Not specified')}")

    st.divider()
    
    st.subheader("📝 Description")
    st.write(package['description'])
    
    st.divider()

    st.subheader("📅 Itinerary")
    if itinerary:
        for item in itinerary:
            with st.expander(f"Day {item['day_number']}: {item['day_title']}"):
                st.write(item['activity_details'])
    else:
        st.info("Itinerary details coming soon.")

    st.divider()
    
    st.subheader("Ready to go?")
    with st.form("booking_form"):
        st.write("Start your journey here!")
        travel_date = st.date_input("Select Booking Date")
        if st.form_submit_button("Proceed to Booking ➔", type="primary", use_container_width=True):
             st.session_state['booking_package_id'] = package_id
             st.rerun()

        # if submitted:
        #     user_id = st.session_state['user']['u_id']
        #     # Only pass user_id, package_id, date. Name is fetched from profile/users table via ID or ignored for now.
        #     success, msg = db.create_initial_booking(user_id, package_id, travel_date)
        #     if success:
        #         st.success("Booking Initiated! Check 'My Bookings'.")
        #         time.sleep(2)
        #     else:
        #         st.error(msg)
