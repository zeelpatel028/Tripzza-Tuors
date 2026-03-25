import streamlit as st
import pandas as pd
import datetime
import time
from datetime import datetime
from views.utils import format_datetime

@st.dialog("COMMAND CENTER: FINAL AUTHORIZATION", width="large")
def show_approval_dialog(db, b_id, b_name, b_user, b_type='Package', real_booking_id=None):
    # --- FUTURISTIC ANTI-GRAVITY CSS ---
    st.markdown("""
        <style>
            @keyframes float {
                0% { transform: translateY(0px); }
                50% { transform: translateY(-8px); }
                100% { transform: translateY(0px); }
            }
            @keyframes pulse-orange {
                0% { box-shadow: 0 0 0 0 rgba(255, 115, 0, 0.4); }
                70% { box-shadow: 0 0 0 15px rgba(255, 115, 0, 0); }
                100% { box-shadow: 0 0 0 0 rgba(255, 115, 0, 0); }
            }
            @keyframes scanline {
                0% { transform: translateY(-100%); }
                100% { transform: translateY(100%); }
            }

            .command-header {
                background: linear-gradient(90deg, #0f172a 0%, #1e293b 100%);
                padding: 24px;
                border-radius: 16px;
                border-left: 5px solid #ff7300;
                margin-bottom: 24px;
                position: relative;
                overflow: hidden;
            }
            .command-header::after {
                content: "";
                position: absolute;
                top: 0; left: 0; right: 0; bottom: 0;
                background: linear-gradient(rgba(255,255,255,0.05) 50%, transparent 50%);
                background-size: 100% 4px;
                pointer-events: none;
            }

            .orbiting-module {
                animation: float 4s ease-in-out infinite;
                background: rgba(255, 255, 255, 0.03);
                backdrop-filter: blur(12px);
                border: 1px solid rgba(255, 255, 255, 0.1);
                border-radius: 20px;
                padding: 20px;
                margin-bottom: 20px;
            }

            .system-pills {
                display: flex;
                gap: 10px;
                margin-top: 10px;
            }
            .pill {
                font-size: 0.65rem;
                padding: 4px 12px;
                border-radius: 20px;
                background: rgba(0, 210, 255, 0.1);
                color: #00d2ff;
                border: 1px solid rgba(0, 210, 255, 0.2);
                font-family: 'Courier New', monospace;
                text-transform: uppercase;
                letter-spacing: 1px;
            }

            /* Customizing Streamlit Tabs */
            .stTabs [data-baseweb="tab-list"] {
                gap: 20px;
                background: transparent;
                padding: 10px;
            }
            .stTabs [data-baseweb="tab"] {
                background: rgba(255,255,255,0.05) !important;
                border-radius: 12px !important;
                padding: 12px 24px !important;
                border: 1px solid rgba(255,255,255,0.1) !important;
                color: #94a3b8 !important;
                transition: all 0.3s ease !important;
            }
            .stTabs [aria-selected="true"] {
                background: rgba(255, 115, 0, 0.1) !important;
                border: 1px solid #ff7300 !important;
                color: #ff7300 !important;
                transform: scale(1.05);
            }

            .authorize-btn button {
                background: linear-gradient(135deg, #ff7300 0%, #ff4500 100%) !important;
                border: none !important;
                padding: 20px !important;
                font-size: 1.1rem !important;
                letter-spacing: 2px !important;
                animation: pulse-orange 2s infinite;
                border-radius: 12px !important;
            }
            
            .data-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 15px;
            }
            .data-cell {
                background: rgba(255,255,255,0.02);
                padding: 12px;
                border-radius: 10px;
                border-left: 2px solid #00d2ff;
            }
        </style>
    """, unsafe_allow_html=True)

    # Decode and Initialize
    with st.status("🛸 INITIALIZING ZERO-LATENCY DATA FLOW...", expanded=False) as status:
        st.write("Resolving secure booking identifiers...")
        fetch_id = real_booking_id if real_booking_id else b_id
        if b_type == 'Custom' and not real_booking_id:
            resolved_b_id = db.get_booking_by_cp_id(b_id)
            if resolved_b_id: fetch_id = resolved_b_id
        
        st.write("Fetching itinerary blueprint from Supabase cluster...")
        details = db.get_booking_full_details(fetch_id)
        
        if not details:
            st.error("🚨 CRITICAL: UNABLE TO RETRIEVE EXPEDITION DATA")
            st.info("The requested booking identifier could not be resolved in the primary database cluster. This may be due to a synchronization delay or an invalid ID.")
            if st.button("ABORT MISSION & RETURN"):
                st.rerun()
            return

        booking_data = details.get('booking', {})
        
        st.write("Synchronizing logistics modules...")
        transport = booking_data.get('transport') or details.get('transport')
        if isinstance(transport, list) and transport: transport = transport[0]
        requested_mode = booking_data.get('transport_type', 'None')
        status.update(label="✅ COMMAND SYSTEM READY", state="complete", expanded=False)

    # --- THE COMMAND HEADER ---
    st.markdown(f"""
        <div class="command-header">
            <div style="display:flex; justify-content:space-between; align-items:flex-start;">
                <div>
                    <h2 style="margin:0; color:white; font-size:1.8rem; letter-spacing:1px;">AUTHORIZATION HUB</h2>
                    <div style="color:#ff7300; font-weight:800; font-size:0.9rem; margin-top:5px;">ITEM: {b_name}</div>
                    <div style="color:#94a3b8; font-size:0.8rem;">ENTITY: {b_user} | ID: #{b_id}</div>
                </div>
                <div style="text-align:right;">
                    <div class="pill" style="background:rgba(255, 115, 0, 0.1); color:#ff7300; border-color:rgba(255,115,0,0.3)">
                        {b_type.upper()} EXPEDITION
                    </div>
                </div>
            </div>
            <div class="system-pills">
                <div class="pill">CORE-SYNC: OK</div>
                <div class="pill">LATENCY: 12ms</div>
                <div class="pill">G-LEVEL: 0.0</div>
            </div>
        </div>
    """, unsafe_allow_html=True)

    # Defaults & Prep
    def_type = requested_mode if requested_mode != "None" else "Flight"
    def_name, def_num = "", ""
    def_class = "Economy"
    def_seats = ""
    def_date = datetime.today()
    if booking_data.get('s_date'):
        try:
            from views.utils import ensure_date
            def_date = ensure_date(booking_data['s_date'])
        except: pass

    def_d_time, def_a_time = None, None
    def_from = booking_data.get('departure_city') or ""
    def_to = booking_data.get('p_city') or ""

    if transport and isinstance(transport, dict):
        def_type = transport.get('transport_type', def_type)
        def_name = transport.get('transport_name', '')
        def_num = transport.get('transport_number', '')
        def_class = transport.get('travel_class', 'Economy')
        def_seats = transport.get('seat_numbers', '')
        if transport.get('departure_date'):
            from views.utils import ensure_date
            def_date = ensure_date(transport['departure_date'])
        
        # Handle Time
        for key in ['departure_time', 'arrival_time']:
            t_val = transport.get(key)
            if t_val:
                if isinstance(t_val, str):
                    try: t_val = datetime.strptime(t_val, "%H:%M:%S").time()
                    except: pass
                if key == 'departure_time': def_d_time = t_val
                else: def_a_time = t_val
                 
        def_from = transport.get('departure_city', def_from)
        def_to = transport.get('destination_city', def_to)

    # --- ORBITING LOGISTICS MODULES ---
    # Simplified to just the Journey Blueprint per user request
    tab1, = st.tabs(["🚀 JOURNEY BLUEPRINT"])

    with st.form("futuristic_approval_form", border=False):
        with tab1:
            st.markdown("""<div class="orbiting-module">""", unsafe_allow_html=True)
            st.markdown("##### 🚀 QUANTUM TRANSIT DETAILS")
            if requested_mode != "None":
                st.markdown(f"""<div style="background:rgba(0, 210, 255, 0.05); padding:10px; border-radius:8px; border-left:3px solid #00d2ff; margin-bottom:15px; font-size:0.85rem; color:#00d2ff;">
                    💡 TRAVELER PREFERENCE DETECTED: <b>{requested_mode.upper()}</b>
                </div>""", unsafe_allow_html=True)
            
            t_opts = ["Flight", "Train", "Bus"]
            try: t_idx = t_opts.index(def_type)
            except: t_idx = 0
            
            t_type = st.selectbox("TRANSPORT MODE", t_opts, index=t_idx)
            
            col1, col2 = st.columns(2)
            with col1:
                t_name = st.text_input(f"{t_type} Carrier", value=def_name, placeholder="Carrier Name")
                t_num = st.text_input(f"{t_type} Ident #", value=def_num, placeholder="Reference ID")
            with col2:
                c_opts = ["Economy", "Business", "First Class", "Sleeper", "3A", "2A", "1A", "CC", "Seater", "Semi-Sleeper", "Volvo AC", "Luxury Bus"]
                if def_class and def_class not in c_opts: c_opts.insert(0, def_class)
                try: c_idx = c_opts.index(def_class)
                except: c_idx = 0
                t_class = st.selectbox("CLASS SECTOR", c_opts, index=c_idx)
                t_seats = st.text_input("ORBITAL SEATS", value=def_seats, placeholder="Seat Map #")

            col3, col4, col5 = st.columns([2, 1, 1])
            with col3: t_date = st.date_input("DEPARTURE SEQUENCE", value=def_date)
            with col4: t_dep_time = st.time_input("T-MINUS (DEP)", value=def_d_time)
            with col5: t_arr_time = st.time_input("T-TOUCH (ARR)", value=def_a_time)

            tc1, tc2 = st.columns(2)
            with tc1: t_from = st.text_input("ORIGIN HUB", value=def_from)
            with tc2: t_to = st.text_input("DESTINATION HUB", value=def_to)
            
            st.markdown("---")
            st.markdown("##### ⚙️ FINAL ADJUSTMENTS")
            t_fare = st.number_input("AUTHORIZATION FEE (Extra ₹)", min_value=0, value=0)
            t_desc = st.text_area("COMMANDER'S FINAL NOTE", placeholder="Transmission to traveler...")
            st.markdown("</div>", unsafe_allow_html=True)

        st.divider()
        st.markdown('<div class="authorize-btn">', unsafe_allow_html=True)
        if st.form_submit_button("🚀 LOCK SPECIFICATIONS & AUTHORIZE", use_container_width=True, type="primary"):
            status_placeholder = st.empty()
            with status_placeholder.status("⚙️ PACKAGING QUANTUM DATA...", expanded=True) as status:
                logistics_summary = f"🚀 Journey: {t_type} {t_num} | {t_from} → {t_to}"
                
                transport_data = {
                    'type': t_type, 'name': t_name, 'number': t_num, 'class': t_class,
                    'date': t_date, 'dep_time': format_datetime(t_dep_time, "%H:%M:%S") if t_dep_time else None,
                    'arr_time': format_datetime(t_arr_time, "%H:%M:%S") if t_arr_time else None,
                    'fare': t_fare, 'from_city': t_from, 'to_city': t_to, 'seats': t_seats,
                    'desc': t_desc if t_desc else logistics_summary,
                    # Simplified logistics (No pickup/drop)
                    'pickup_address': None, 'pickup_captain': None,
                    'pickup_model': None, 'pickup_contact': None, 'pickup_plate': None,
                    'drop_address': None, 'drop_captain': None,
                    'drop_model': None, 'drop_contact': None, 'drop_plate': None
                }
                
                st.write("Verifying database integrity...")
                if b_type == 'Package': success, msg = db.add_transport_details(b_id, transport_data)
                else: success, msg = db.add_custom_booking_logistics(b_id, transport_data)
                    
                if success:
                    st.write("Synchronizing traveler notification servers...")
                    status.update(label="✅ EXPEDITION AUTHORIZED", state="complete")
                    st.balloons()
                    time.sleep(1.5)
                    st.rerun()
                else:
                    st.error(msg)
        st.markdown('</div>', unsafe_allow_html=True)

