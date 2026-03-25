import streamlit as st
import time
from datetime import datetime
import os
from views.utils import render_safe_image, format_datetime, ensure_date
from views.pdf_utils import generate_ticket_pdf, generate_invoice_pdf

# Helper to save uploaded file
def save_file(uploaded_file):
    if uploaded_file is not None:
        save_dir = "uploads"
        os.makedirs(save_dir, exist_ok=True)
        file_path = os.path.join(save_dir, f"{int(time.time())}_{uploaded_file.name}")
        with open(file_path, "wb") as f:
            f.write(uploaded_file.getbuffer())
        return file_path
    return None

def render_my_bookings(db):
    user = st.session_state.get('user')
    if not user:
        st.warning("Please log in to manage your journeys.")
        return

    # Check Overlay States
    if 'booking_to_complete' in st.session_state:
        render_completion_form(db, st.session_state['booking_to_complete'])
        return
    
    if 'view_booking_id' in st.session_state:
        render_booking_details_overlay(db, st.session_state['view_booking_id'])
        return

    if 'view_ticket_id' in st.session_state:
        render_ticket_overlay(db, st.session_state['view_ticket_id'])
        return

    if 'give_feedback_id' in st.session_state:
        render_feedback_overlay(db, st.session_state['give_feedback_id'])
        return

    # --- Header Section ---
    stats = db.get_user_stats(user['u_id'])
    st.title(f"Welcome back, {user.get('full_name', 'Traveler').split()[0]}! 👋")
    st.write(f"You have explored **{stats['total_trips']}** breathtaking corners of the world with us.")
    
    st.divider()
    st.header("Journey Chronicle 📜")
    st.write("Relive your past adventures and track upcoming trips.")

    bookings = db.get_user_bookings(user['u_id'])
    
    if not bookings:
        st.info("Your chronicle is empty. Ready to start a new chapter? Explore our high-rated packages!")
        return

    # --- Data Segmentation ---
    standard_bookings = [b for b in bookings if b.get('p_id')]
    custom_requests = [b for b in bookings if b.get('cp_id')]

    def render_booking_card(booking):
        with st.container(border=True):
            # Data Pre-processing
            img_url = booking.get('image_url') or "https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=400&q=80"
            b_name = booking.get('display_name') or booking.get('p_name') or "Custom Journey"
            amount = float(booking.get('total_amount') or 0)
            status = booking['booking_status']
            p_status = booking['payment_status']
            
            # Date Logic
            now = datetime.now().date()
            s_date = ensure_date(booking.get('s_date'))
            
            # Card Layout
            col_img, col_info, col_price = st.columns([1.2, 2.5, 1.3])
            
            with col_img:
                render_safe_image(img_url, fallback_url="https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=400&q=80")
            
            with col_info:
                st.caption(f"RESERVATION ID: REFB{booking['b_id']}")
                st.subheader(b_name)
                
                # Info Grid
                ic1, ic2 = st.columns(2)
                with ic1:
                    st.write(f"📅 **{format_datetime(s_date, '%d %b, %Y') if s_date else 'Schedule Pending'}**")
                    st.write(f"👥 **{booking.get('num_of_person', 1)} Explorers**")
                with ic2:
                    t_type = booking.get('assigned_t_type') or booking.get('transport_type', 'None')
                    t_icon = "✈️" if t_type == 'Flight' else ("🚆" if t_type == 'Train' else ("🚌" if t_type == 'Bus' else "🚗"))
                    st.write(f"{t_icon} **{t_type}**")
                    st.write(f"📍 **{booking.get('days', 'X')}D / {booking.get('nights', 'X')}N**")
                
                st.write("")
                # Status Badges
                bc1, bc2 = st.columns(2)
                with bc1:
                    if status == 'Confirmed': st.success("Approved", icon="✅")
                    elif status == 'Pending': st.warning("Awaiting Approval", icon="⏳")
                    else: st.info(status)
                with bc2:
                    if p_status in ['Completed', 'Confirmed', 'Success', 'Paid']: st.success("Paid", icon="💳")
                    else: st.error("Payment Due", icon="⚠️")

            with col_price:
                st.write("**Total Investment**")
                st.subheader(f"₹{amount:,.0f}")
                st.caption("Inclusive of base taxes")
                
                st.button("👁️ Details", key=f"det_{booking['b_id']}", use_container_width=True, on_click=lambda id=booking['b_id']: st.session_state.update({'view_booking_id': id}))
                
                if status in ['Confirmed', 'Approved'] and p_status in ['Completed', 'Confirmed', 'Success']:
                    # Separate Download Section
                    with st.expander("📥 Get Documents"):
                        with st.spinner("Generating..."):
                            try:
                                full_data = db.get_booking_full_details(booking['b_id'])
                                if full_data:
                                    inv_bytes = generate_invoice_pdf(full_data)
                                    st.download_button("📋 Download Invoice", inv_bytes, f"Invoice_REFB{booking['b_id']}.pdf", "application/pdf", key=f"inv_{booking['b_id']}", use_container_width=True)
                                    
                                    tkt_bytes = generate_ticket_pdf(full_data)
                                    st.download_button("🎫 Download Ticket", tkt_bytes, f"Ticket_REFB{booking['b_id']}.pdf", "application/pdf", key=f"tkt_{booking['b_id']}", use_container_width=True)
                            except Exception as e: st.error(f"Generation Error: {str(e)}")
                
                elif status in ['Confirmed', 'Approved'] and p_status not in ['Completed', 'Confirmed', 'Success', 'Paid']:
                    if st.button("💳 Pay Now", key=f"pay_{booking['b_id']}", type="primary", use_container_width=True):
                        st.session_state['booking_to_complete'] = booking
                        st.rerun()

        st.write("<br>", unsafe_allow_html=True)

    # --- Render Sections ---
    if standard_bookings:
        st.header("📦 Premium Package Journeys")
        for booking in standard_bookings:
            render_booking_card(booking)
    
    if custom_requests:
        st.divider()
        st.header("🛠️ Personalized Journey Requests")
        for booking in custom_requests:
            render_booking_card(booking)

    if not standard_bookings and not custom_requests:
        st.info("Your journey chronicle is empty. Start exploring our world-class adventures today!")

