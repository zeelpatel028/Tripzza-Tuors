import streamlit as st
import pandas as pd
from views.utils import format_datetime, render_safe_image

@st.dialog("Booking Deep-Dive Console", width="large")
def show_details_dialog(details):
    b = details['booking']
    p = details['payment']
    t = details['transport']
    
    # Custom CSS for the dialog
    st.markdown("""
        <style>
            .detail-section-title {
                font-size: 0.9rem;
                font-weight: 700;
                text-transform: uppercase;
                color: #64748b;
                margin-bottom: 12px;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            .pax-table th { font-size: 0.75rem; color: #94a3b8; }
            .pax-table td { vertical-align: middle; }
            .hotel-card { background: #0f172a; color: white; border-radius: 12px; padding: 20px; }
            .ledger-card { background: #f0fdf4; border: 1px solid #bbf7d0; border-radius: 12px; padding: 20px; }
        </style>
    """, unsafe_allow_html=True)

    # Header Row
    hc1, hc2 = st.columns([3, 1])
    with hc1:
        st.subheader(f"Booking Case File: #{b['b_id']}")
        st.caption(f"📅 Assigned: {format_datetime(b['created_at'], '%d %b %Y, %H:%M')}")
    with hc2:
        status_color = "green" if b['booking_status'] == 'Confirmed' else "orange"
        st.markdown(f'<div style="text-align:right"><span style="background:{status_color}; color:white; padding:4px 12px; border-radius:20px; font-weight:bold; font-size:0.8rem;">{b["booking_status"].upper()}</span></div>', unsafe_allow_html=True)

    st.divider()

    # Main Layout
    col_main, col_side = st.columns([2, 1])

    with col_main:
        # 1. Package & Itinerary
        with st.container(border=True):
            st.markdown('<div class="detail-section-title">📍 Package & Itinerary</div>', unsafe_allow_html=True)
            pi_1, pi_2 = st.columns([1, 2])
            with pi_1:
                img = b.get('image_url') or "https://via.placeholder.com/150"
                render_safe_image(img)
            with pi_2:
                st.markdown(f"**{b.get('p_name', 'Custom Trip')}**")
                st.caption(f"{b.get('days', 'N/A')} Days / {b.get('nights', 'N/A')} Nights • {b.get('p_type', 'Holiday')}")
                st.write(b.get('description', 'No detailed description available.'))
            
            st.write("")
            plan_data = b.get('day_wise_plan')
            itinerary = details.get('itinerary')

            if plan_data or itinerary:
                st.markdown("**📅 Expedition Itinerary**")
                
                # If we have day_wise_plan (JSON/Recent format)
                if plan_data:
                    import json
                    if isinstance(plan_data, str):
                        try: plan_data = json.loads(plan_data)
                        except: pass

                    if isinstance(plan_data, list):
                        for item in plan_data:
                            day_num = item.get('day', '?')
                            with st.expander(f"Day {day_num} Plan", expanded=(day_num==1)):
                                acts = item.get('activities', [])
                                if acts:
                                    st.write("##### 🏃 Activities")
                                    for a in acts: st.write(f"- {a.get('name', a)}")
                                plcs = item.get('places', [])
                                if plcs:
                                    st.write("##### 📷 Sightseeing")
                                    for p in plcs: st.write(f"- {p.get('name', p)}")
                                note = item.get('custom_note') or item.get('note')
                                if note: st.info(f"📝 **Notes:** {note}")

                    elif isinstance(plan_data, dict):
                        for day, details_day in plan_data.items():
                            with st.expander(f"Day {day} Plan", expanded=("Day 1" in day)):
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

                # Fallback to static itinerary if JSON not present or we want to show both?
                # Usually standard packages might have static itinerary.
                elif itinerary:
                    for day in itinerary:
                        with st.expander(f"Day {day['day_number']}: {day['day_title']}"):
                            st.write(day['activity_details'])
            else:
                st.info("Itinerary details are not documented for this journey.")

        # 2. Passenger Manifest
        with st.container(border=True):
            st.markdown('<div class="detail-section-title">👥 Passenger Manifest</div>', unsafe_allow_html=True)
            if details['travelers']:
                traveler_data = []
                for idx, trav in enumerate(details['travelers']):
                    traveler_data.append({
                        "Passenger": trav['full_name'],
                        "Age/G": f"{trav['age']} / {trav['gender']}",
                        "ID Proof": f"{trav['id_proof_type']}: {trav['id_proof_num']}",
                        "Needs": trav.get('special_assistance', 'None')
                    })
                st.table(pd.DataFrame(traveler_data))
            else:
                st.write("No traveler information synced.")

        # 3. Logistics
        with st.container(border=True):
            st.markdown('<div class="detail-section-title">🚚 Logistics & Transfers</div>', unsafe_allow_html=True)
            if t:
                # 1. Primary Journey
                st.markdown(f"##### ✈️ Primary Journey: {t['transport_type']}")
                st.write(f"**Carrier:** {t['transport_name']} (#{t['transport_number']}) | **Class:** `{t['travel_class']}`")
                
                c1, c2, c3 = st.columns(3)
                with c1:
                    st.write(f"📍 **From:** {t.get('departure_city') or 'TBA'}")
                with c2:
                    st.write(f"📍 **To:** {t.get('destination_city') or 'TBA'}")
                with c3:
                    st.write(f"📅 **Date:** {t.get('departure_date') or 'TBA'}")
                
                t1, t2, t3 = st.columns(3)
                with t1:
                    st.write(f"🕒 **Dep. Time:** {t.get('departure_time') or 'TBA'}")
                with t2:
                    st.write(f"🕒 **Arr. Time:** {t.get('arrival_time') or 'TBA'}")
                with t3:
                    st.write(f"💺 **Seats:** {t.get('seat_numbers') or 'TBA'}")
                
                st.divider()

                # 2. Pickup & Drop-off Logistics (Conditional display)
                if any([t.get('pickup_address'), t.get('drop_address')]):
                    pc1, pc2 = st.columns(2)
                    with pc1:
                        st.markdown("**🚗 Ground Pickup**")
                        if t.get('pickup_address'):
                            st.write(f"📍 {t['pickup_address']}")
                            st.write(f"👤 {t.get('pickup_captain')} | 🚗 {t.get('pickup_model')} ({t.get('pickup_plate')})")
                            st.write(f"📞 {t.get('pickup_contact')}")
                        else:
                            st.caption("No pickup assigned")
                    
                    with pc2:
                        st.markdown("**🏨 Resort Arrival**")
                        if t.get('drop_address'):
                            st.write(f"📍 {t['drop_address']}")
                            st.write(f"👤 {t.get('drop_captain')} | 🚗 {t.get('drop_model')} ({t.get('drop_plate')})")
                            st.write(f"📞 {t.get('drop_contact')}")
                        else:
                            st.caption("No drop-off assigned")
                
                if t.get('transport_description'):
                    st.info(f"📝 **Logistics Note:** {t['transport_description']}")
            else:
                st.caption("No transport assignment found for this booking.")

    with col_side:
        # 4. Accommodation
        st.markdown('<div class="detail-section-title">🏨 Accommodation</div>', unsafe_allow_html=True)
        with st.container():
            st.markdown(f"""
                <div class="hotel-card">
                    <small>PROPERTY GRADE: {'⭐' * int(b.get('hotel_stars', 3))}</small>
                    <h4 style="margin:5px 0;">{b.get('hotel_name', 'Assigned Hotel')}</h4>
                    <p style="font-size:0.8rem; opacity:0.8;">📍 {b.get('hotel_city', 'Destination')}</p>
                    <hr style="opacity:0.2;">
                    <div style="display:flex; justify-content:space-between; font-size:0.8rem;">
                        <span>{b.get('room_type', 'Standard')}</span>
                        <span>{b.get('meal_plan', 'None')}</span>
                    </div>
                </div>
            """, unsafe_allow_html=True)

        st.write("")
        # 5. Financial Ledger
        st.markdown('<div class="detail-section-title">🧾 Financial Ledger</div>', unsafe_allow_html=True)
        with st.container():
            st.markdown(f"""
                <div class="ledger-card">
                    <div style="display:flex; justify-content:space-between; font-size:0.9rem; margin-bottom:5px;">
                        <span style="color:#666;">Base Fare</span>
                        <span style="font-weight:bold;">₹{float(b.get('amount') or 0):,.0f}</span>
                    </div>
                    <div style="display:flex; justify-content:space-between; font-size:0.9rem; margin-bottom:10px;">
                        <span style="color:#666;">Tax & Fees</span>
                        <span style="font-weight:bold;">₹{float(b.get('tax') or 0):,.0f}</span>
                    </div>
                    <hr style="border-top:1px dashed #666;">
                    <div style="display:flex; justify-content:space-between; margin-top:10px;">
                        <span style="font-weight:700;">Grand Total</span>
                        <span style="font-weight:700; color:#166534; font-size:1.1rem;">₹{float(b.get('total_amount') or 0):,.0f}</span>
                    </div>
                    <div style="margin-top:15px; text-align:center;">
                        <span style="background:#166534; color:white; padding:4px 10px; border-radius:10px; font-size:0.7rem; font-weight:bold;">{b['payment_status'].upper()}</span>
                    </div>
                </div>
            """, unsafe_allow_html=True)

            # Show Price Breakdown
            desc_text = b.get('description') or ""
            if "💰 Price Summary:" in desc_text:
                with st.expander("🔍 Financial Breakdown", expanded=True):
                    st.write(desc_text)
            else:
                with st.expander("🔍 Financial Breakdown", expanded=True):
                    st.write(f"**Package:** {b.get('p_name', 'Custom Trip')}")
                    pax = b.get('num_of_person', 1)
                    a = b.get('number_of_adults', 1)
                    c = b.get('number_of_children', 0)
                    st.write(f"**Total Pax:** {pax} ({a}A, {c}C)")
                    
                    hotel = b.get('hotel_name')
                    if hotel:
                        st.write(f"**Hotel:** {hotel}")
                    
                    st.write("---")
                    st.write(f"- Base Price: ₹{float(b.get('amount') or 0):,.2f}")
                    st.write(f"- GST (5%): ₹{float(b.get('tax') or 0):,.2f}")
                    st.write("-------------------")
                    st.write(f"**FINAL TOTAL: ₹{float(b.get('total_amount') or 0):,.2f}**")

        st.write("")
        # 6. Activities Highlights
        st.markdown('<div class="detail-section-title">🎯 Activities</div>', unsafe_allow_html=True)
        if details.get('activities'):
            for act in details['activities']:
                with st.container(border=True):
                    st.markdown(f"**{act['activity_name']}**")
                    st.caption(f"{act['activity_type']} • {act['duration']}")
        else:
            st.caption("No excursions linked.")

    st.write("")
    if st.button("Close Deep-Dive Console", use_container_width=True):
        st.rerun()