@st.dialog("Custom Inquiry Console", width="large")
def show_custom_specs_dialog(r):
    # Custom CSS for visual parity with standard deep-dive
    st.markdown("""
        <style>
            .detail-section-title {
                font-size: 0.85rem;
                font-weight: 800;
                text-transform: uppercase;
                color: #64748b;
                margin-bottom: 15px;
                display: flex;
                align-items: center;
                gap: 8px;
                border-bottom: 1px solid #f1f5f9;
                padding-bottom: 8px;
            }
            .spec-card {
                background: #f8fafc;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 16px;
                margin-bottom: 16px;
            }
            .premium-pill {
                background: #fff7ed;
                color: #c2410c;
                padding: 4px 10px;
                border-radius: 6px;
                font-size: 0.7rem;
                font-weight: 700;
                border: 1px solid #ffedd5;
            }
        </style>
    """, unsafe_allow_html=True)

    # Header row
    hc1, hc2 = st.columns([3, 1])
    with hc1:
        st.subheader(f"Custom Case File: #{r['id']}")
        st.caption(f"📅 Received: {format_datetime(r['created_at'], '%d %b %Y, %H:%M')}")
    with hc2:
        st.markdown(f'<div style="text-align:right"><span style="background:#ff6700; color:white; padding:4px 12px; border-radius:20px; font-weight:bold; font-size:0.8rem;">INQUIRY PHASE</span></div>', unsafe_allow_html=True)

    st.divider()

    # Main Layout
    col_main, col_side = st.columns([2, 1])

    with col_main:
        # 1. Inquiry Overview
        with st.container(border=True):
            st.markdown('<div class="detail-section-title">📍 Expedition Blueprint</div>', unsafe_allow_html=True)
            
            c1, c2 = st.columns(2)
            with c1:
                st.markdown(f"#### {r['destination']}")
                st.caption(f"Requested by **{r['username']}**")
            with c2:
                s_date = r['start_date']
                s_date = format_datetime(r['start_date'], '%d %b %Y')
                st.markdown(f"**Departure:** `{s_date}`")
                st.write(f"⏱️ {r.get('days', 0)} Days / {r.get('nights', 0)} Nights")

        # 2. Detailed Narrative
        with st.container(border=True):
            st.markdown('<div class="detail-section-title">📝 Customer Narrative & Requirements</div>', unsafe_allow_html=True)
            req_data = r.get('requirements')
            if req_data:
                if isinstance(req_data, str):
                    try:
                        import json
                        req_data = json.loads(req_data)
                    except: pass
                
                if isinstance(req_data, dict):
                    # Show as formatted pills or list
                    st.write("The customer highlighted the following priorities:")
                    
                    # 1. Custom Itinerary if present in requirements
                    iti = req_data.get('itinerary')
                    if iti:
                        st.markdown("#### 📅 Drafted Itinerary")
                        
                        # Handle both dict and list formats for itinerary
                        iti_items = []
                        if isinstance(iti, dict):
                            iti_items = list(iti.items())
                        elif isinstance(iti, list):
                            for idx, item in enumerate(iti):
                                day_lbl = f"Day {item.get('day', idx+1)}" if isinstance(item, dict) else f"Day {idx+1}"
                                iti_items.append((day_lbl, item))

                        for day, details_day in iti_items:
                            with st.expander(f"{day} Plan"):
                                if isinstance(details_day, dict):
                                    acts = details_day.get('activities', [])
                                    if acts:
                                        st.write("##### 🏃 Activities")
                                        for a in acts: st.write(f"- {a}")
                                    visits = details_day.get('visits', []) or details_day.get('places', [])
                                    if visits:
                                        st.write("##### 📷 Sightseeing")
                                        for v in visits: st.write(f"- {v}")
                                    note = details_day.get('notes') or details_day.get('note') or details_day.get('custom_note')
                                    if note: st.info(f"📝 **Notes:** {note}")
                                    
                                    # Estimated Cost
                                    cost = details_day.get('daily_estimated_cost')
                                    if cost is not None and float(cost) > 0:
                                        st.markdown(f"💰 **Daily Estimated Cost:** ₹{float(cost):,.2f}")
                                else:
                                    st.write(details_day)
                        st.write("---")

                    sc1, sc2 = st.columns(2)
                    # Filter out already shown or complex keys
                    filtered_items = [(k, v) for k, v in req_data.items() if k not in ['itinerary', 'travelers', 'price_estimate', 'preferences']]
                    for i, (k, v) in enumerate(filtered_items):
                        val = "Yes" if v is True else ("No" if v is False else v)
                        with (sc1 if i % 2 == 0 else sc2):
                            st.markdown(f"""
                                <div style="margin-bottom:10px;">
                                    <span style="font-size:0.75rem; color:#64748b; font-weight:700;">{k.replace('_', ' ').upper()}</span><br>
                                    <span style="font-size:0.9rem; color:#1e293b; font-weight:600;">{val}</span>
                                </div>
                            """, unsafe_allow_html=True)
                else:
                    st.info(req_data)
            else:
                st.info("No specific narrative provided. Standard protocol applies.")

    with col_side:
        # 3. Budget & PAX
        st.markdown('<div class="detail-section-title">💰 Estimated Allocation</div>', unsafe_allow_html=True)
        with st.container():
            st.markdown(f"""
                <div style="background:#0f172a; color:white; border-radius:12px; padding:24px; text-align:center; margin-bottom:20px;">
                    <small style="opacity:0.6; font-size:0.7rem; text-transform:uppercase; letter-spacing:1px;">Target Budget</small>
                    <h2 style="margin:10px 0; color:#ff6700;">₹{float(r['budget'] or 0):,.0f}</h2>
                    <hr style="opacity:0.2; margin:15px 0;">
                    <div style="font-size:0.85rem; opacity:0.9;">
                        👥 <b>{(r.get('adults') or 0) + (r.get('children') or 0)}</b> Total Travelers
                    </div>
                </div>
            """, unsafe_allow_html=True)

        # 4. Stay Preference
        st.markdown('<div class="detail-section-title">🏨 Logistics Pref.</div>', unsafe_allow_html=True)
        with st.container():
            st.markdown(f"""
                <div class="spec-card">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:8px;">
                        <span style="font-size:0.75rem; font-weight:700; color:#64748b;">CATEGORY</span>
                        <span class="premium-pill">{r.get('category', 'Standard').upper()}</span>
                    </div>
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <span style="font-size:0.75rem; font-weight:700; color:#64748b;">EXPEDITION TYPE</span>
                        <span style="font-size:0.8rem; font-weight:600; color:#0f172a;">{r.get('package_type', 'Holiday')}</span>
                    </div>
                </div>
            """, unsafe_allow_html=True)

    st.write("")
    if st.button("Return to Action Center", use_container_width=True):
        st.rerun()

