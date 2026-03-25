import streamlit as st

SERVICES = [
    {"id": 1, "name": "Flight Logistics", "type": "Flight", "icon": "✈️", "img": "https://images.unsplash.com/photo-1436491865332-7a61a109cc05", "desc": "Book domestic and international aerial routes with priority boarding options."},
    {"id": 2, "name": "Bespoke Hotels", "type": "Hotel", "icon": "🏨", "img": "https://images.unsplash.com/photo-1566073771259-6a8506099945", "desc": "Curated stays at the world's most exclusive 4 and 5 star resorts."},
    {"id": 3, "name": "Cross-Country Coach", "type": "Bus", "icon": "🚌", "img": "https://images.unsplash.com/photo-1570125909232-eb263c188f7e", "desc": "Premium bus travel featuring executive reclining seats and climate control."},
    {"id": 4, "name": "Scenic Rail", "type": "Train", "icon": "🚆", "img": "https://images.unsplash.com/photo-1474487548417-781cb71495f3", "desc": "Experience historical and scenic landscapes through our luxury rail network."},
    {"id": 5, "name": "24X7 Global Support", "type": "Support", "icon": "🎧", "img": "https://images.unsplash.com/photo-1534536281715-e28d76689b4d", "desc": "Our globally distributed concierge team is here to help you anywhere, anytime."},
    {"id": 6, "name": "Trip Architect", "type": "Custom", "icon": "✨", "img": "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0", "desc": "Collaborate with our experts to design a journey that is uniquely yours."},
]

def render_services(db):
    st.title("Global Offerings 🌍")
    st.write("Premium travel services engineered for comfort, safety, and discovery.")
    st.divider()

    if 'selected_service' not in st.session_state:
        cols = st.columns(3)
        for idx, service in enumerate(SERVICES):
            with cols[idx % 3]:
                with st.container(border=True):
                    st.image(f"{service['img']}?auto=format&fit=crop&w=600&q=80", use_container_width=True)
                    st.subheader(f"{service['icon']} {service['name']}")
                    st.write(service['desc'])
                    
                    btn_lbl = "Reach Concierge" if service['type'] == 'Support' else "Expedition Details"
                    if st.button(btn_lbl, key=f"btn_{service['id']}", use_container_width=True):
                        st.session_state['selected_service'] = service
                        st.rerun()
    else:
        service = st.session_state['selected_service']
        
        if st.button("← Back to Global Offerings"):
            del st.session_state['selected_service']
            st.rerun()

        st.header(f"{service['icon']} {service['name']}")
        st.write(f"In-depth overview of our {service['type']} logistics.")
        st.divider()

        st.image(service['img'] + "?auto=format&fit=crop&w=1200&q=80", use_container_width=True)
        
        c1, c2 = st.columns([1.5, 1])
        with c1:
            st.subheader("💎 Service Specifications")
            if service['type'] == 'Support':
                st.write("""
                Our 24/7 Global Support network uses real-time synchronization to monitor your journey trajectory.
                - **Voice Reach:** +91 98765 43210
                - **Direct Email:** concierge@tripzza.com
                - **HQ Location:** 123 Travel Tower, Mumbai, India
                """)
                st.success("✅ Average Resolution Latency: 14 Minutes")
            elif service['type'] == 'Custom':
                st.write("""
                Our Trip Architects work with you to engineer a custom itinerary from scratch.
                - **Suite Selection:** Direct access to elite hotel inventories.
                - **Private Logistics:** Tailored SUVs and chartered options.
                - **Active Curation:** Select from 200+ local activity pods.
                
                Ready to architect? Navigate to the **'Custom Package'** vault in your sidebar.
                """)
            else:
                st.write(f"""
                Premium {service['type']} logistics featuring end-to-end encryption of booking keys and real-time status tracking.
                - **Price Guarantee:** Best-in-class rates for premium tiers.
                - **Resilience:** Automatic rerouting in case of schedule drift.
                - **Integrity:** 100% verified partners with a 4.5+ average rating.
                """)
        
        with c2:
            with st.container(border=True):
                st.subheader("✅ Why Trust Us?")
                st.write("""
                - Strategic global partnerships
                - Certified safety protocols
                - Transparent fee structures
                - 24/7 mission control
                """)
            st.warning(f"Note: To acquire a tailored quote for {service['name']}, please reach out to our concierge team.")