def render_booking_details_overlay(db, b_id):
    data = db.get_booking_full_details(b_id)
    if not data:
        st.error("Journey record could not be retrieved.")
        if st.button("← Back"):
            del st.session_state['view_booking_id']
            st.rerun()
        return

    booking = data['booking']
    
    b_name = booking.get('display_name') or booking.get('p_name') or "Custom Trip"
    st.title(b_name)
    st.write(f"**Confirmation REFB{b_id}** • Comprehensive Journey Dossier")

    if st.button("← Back to Chronicle Archive"):
        del st.session_state['view_booking_id']
        st.rerun()
    
    st.divider()
    
    # 3 Column Summary
    s1, s2, s3 = st.columns(3)
    with s1:
        st.subheader("👤 Traveler")
        st.write(f"**Lead:** {booking.get('full_name', 'Valued Guest')}")
        st.write(f"**Registered:** {format_datetime(booking['created_at'], '%d %b %Y')}")
    with s2:
        st.subheader("📍 Expedition")
        st.write(f"**Dest:** {booking.get('p_city', 'N/A')}")
        stars = "⭐" * int(booking.get('hotel_stars', 3))
        st.write(f"**Stay:** {booking.get('hotel_name', 'TBD')} {stars}")
    with s3:
        st.subheader("💳 Financials")
        st.write(f"**Paid Status:** {booking['payment_status']}")
        st.write(f"**Total Amount:** ₹{booking.get('total_amount', 0):,.2f}")
        
        # Extract Price Summary breakdown from description if available
        desc = booking.get('description', '')
        if "💰 Price Summary:" in desc:
            with st.expander("📊 Financial Breakdown", expanded=True):
                st.write(desc)
        else:
            # Enhanced Universal Fallback using DB columns
            with st.expander("📊 Financial Breakdown", expanded=True):
                st.write(f"**Package:** {booking.get('p_name', 'Custom Trip')}")
                pax = booking.get('num_of_person', 1)
                a = booking.get('number_of_adults', 1)
                c = booking.get('number_of_children', 0)
                st.write(f"**Total Pax:** {pax} ({a}A, {c}C)")
                
                hotel = booking.get('hotel_name')
                if hotel:
                    st.write(f"**Hotel:** {hotel}")
                
                st.write("---")
                st.write(f"- Base Price: ₹{booking.get('amount', 0):,.2f}")
                st.write(f"- GST (5%): ₹{booking.get('tax', 0):,.2f}")
                
                # Show Transport Cost if exists
                t_price = 0
                if data.get('transport'):
                    t_price = float(data['transport'].get('price', 0))
                
                if t_price > 0:
                    st.write(f"- Transport Charges: ₹{t_price:,.2f}")
                
                st.write("-------------------")
                st.write(f"**FINAL TOTAL: ₹{booking.get('total_amount', 0):,.2f}**")
            
        tid = data['payment'].get('transaction_id', 'Pending') if data['payment'] else 'Pending'
        st.write(f"**TXID:** {tid}")
        

    st.write("")

    # Tabs for more info
    t1, t2, t3 = st.tabs(["👥 Traveler Manifest", "🚀 Logistics & Transport", "📅 Itinerary Archive"])
    
    with t1:
        if not data['travelers']:
            st.info("No traveler manifest recorded.")
        else:
            for i, t in enumerate(data['travelers']):
                with st.container(border=True):
                    tc1, tc2 = st.columns([1, 2])
                    with tc1:
                        st.write(f"**Traveler {i+1}**")
                        st.write(f"**{t['full_name']}**")
                        st.caption(f"{t['gender']} | {t['age']} Years")
                    with tc2:
                         st.write(f"**Verification:** {t['id_proof_type']}")
                         st.write(f"**ID Number:** {t['id_proof_num']}")
                         with st.expander("View ID Image"):
                             render_safe_image(t['id_proof_img'], fallback_url="https://via.placeholder.com/400x300?text=ID+Proof+Missing")

    with t2:
        if not data['transport']:
            st.info("Logistics are being finalized by our operations team. You will be notified shortly.")
        else:
            tr = data['transport']
            t_type = tr.get('transport_type', 'Transport')
            t_icon = "✈️" if t_type == 'Flight' else ("🚆" if t_type == 'Train' else ("🚌" if t_type == 'Bus' else "🚗"))
            
            st.success(f"### {t_icon} Authorized Logistics & Transport")
            
            with st.container(border=True):
                st.write(f"**{tr.get('transport_name', 'Verified Carrier')}** (#{tr.get('transport_number', 'TBD')})")
                
                tc1, tc2 = st.columns(2)
                with tc1:
                    st.write(f"🛫 **From:** {tr.get('departure_city', 'Origin')}")
                    st.caption(f"📅 {tr.get('departure_date', 'TBD')}")
                with tc2:
                    st.write(f"🛬 **To:** {tr.get('destination_city', 'Destination')}")
                    st.caption(f"🕒 {tr.get('arrival_time', 'TBD')}")
                
                st.divider()
                st.info(f"Class: **{tr.get('travel_class', 'Standard')}** | Dep. Time: **{tr.get('departure_time', 'TBA')}** | Seat: **{tr.get('seat_numbers') or 'TBD'}**")

            if tr.get('transport_description'):
                 with st.expander("📝 Logistics & Field Notes"):
                     st.write(tr['transport_description'])

    with t3:
        st.subheader("🗺️ Expedition Itinerary")
        plan_data = booking.get('day_wise_plan')
        
        if not plan_data:
            st.info("Your finalized itinerary is being synchronized by our field experts.")
        else:
            # Handle JSON parsing if it's a string
            import json
            if isinstance(plan_data, str):
                try: plan_data = json.loads(plan_data)
                except: pass

            if isinstance(plan_data, list):
                # Standard Package Format
                for item in plan_data:
                    day_num = item.get('day', '?')
                    with st.expander(f"📅 Day {day_num} Plan", expanded=(day_num==1)):
                        # Activities
                        acts = item.get('activities', [])
                        if acts:
                            st.write("##### 🏃 Activities")
                            for a in acts: st.write(f"- {a.get('name', a)}")
                        
                        # Places
                        plcs = item.get('places', [])
                        if plcs:
                            st.write("##### 📷 Sightseeing")
                            for p in plcs: st.write(f"- {p.get('name', p)}")
                        
                        # Note
                        note = item.get('custom_note') or item.get('note')
                        if note:
                            st.info(f"📝 **Day {day_num} Notes:**\n\n{note}")

            elif isinstance(plan_data, dict):
                # Modern Dictionary Format
                for day, details in plan_data.items():
                    with st.expander(f"📅 {day} Plan", expanded=("Day 1" in day)):
                        if isinstance(details, dict):
                            # Activities
                            acts = details.get('activities', [])
                            if acts:
                                st.write("##### 🏃 Activities")
                                for a in acts: st.write(f"- {a}")
                            
                            # Visits/Places
                            visits = details.get('visits', []) or details.get('places', [])
                            if visits:
                                st.write("##### 📷 Sightseeing")
                                for v in visits: st.write(f"- {v}")
                            
                            # Note
                            note = details.get('notes') or details.get('note') or details.get('custom_note')
                            if note:
                                st.info(f"📝 **Itinerary Notes:**\n\n{note}")
                                
                            # Estimated Cost
                            cost = details.get('daily_estimated_cost')
                            if cost is not None and float(cost) > 0:
                                st.markdown(f"💰 **Daily Estimated Cost:** ₹{float(cost):,.2f}")
                        else:
                            st.write(details)
            else:
                # Fallback for plain text or unknown format
                st.write(plan_data)

