import streamlit as st
import time
from views.utils import render_safe_image

def render_home(db):
    # Centered Header with Local Logo and Text
    base_col1, base_mid, base_col2 = st.columns([0.5, 3, 0.5])
    with base_mid:
        l_col, t_col = st.columns([1, 3])
        with l_col:
            st.image("uploads/logo.png", width=100)
        with t_col:
            st.markdown("<h1 style='margin-top: 10px; color: #1e293b; font-family: \"Outfit\", sans-serif; font-size: 3.5rem;'>Tripzza Tours</h1>", unsafe_allow_html=True)
    
    # Tagline
    st.write("<div style='text-align:center; color:#64748b; font-size:1.1rem; margin-top:-10px;'>Curating the world's most breathtaking journeys, tailored for you.</div>", unsafe_allow_html=True)
    st.write("<br>", unsafe_allow_html=True)
    
    col_cta1, col_cta2, col_cta3 = st.columns([1, 1, 1])
    with col_cta2:
        if st.button("✨ START EXPLORING ADVENTURES", type="primary", use_container_width=True):
            st.session_state['selected_item'] = 'Packages'
            st.rerun()

    st.divider()
    
    # Featured Destinations
    st.header("🔥 Trending Destinations")
    st.write("Handpicked top-rated experiences for this season.")
    
    st.markdown("""
        <style>
            .trending-img {
                height: 200px;
                width: 100%;
                object-fit: cover;
                border-radius: 12px;
                margin-bottom: 15px;
            }
        </style>
    """, unsafe_allow_html=True)

    all_pkgs = db.get_all_packages()
    trending = sorted(all_pkgs, key=lambda x: x.get('hotel_stars', 0), reverse=True)[:3]
    
    if trending:
        cols = st.columns(3)
        for i, pkg in enumerate(trending):
            with cols[i]:
                linked_hotel = db.get_hotel_by_package_id(pkg['p_id'])
                hotel_name = linked_hotel['hotel_name'] if linked_hotel else "Premium Hotel"
                
                with st.container(border=True):
                    img = pkg.get('image_url') or "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=600&h=400"
                    st.markdown(f'<img src="{img}" class="trending-img">', unsafe_allow_html=True)
                    
                    # Title and Badge
                    h_col, b_col = st.columns([3, 1])
                    with h_col:
                        st.markdown(f"<h4 style='margin:0; font-size:1.1rem; color:#1e293b;'>{pkg['p_name']}</h4>", unsafe_allow_html=True)
                    with b_col:
                        st.markdown(f"<div style='border:1px solid #1d4ed8; color:#1d4ed8; border-radius:8px; padding:1px 5px; font-weight:800; font-size:0.65rem; text-align:center;'>{pkg['nights']}N/{pkg['days']}D</div>", unsafe_allow_html=True)
                    
                    st.markdown(f"<div style='color:#64748b; font-size:0.8rem; margin-bottom:10px;'>📍 {pkg['p_city']}</div>", unsafe_allow_html=True)
                    
                    st.divider()
                    
                    # Features
                    meal_p = linked_hotel['meal_plan'] if linked_hotel and linked_hotel.get('meal_plan') else "Breakfast"
                    room_t = linked_hotel['room_type'] if linked_hotel and linked_hotel.get('room_type') else "Standard"
                    st.markdown(f"""
                        <div style='display:grid; grid-template-columns: 1fr 1fr; gap:8px; font-size:0.75rem; color:#475569;'>
                            <div>⭐ {pkg.get('hotel_stars', 3)} Star</div>
                            <div>🛌 {room_t}</div>
                            <div>🍴 {meal_p}</div>
                            <div>🧩 {pkg['p_type']}</div>
                        </div>
                    """, unsafe_allow_html=True)
                    
                    # Price Area
                    st.markdown(f"""
                        <div style="margin-top:15px;">
                            <span style="font-size:1.5rem; font-weight:900; color:#1e293b;">₹{float(pkg['per_person_price']):,.0f}</span>
                            <div style="color:#64748b; font-size:0.8rem; margin-top:-5px;">per person</div>
                        </div>
                    """, unsafe_allow_html=True)
                    
                    if st.button("Explore Adventure", key=f"trend_pkg_{pkg['p_id']}", use_container_width=True):
                        st.session_state['selected_package_id'] = pkg['p_id']
                        st.session_state['selected_item'] = 'Packages'
                        st.rerun()
    else:
        st.info("Trending adventures will appear here soon.")

    st.divider()
    
    # Values Section
    st.subheader("💎 Why Travelers Choose Tripzza")
    wc1, wc2, wc3 = st.columns(3)
    
    features = [
        {"icon": "🛡️", "title": "Secure Assets", "desc": "Enterprise-grade encryption for all bookings and payments."},
        {"icon": "💁", "title": "Concierge Support", "desc": "Our dedicated team follows you on every step of your journey."},
        {"icon": "🌟", "title": "Curated Luxury", "desc": "We only index destinations that meet our 45-point quality audit house."}
    ]
    
    for i, f in enumerate(features):
        with [wc1, wc2, wc3][i]:
            with st.container(border=True):
                st.write(f"## {f['icon']}")
                st.write(f"**{f['title']}**")
                st.write(f"{f['desc']}")