def render_booked_packages(db):
    st.title("Booked Journeys 📦")
    st.write("Review and manage all successful package reservations.")
    st.divider()
    
    bookings = db.get_all_bookings_admin()
    package_bookings = [b for b in bookings if b.get('type') in ['Package', 'Custom']]
    
    if package_bookings:
        # Summary Area using Metric formatting
        st.markdown("""
            <style>
                .booking-img-fixed {
                    height: 160px;
                    width: 100%;
                    object-fit: cover;
                    border-radius: 10px;
                    margin-bottom: 10px;
                }
            </style>
        """, unsafe_allow_html=True)

        total_revenue = sum([float(b['final_amount'] or 0) for b in package_bookings if b.get('payment_status') == 'Completed' or b.get('booking_status') == 'Confirmed'])
        
        sm1, sm2, sm3 = st.columns(3)
        sm1.metric("Total Reserved", len(package_bookings))
        sm2.metric("Pending Dispatch", len([b for b in package_bookings if b['booking_status'] == 'Pending']))
        sm3.metric("Package Revenue", f"₹{total_revenue:,.0f}")
        
        st.divider()

        for booking in package_bookings:
            status = booking['booking_status']
            p_status = booking['payment_status']
            img = booking.get('image_url') or "https://via.placeholder.com/400x250?text=Premium+Package"
            
            with st.container(border=True):
                cl1, cl2, cl3 = st.columns([1.5, 2.5, 1])
                
                with cl1:
                    st.markdown(f'<img src="{img}" class="booking-img-fixed">', unsafe_allow_html=True)
                    
                    # Small status row
                    st.write(f"**Booking:** `{status}`")
                    st.write(f"**Payment:** `{p_status}`")
                
                with cl2:
                    st.subheader(booking['name'])
                    st.write(f"👤 **{booking['user']}**  |  🆔 `#{booking['id']}`")
                    st.caption(f"📅 Booked: {format_datetime(booking['booking_date'], '%d %b, %Y')}")
                    if booking.get('s_date'):
                        with st.container(border=True):
                            st.write(f"🗓️ **{booking['s_date']}** to **{booking.get('e_date', 'N/A')}**")
                    
                with cl3:
                    st.metric("Total", f"₹{float(booking['final_amount'] or 0):,.0f}")
                    
                    if status == 'Pending':
                        if st.button("✅ Confirm", key=f"app_{booking['id']}", type="primary", use_container_width=True):
                            db.update_booking_status(booking['id'], 'Confirmed', 'Package')
                            st.rerun()
                    
                    # Action row with Details & Delete
                    if st.button("👁️ Info", key=f"view_{booking['id']}", use_container_width=True):
                        details = db.get_booking_full_details(booking['id'])
                        if details: show_details_dialog(details)
                    if st.button("🗑️ Remove", key=f"del_{booking['id']}", use_container_width=True, help="Delete record"):
                        db.delete_booking_admin(booking['id'], 'Package')
                        st.rerun()

    else:
        st.info("No active package reservations found.")