def render_ticket_overlay(db, b_id):
    import random
    data = db.get_booking_full_details(b_id)
    trans = data.get('transport')
    
    st.header("🎫 e-Boarding Pass")
    st.write("Valid Travel Document")

    if st.button("← Back to Chronicle"):
        del st.session_state['view_ticket_id']
        st.rerun()

    if not trans:
        st.warning("Digital boarding passes are generated once transport logistics are authorized.")
        return

    # Premium Boarding Pass using Streamlit components
    with st.container(border=True):
        st.subheader(f"Tripzza Explorer #{b_id}")
        st.divider()
        
        tc1, tc2, tc3 = st.columns(3)
        tc1.write("**Traveler Name**")
        tc1.subheader(data['booking'].get('full_name', 'Valued Guest'))
        
        tc2.write("**Expedition Date**")
        tc2.subheader(format_datetime(data['booking']['s_date'], '%d %b %Y') if data['booking']['s_date'] else 'N/A')
        
        tc3.write("**Scheduled Time**")
        tc3.subheader(trans['departure_time'])
        
        st.write("---")
        
        tr1, tr2, tr3, tr4 = st.columns(4)
        tr1.write("**Logistics ID**")
        tr1.write(trans['transport_number'])
        
        tr2.write("**Travel Tier**")
        tr2.write(trans['travel_class'])
        
        tr3.write("**Allocated Seat**")
        tr3.write(trans['seat_numbers'] or 'Any')
        
        tr4.write("**Port Gate**")
        tr4.write(f"T-{random.randint(1,12)}")
        
        st.divider()
        st.caption("Valid for authorized travel only. Please carry a government-issued photo ID.")
    
    st.info("💡 Pro-Tip: Access this pass even during your journey to show at check-in points.")
    
    # 📥 PDF Download Section
    pdf_bytes = generate_ticket_pdf(data)
    st.download_button(
        label="📥 Download Professional PDF Ticket",
        data=pdf_bytes,
        file_name=f"Tripzza_Ticket_REFB{b_id}.pdf",
        mime="application/pdf",
        use_container_width=True,
        type="primary",
        key=f"dl_pdf_{b_id}"
    )

