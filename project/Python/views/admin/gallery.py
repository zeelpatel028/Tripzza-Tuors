import streamlit as st

def render_admin_gallery(db):
    st.title("Gallery Architect 🖼️")
    st.write("Curate the visual stories and adventures of your travelers.")
    st.divider()
    
    tab_view, tab_add = st.tabs(["🖼️ Browse Collections", "➕ Add Visual Asset"])
    
    with tab_add:
        with st.form("add_photo_form", border=True):
            st.subheader("📸 Asset Details")
            c1, c2 = st.columns(2)
            with c1:
                title = st.text_input("Asset Title", placeholder="e.g. Sunset in Manali")
                category = st.selectbox("Collection Category", ["Nature", "City", "Adventure", "Beaches", "Architecture"])
            with c2:
                location = st.text_input("Location / City", placeholder="e.g. Himachal Pradesh")
                url = st.text_input("High-Res Image URL")
            
            desc = st.text_area("Asset Narrative", placeholder="Write a short story about this capture...")
            
            if st.form_submit_button("🚀 Upload to Cloud", use_container_width=True, type="primary"):
                if title and url:
                    success, msg = db.add_gallery_photo(title, desc, url, category, location, uploaded_by="Admin")
                    if success:
                        st.success("Asset successfully indexed!")
                        st.rerun()
                    else: st.error(msg)
                else: st.warning("Title and URL are essential.")

    with tab_view:
        st.markdown("""
            <style>
                .gallery-img-admin {
                    height: 200px;
                    width: 100%;
                    object-fit: cover;
                    border-radius: 12px;
                    margin-bottom: 10px;
                }
            </style>
        """, unsafe_allow_html=True)
        try:
            photos = db.get_all_photos()
            if not photos:
                st.info("No visual assets found in the cloud yet.")
            else:
                for i in range(0, len(photos), 3):
                    cols = st.columns(3)
                    batch = photos[i:i+3]
                    for j, p in enumerate(batch):
                        with cols[j]:
                            img = p.get('img_url') or p.get('image_url')
                            if img:
                                with st.container(border=True):
                                    st.markdown(f'<img src="{img}" class="gallery-img-admin">', unsafe_allow_html=True)
                                    tc1, tc2 = st.columns([4, 1])
                                    with tc1:
                                        st.subheader(p['title'])
                                    with tc2:
                                        if st.button("🗑️", key=f"del_img_{p['g_id']}", help="Delete asset", use_container_width=True):
                                            if hasattr(db, 'delete_gallery_photo'):
                                                db.delete_gallery_photo(p['g_id'])
                                                st.success("Purged!")
                                                st.rerun()
                                    
                                    st.caption(f"📍 {p.get('city_name', 'Global')}")
                                    u_name = p.get('user_full_name') or p.get('uploaded_by') or 'Guest'
                                    st.write(f"👤 By **{u_name}**")
                                    
                                    with st.expander("Details"):
                                        st.write(p.get('description', 'No description.'))
                                        st.caption(f"Type: {p.get('category', 'Generic')}")
                            else:
                                st.error("Broken asset link.")
        except Exception as e:
            st.error(f"Synchronization error: {e}")