def render_favorites(db):
    st.header("My Global Wishlist ❤️")
    st.write("Curate your future memories and dream expeditions.")
    
    if 'favorites' not in st.session_state: st.session_state['favorites'] = set()
    if 'photo_favorites' not in st.session_state: st.session_state['photo_favorites'] = set()

    fav_ids = st.session_state['favorites']
    
    t1, t2 = st.tabs(["🎒 Package Wishlist", "📸 Visual Assets"])
    
    with t1:
        if not fav_ids:
            st.info("Your wishlist is currently empty. Start exploring our curations!")
        else:
            all_packages = db.get_all_packages()
            fav_packages = [p for p in all_packages if p['p_id'] in fav_ids]
            
            for pkg in fav_packages:
                with st.container(border=True):
                    ic1, ic2 = st.columns([1, 4])
                    with ic1:
                        render_safe_image(pkg.get('image_url'), fallback_url='https://via.placeholder.com/400x300?text=Package')
                    with ic2:
                        st.subheader(pkg['p_name'])
                        st.write(f"📍 {pkg['p_city']} • ₹{float(pkg['per_person_price']):,.0f}")
                    
                    fc1, fc2, fc3 = st.columns([1, 1, 4])
                    with fc1:
                         if st.button("💔 Purge", key=f"rm_fav_{pkg['p_id']}", use_container_width=True):
                             st.session_state['favorites'].remove(pkg['p_id'])
                             st.rerun()
                    with fc2:
                         if st.button("👁️ View", key=f"view_fav_pkg_{pkg['p_id']}", type="primary", use_container_width=True):
                             st.session_state['selected_package_id'] = pkg['p_id']
                             st.session_state['selected_item'] = 'Packages'
                             st.rerun()

    with t2:
        photo_fav_ids = st.session_state.get('photo_favorites', set())
        if not photo_fav_ids:
            st.info("No visual assets favorited yet.")
        else:
            all_photos = db.get_all_photos()
            fav_photos = [p for p in all_photos if p['g_id'] in photo_fav_ids]
            
            for i in range(0, len(fav_photos), 3):
                cols = st.columns(3)
                batch = fav_photos[i:i+3]
                for j, photo in enumerate(batch):
                    with cols[j]:
                        with st.container(border=True):
                            img = photo.get('img_url') or photo.get('image_url')
                            render_safe_image(img, fallback_url="https://via.placeholder.com/300")
                            st.write(f"**{photo['title']}**")
                            if st.button("💔 Drop", key=f"rm_fav_photo_{photo['g_id']}", use_container_width=True):
                                st.session_state['photo_favorites'].remove(photo['g_id'])
                                st.rerun()

def render_contact(db):
    st.header("Let's Connect 🛜")
    st.write("Our globally distributed team is always within reach.")
    
    col1, col2 = st.columns([1, 1.5])
    
    with col1:
        st.write("#### 🏢 Global Headquarters")
        reach_out = [
            {"icon": "📍", "label": "Main Office", "val": "123, Travel Hub, Ahmedabad, India"},
            {"icon": "📧", "label": "Cloud Reach", "val": "admin@tripzza.com"},
            {"icon": "📱", "label": "Direct Dial", "val": "+91 6353807407"}
        ]
        for r in reach_out:
            with st.container(border=True):
                st.write(f"{r['icon']} **{r['label']}**")
                st.write(r['val'])
        
        st.success("🕒 Current Response Latency: < 2 Hours")

    with col2:
        st.write("#### 📩 Send Secure Message")
        with st.form("contact_form_modern", border=True):
            user = st.session_state.get('user', {})
            c1, c2 = st.columns(2)
            fullname = c1.text_input("Identity Name*", value=user.get('full_name', ''))
            email = c2.text_input("Digital Address*", value=user.get('email', ''))
            phone = c1.text_input("Contact Reach", value=user.get('phone', ''))
            subject = c2.text_input("Request Subject*")
            message = st.text_area("Narrative Message*", height=120)
            if st.form_submit_button("🚀 Deploy Message", use_container_width=True, type="primary"):
                if not fullname or not email or not subject or not message:
                    st.error("Essential fields missing.")
                else:
                    success, msg = db.create_contact_message(user.get('u_id'), fullname, email, phone, subject, message)
                    if success:
                        st.success("Transmission complete. Our team will verify and reach out.")
                        time.sleep(1.5); st.rerun()
                    else: st.error(msg)

def render_about():
    st.header("About Tripzza Tours")
    st.write("Your trusted partner for unforgettable travel experiences.")
    
    render_safe_image("https://images.unsplash.com/photo-1469854523086-cc02fe5d8800")
    
    st.write("""
    Welcome to **Tripzza Tours**, your trusted partner for unforgettable travel experiences. We are a professional tours and travel service provider dedicated to making every journey smooth, safe, and memorable.
    
    With a team of experienced travel experts, we specialize in domestic and international tour packages, holiday planning, hotel bookings, transportation services, and customized travel solutions. Whether you are planning a family vacation, honeymoon, group tour, or business trip, we ensure well-planned itineraries tailored to your needs and budget.
    """)
    
    st.divider()
    
    col1, col2 = st.columns(2)
    with col1:
        with st.container(border=True):
            st.subheader("🎯 Our Mission")
            st.write("To deliver high-quality travel services that create memorable experiences through comfort, reliability, and customer satisfaction.")

    with col2:
        with st.container(border=True):
            st.subheader("👁️ Our Vision")
            st.write("To become the world's most trusted travel architect, blending technology with human discovery to redefine the future of global exploration.")
    