def render_feedback_overlay(db, b_id):
    st.header("Rate Your Expedition")
    st.write("How was your journey to discovery?")

    if st.button("← Back"):
        del st.session_state['give_feedback_id']
        st.rerun()
    
    with st.form("feedback_form", border=True):
        st.subheader("🌟 Overall Sentiment")
        rating = st.select_slider("Select Rating", options=[1, 2, 3, 4, 5], value=5)
        st.write("⭐" * rating)
        
        comments = st.text_area("Share your story...", placeholder="How was the guide, the hotels, and the local vibes?")
        
        recommend = st.toggle("I would recommend this expedition to others", value=True)
        
        if st.form_submit_button("🚀 Deploy Feedback", use_container_width=True, type="primary"):
            user = st.session_state['user']
            msg = f"Rating: {rating}/5\nRecommend: {'Yes' if recommend else 'No'}\nComments: {comments}\nBooking ID: {b_id}"
            success, message = db.submit_feedback(user['u_id'], f"Experience Review #{b_id}", msg)
            if success:
                st.success("Your story has been indexed. Thank you for helping others explore better!")
                time.sleep(1.5)
                del st.session_state['give_feedback_id']
                st.rerun()
            else: st.error(message)

def render_completion_form(db, booking):
    st.title("Finalize Your Expedition 💳")
    b_name = booking.get('display_name') or booking.get('p_name') or "Custom Trip"
    st.write(f"Payment Authorization for journey to **{b_name}**")
    
    if st.button("← Back to Open Requests"):
        del st.session_state['booking_to_complete']
        st.rerun()

    st.divider()
    
    # --- Journey Summary ---
    with st.container(border=True):
        st.subheader("Journey Brief")
        c1, c2, c3 = st.columns(3)
        c1.write(f"**Travelers:** {booking.get('num_of_person', 1)} Explorers")
        c2.write(f"**Deployment:** {booking.get('s_date')}")
        c3.write(f"**Accommodation:** {booking.get('hotel_name', 'Confirmed')}")
        
    # --- Financial Summary ---
    total_amount = float(booking.get('total_amount', 0))
    tax = float(booking.get('tax', 0))
    base_amount = total_amount - tax

    with st.container(border=True):
        p1, p2 = st.columns([2, 1])
        with p1:
            st.write(f"Base Fare & Logistics: ₹{base_amount:,.2f}")
            st.write(f"Tax & Security Fees: ₹{tax:,.2f}")
        with p2:
            st.write("### Payable Total")
            st.header(f"₹{total_amount:,.0f}")
            st.caption("Secure authorized transaction")

    st.write("")
    # --- Secure Payment Vault ---
    st.subheader("Authorized Payment Vault")
    p_c1, p_c2 = st.columns([2, 1])
    with p_c1:
        method = st.radio("Payment Gateway", ["UPI Instant", "Net Banking", "Card Checkout", "Mobile Wallet"], horizontal=True)
        
        # Conditional Method Details
        m_detail = ""
        detail_cols = st.columns(2)
        if method == "UPI Instant":
            upi_id = detail_cols[0].text_input("UPI ID / VPA*", placeholder="user@okaxis")
            m_detail = f"UPI: {upi_id}"
        elif method == "Net Banking":
            bank = detail_cols[0].text_input("Bank Name*", placeholder="e.g., HDFC Bank")
            acc = detail_cols[1].text_input("Account Number (Last 4)*", placeholder="e.g., 9876")
            m_detail = f"Bank: {bank}, Acc: {acc}"
        elif method == "Card Checkout":
            c_name = detail_cols[0].text_input("Cardholder Name*", placeholder="Name on card")
            c_num = detail_cols[1].text_input("Card Number (Last 4)*", placeholder="e.g., 4321")
            m_detail = f"Cardholder: {c_name}, Card: {c_num}"
        elif method == "Mobile Wallet":
            mob = detail_cols[0].text_input("Linked Mobile Number*", placeholder="10-digit number")
            m_detail = f"Wallet Mobile: {mob}"

        # Payer Identity
        sub_c1, sub_c2 = st.columns(2)
        p_name = sub_c1.text_input("Payer Full Name*", value=st.session_state['user'].get('full_name', ''), placeholder="Name on account")
        p_email = sub_c2.text_input("Payer Email Address*", value=st.session_state['user'].get('email', ''), placeholder="Receipt recipient")
        
        # Gateway Selection
        gateway = st.selectbox("Service Provider*", ["GPay", "PhonePe", "Paytm", "Amazon Pay", "HDFC/ICICI NetBanking", "Other"], index=0)
        
        # Auto-generated Transaction ID
        import uuid
        tx_id = f"TRX-{uuid.uuid4().hex[:12].upper()}"
        st.info(f"**Auto-Generated Reference ID:** `{tx_id}`")
        st.caption("This ID will be used to track your payment verification.")
        
        full_desc = m_detail if m_detail else "No specific method details"
    
    with p_c2:
        st.write("<br><br><br>", unsafe_allow_html=True)
        if st.button("🚀 Authorize & Pay", type="primary", use_container_width=True):
            if not tx_id or not p_name or not p_email:
                st.error("Please provide Payer Name, Email, and Transaction ID.")
            else:
                # Use existing booking Data - No re-collection
                update_data = {
                    'adults': booking.get('number_of_adults', 1),
                    'children': booking.get('number_of_children', 0),
                    'rooms': booking.get('number_of_rooms', 1),
                    'room_type': booking.get('room_type', 'Standard'),
                    'meal_plan': booking.get('meal_plan', 'Breakfast Only'),
                    'transport_type': booking.get('transport_type', 'None'),
                    'h_id': booking.get('h_id'),
                    'description': booking.get('description'),
                    'day_wise_plan': booking.get('day_wise_plan')
                }
                
                payment_data = {
                    'u_id': st.session_state['user']['u_id'],
                    'amount': base_amount, 
                    'tax': tax, 
                    'final_amount': total_amount,
                    'method': method,
                    'transaction_id': tx_id,
                    'payer_name': p_name,
                    'payer_email': p_email,
                    'gateway_name': gateway,
                    'description': full_desc,
                    'status': 'Success',
                    'payment_status': 'Confirmed',
                    'booking_status': 'Confirmed'
                }
                
                # Pass empty travelers list as they are already set
                success, msg = db.complete_booking_transaction(booking['b_id'], update_data, [], payment_data)
                if success:
                    st.success("Authorization successful! Journey synchronized.")
                    st.balloons()
                    time.sleep(2)
                    del st.session_state['booking_to_complete']
                    st.rerun()
                else: st.error(msg)
