import streamlit as st
import time
from views.utils import format_datetime

def render_gallery(db):
    st.title("Visual Journeys 📸")
    st.write("A crowdsourced collection of breathtaking memories from our community.")
    
    # --- Action Bar ---
    c_act1, c_act2 = st.columns([2, 1])
    with c_act1:
        st.write("`#EXPLORE` `#TRAVELGRAM` `#ADVENTURE` `#WANDERLUST`")
    
    with c_act2:
        with st.popover("➕ Add Your Memory", use_container_width=True):
            with st.form("add_photo_form_modern", border=False):
                st.subheader("Share a Snapshot")
                t1, t2 = st.columns(2)
                title = t1.text_input("Experience Title", placeholder="e.g. Sunset in Bali")
                city = t2.text_input("Location Name", placeholder="e.g. Ubud")
                category = st.selectbox("Narrative Theme", ["Nature", "City", "Beaches", "Adventure", "Architecture", "Food"])
                img_url = st.text_input("Visual Asset URL", placeholder="https://...")
                desc = st.text_area("The Story Behind", height=80)
                
                is_logged_in = 'user' in st.session_state and st.session_state['user']
                guest_name = ""
                if not is_logged_in:
                    guest_name = st.text_input("Your Signature Name (Optional)")

                if st.form_submit_button("Deploy to Gallery", use_container_width=True, type="primary"):
                    if not title or not img_url:
                        st.error("Title and URL are essential.")
                    else:
                        u_name = st.session_state['user'].get('full_name', 'Guest') if is_logged_in else (guest_name or "Anonymous")
                        u_id = st.session_state['user'].get('u_id') if is_logged_in else None
                        success, msg = db.add_gallery_photo(title, desc, img_url, category, city, u_name, u_id)
                        if success:
                            st.success("Synchronized successfully!")
                            time.sleep(1.5); st.rerun()
                        else: st.error(msg)

    st.divider()
    
    # --- Gallery Logic ---
    photos = db.get_all_photos()
    if not photos:
        st.info("The visual archive is currently empty. Be the first to add a snapshot!")
        return

    if 'photo_favorites' not in st.session_state: st.session_state['photo_favorites'] = set()

    # Create 3-column grid
    st.markdown("""
        <style>
            .gallery-img-cust {
                height: 220px;
                width: 100%;
                object-fit: cover;
                border-radius: 12px;
                margin-bottom: 15px;
            }
        </style>
    """, unsafe_allow_html=True)

    cols = st.columns(3)
    for i, photo in enumerate(photos):
        with cols[i % 3]:
            with st.container(border=True):
                # Data Pre-processing
                img = photo.get('img_url') or photo.get('image_url') or "https://via.placeholder.com/400"
                u_name = photo.get('user_full_name') or photo.get('uploaded_by') or 'Explorer'
                is_fav = photo['g_id'] in st.session_state['photo_favorites']
                
                st.markdown(f'<img src="{img}" class="gallery-img-cust">', unsafe_allow_html=True)
                st.caption(f"{photo.get('category', 'EXPERIENCE')} | 📍 {photo['city_name']}")
                st.subheader(photo['title'])
                st.write(f"👤 **{u_name}**")
                
                # Action Buttons
                h1, h2 = st.columns([1, 4])
                with h1:
                    btn_ico = "❤️" if is_fav else "🤍"
                    if st.button(btn_ico, key=f"fav_p_{photo['g_id']}", use_container_width=True):
                        if is_fav: st.session_state['photo_favorites'].remove(photo['g_id'])
                        else: st.session_state['photo_favorites'].add(photo['g_id'])
                        st.rerun()
                with h2:
                    with st.expander("More Details"):
                        st.write(photo['description'])
                        st.caption(f"Archived: {format_datetime(photo['created_at'], '%d %b %Y')}")
            
        st.write("<br>", unsafe_allow_html=True)