def render_requests(db):
    # Custom high-fidelity CSS for Request Cards
    st.markdown("""
        <style>
            .request-card {
                background: white;
                border-radius: 12px;
                padding: 24px;
                margin-bottom: 24px;
                border-left: 5px solid #ff6700;
                box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
            }
            .request-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 12px;
            }
            .id-badge {
                color: #64748b;
                font-size: 0.9rem;
            }
            .status-pending {
                background: #fef3c7;
                color: #92400e;
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 0.75rem;
                font-weight: 700;
                text-transform: uppercase;
            }
            .info-grid {
                display: flex;
                gap: 16px;
                margin: 20px 0;
            }
            .info-box {
                background: #f8fafc;
                border-radius: 8px;
                padding: 12px 20px;
                flex: 1;
                display: flex;
                align-items: center;
                gap: 12px;
            }
            .info-icon {
                font-size: 1.2rem;
                color: #ff6700;
            }
            .info-label {
                font-size: 0.65rem;
                font-weight: 700;
                text-transform: uppercase;
                color: #64748b;
                display: block;
            }
            .info-value {
                font-size: 0.9rem;
                font-weight: 700;
                color: #1e293b;
            }
            .side-specs {
                background: #f8fafc;
                border-radius: 8px;
                padding: 12px;
                font-size: 0.8rem;
                color: #475569;
                border: 1px solid #e2e8f0;
            }
            .spec-item { margin-bottom: 4px; display: flex; align-items: center; gap: 8px; }
        </style>
    """, unsafe_allow_html=True)

    st.title("Action Center ✅")
    st.write("Review pending authorizations and custom inquiries.")
    st.divider()
    
    tab1, tab2 = st.tabs(["🎫 Booking Requests", "📩 Direct Messages"])
    
    with tab1:
        # 1. Fetch Data
        bookings = db.get_all_bookings_admin()
        customs = db.get_custom_bookings_admin()
        
        # 2. Process Standard Packages (Only Pending)
        pending_pkgs = [{
            **b,
            'req_type': 'Package',
            'display_status': 'Standard Package',
            'customer': b['user'],
            'timestamp': b['booking_date']
        } for b in bookings if b['booking_status'] == 'Pending' and b.get('type') == 'Package']
        
        # 3. Process Custom Packages (Only Pending)
        pending_cust = [{
            **r,
            'req_type': 'Custom',
            'display_status': 'Custom Inquiry',
            'customer': r['username'],
            'timestamp': r['created_at'],
            'final_amount': r['budget'],
            'name': r['destination']
        } for r in customs if r['status'] == 'Pending']
        
        # 4. Merge and Sort by Date
        combined_reqs = sorted(pending_pkgs + pending_cust, key=lambda x: str(x['timestamp']), reverse=True)

        if combined_reqs:
            for r in combined_reqs:
                with st.container():
                    # HTML Card Wrapper
                    st.markdown(f"""
                        <div class="request-card" style="border-left-color: {'#ff6700' if r['req_type'] == 'Package' else '#00D2FF'}">
                            <div class="request-header">
                                <h4 style="margin:0; font-weight:800; color:#0f172a;">
                                    <span style="color:{'#ff6700' if r['req_type'] == 'Package' else '#00D2FF'};">{'🍊' if r['req_type'] == 'Package' else '✨'}</span> {r['name']} 
                                    <span class="id-badge">#{r['id']}</span>
                                </h4>
                                <span class="status-pending" style="background:{'#fef3c7' if r['req_type'] == 'Package' else '#e0f2fe'}; color:{'#92400e' if r['req_type'] == 'Package' else '#075985'}">
                                    {r['display_status']}
                                </span>
                            </div>
                            <p style="color:#64748b; font-size:0.85rem; margin-top:-5px;">
                                Requested by <b style="color:{'#ff6700' if r['req_type'] == 'Package' else '#00D2FF'};">{r['customer']}</b> • 📅 {format_datetime(r['timestamp'], '%d/%m/%Y')}
                            </p>
                        </div>
                    """, unsafe_allow_html=True)

                    col_grid, col_side = st.columns([3, 1])
                    with col_grid:
                        c1, c2, c3 = st.columns(3)
                        with c1:
                            # Standard Package vs Custom date field
                            s_date = format_datetime(r.get('s_date') or r.get('start_date'), '%d %b %Y')
                            st.markdown(f"""<div class="info-box"><i class="info-icon">📅</i><div><span class="info-label">Travel Date</span><span class="info-value">{s_date if s_date else 'TBA'}</span></div></div>""", unsafe_allow_html=True)
                        with c2:
                            pax = r.get('num_of_person') or (int(r.get('adults', 0)) + int(r.get('children', 0))) or 'TBA'
                            st.markdown(f"""<div class="info-box"><i class="info-icon">👥</i><div><span class="info-label">Persons</span><span class="info-value">{pax} Travelers</span></div></div>""", unsafe_allow_html=True)
                        with c3:
                            st.markdown(f"""<div class="info-box"><i class="info-icon">💰</i><div><span class="info-label">Budget</span><span class="info-value">₹{float(r['final_amount'] or 0):,.0f}</span></div></div>""", unsafe_allow_html=True)
                    
                        # Side Specs
                        if r['req_type'] == 'Package':
                            t_display = f"{r['assigned_t_type']} ({r.get('transport_name', 'Assigned')})" if r.get('assigned_t_type') and r.get('assigned_t_type') != 'None' else r.get('transport_pref', 'Standard')
                            stay = f"{r.get('hotel_stars', 3)}★ Luxury"
                        else:
                            # Custom parsing logic
                            import json
                            stay, trans_pref = "Any", "Any"
                            try:
                                req_data = json.loads(r['requirements']) if isinstance(r['requirements'], str) else r['requirements']
                                prefs = req_data.get('preferences', {})
                                stay = prefs.get('hotel', {}).get('name') if isinstance(prefs.get('hotel'), dict) else prefs.get('hotel', 'Any')
                                trans_pref = f"{r['assigned_t_type']} ({r.get('transport_name', 'Assigned')})" if r.get('assigned_t_type') else prefs.get('transport', 'Any')
                            except: pass
                            t_display = trans_pref

                        dep = r.get("departure_city") or "Orig"
                        dest = r.get("destination_city") or r.get("p_city") or r.get("destination") or "Dest"
                        route_html = f'<div class="spec-item">🚀 <b>Route:</b> {dep} → {dest}</div>'

                        st.markdown(f"""
                            <div class="side-specs">
                            <div class="spec-item">🏢 <b>Stay:</b> {stay}</div>
                            <div class="spec-item">🚗 <b>Transport:</b> {t_display}</div>
                            {route_html}
                            </div>
                        """, unsafe_allow_html=True)

                    st.write("")
                    ca1, ca2, ca3, ca4 = st.columns([2, 1, 1, 1])
                    with ca1:
                        if r['req_type'] == 'Package':
                            if st.button("�️ View Details", key=f"details_{r['id']}", use_container_width=True):
                                from views.admin.booked_packages import show_details_dialog
                                details = db.get_booking_full_details(r['id'])
                                if details: show_details_dialog(details)
                        else:
                            if st.button("👁️ Custom Specs", key=f"cust_view_{r['id']}", use_container_width=True):
                                show_custom_specs_dialog(r)
                            
                    with ca3:
                        if r['req_type'] == 'Package':
                            if st.button("Reject", key=f"rej_{r['id']}", use_container_width=True):
                                db.update_booking_status(r['id'], 'Cancelled', 'Package')
                                st.rerun()
                        else:
                            if st.button("Reject", key=f"cust_rej_{r['id']}", use_container_width=True):
                                db.update_request_status(r['id'], 'Cancelled', 'Custom')
                                st.rerun()
                                
                    with ca4:
                        if r['req_type'] == 'Package':
                            if st.button("Authorize", key=f"app_{r['id']}", type="primary", use_container_width=True):
                                show_approval_dialog(db, r['id'], r['name'], r['customer'])
                        else:
                            if st.button("Authorize", key=f"cust_app_{r['id']}", type="primary", use_container_width=True):
                                show_approval_dialog(db, r['id'], r['name'], r['customer'], b_type='Custom', real_booking_id=r.get('booking_ref_id'))

        else:
            st.info("No bookings or inquiries awaiting action.")

    with tab2:
        msgs = db.get_contact_messages_admin()
        pending_msgs = [m for m in msgs if m['status'] == 'Pending']
        
        if pending_msgs:
            for m in pending_msgs:
                with st.container(border=True):
                    col_info, col_status = st.columns([4, 1])
                    with col_info:
                        st.subheader(m['subject'])
                        st.write(f"From **{m['full_name']}** • {m['email']}")
                    with col_status:
                        st.caption("Unread Msg")

                    st.write(m['message'])
                    
                    if st.button("Mark Read", key=f"msg_{m['contact_id']}", use_container_width=True):
                        db.update_request_status(m['contact_id'], 'Read', 'Contact')
                        st.rerun()
        else:
            st.info("No unread messages in your inbox.")
