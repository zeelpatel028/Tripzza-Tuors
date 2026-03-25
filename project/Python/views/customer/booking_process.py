import streamlit as st
import time
import os
import re
import json
from datetime import datetime, date
import pandas as pd
from views.utils import render_safe_image, format_datetime, ensure_date, json_serial

def render_booking_wizard(db):
    if 'booking_package_id' not in st.session_state:
        st.error("No package selected.")
        if st.button("Go Back", use_container_width=True):
            st.rerun()
        return

    p_id = st.session_state['booking_package_id']
    package = db.get_package_details(p_id)
    
    if not package:
        st.error("Package details not found.")
        return

    # --- Top Navigation ---
    if st.button("← Back to Packages", key="top_back_btn"):
        del st.session_state['booking_package_id']
        st.rerun()

    # --- Header ---
    st.header("📝 Review Your Booking")
    st.write("Verify your trip details before submitting the request.")
    st.divider()

    # --- Layout: Left (Details) vs Right (Summary) ---
    col_main, col_sidebar = st.columns([0.75, 0.25], gap="large")

    # Initialize Session Defaults if not present
    defaults = {
        'bk_adults': 1, 'bk_children': 0, 'bk_rooms_count': 1,
        'bk_room_type': "Standard", 'bk_meal_plan': "Breakfast Only",
        'bk_trans_mode': "None", 'bk_date': datetime.today().date()
    }
    for k, v in defaults.items():
        if k not in st.session_state:
            st.session_state[k] = v

    # --- AUTO-FILL TRAVELER 1 FROM PROFILE ---
    if 'user' in st.session_state:
        u = st.session_state['user']
        if f"t_name_0" not in st.session_state or not st.session_state[f"t_name_0"]:
            st.session_state[f"t_name_0"] = u.get('full_name', '')
        if f"t_ph_0" not in st.session_state or not st.session_state[f"t_ph_0"]:
            st.session_state[f"t_ph_0"] = u.get('phone', '')
        if f"t_email_0" not in st.session_state or not st.session_state[f"t_email_0"]:
            st.session_state[f"t_email_0"] = u.get('email', '')
        if f"t_dob_0" not in st.session_state or not st.session_state[f"t_dob_0"]:
            st.session_state[f"t_dob_0"] = ensure_date(u.get('dob'))
        if f"t_age_0" not in st.session_state or st.session_state[f"t_age_0"] == 0:
            st.session_state[f"t_age_0"] = u.get('age', 20)
        if f"t_gen_0" not in st.session_state or not st.session_state[f"t_gen_0"]:
            st.session_state[f"t_gen_0"] = u.get('gender', 'Male')
        if f"t_idn_0" not in st.session_state or not st.session_state[f"t_idn_0"]:
            st.session_state[f"t_idn_0"] = u.get('aadhaar_number', '') if u.get('aadhaar_number') else u.get('passport_number', '')

    # --- LEFT COLUMN: ACCORDION SECTIONS ---
    with col_main:
        
        # 1. Package Details
        with st.expander("📦 Package Details", expanded=False):
            st.info(f"**Selected Package:** {package['p_name']} ({package['days']}D/{package['nights']}N) in {package['p_city']}")
            
            # --- Description ---
            if package.get('description'):
                st.write(package['description'])
            
            st.divider()
            
            # --- Read-Only DB Data ---
            md1, md2, md3, md4 = st.columns(4)
            with md1: st.write(f"**Category:**\n{package.get('category', 'N/A')}")
            with md2: st.write(f"**Type:**\n{package.get('p_type', 'N/A')}")
            with md3: st.write(f"**Hotel Star:**\n{'⭐' * int(package.get('hotel_stars') or 3)}")
            with md4: st.write(f"**Base Price:**\n₹{package.get('per_person_price', 0):,.0f}/person")
            
        # 2. Travel Dates & Guests (New Section for Inputs)
        st.subheader("📅 Travel Dates & Guests")
        with st.container(border=True):
            c1, c2, c3 = st.columns(3)
            with c1:
                adults = st.number_input("Adults (12+)", min_value=1, key='bk_adults')
            with c2:
                children = st.number_input("Children (5-11)", min_value=0, key='bk_children')
            with c3:
                travel_date = st.date_input("Travel Date", key='bk_date')

        # 2. Traveler Details (Dynamic Accordions per Traveler)
        total_pax = int(adults + children)
        travelers_data = [] 
        
        for i in range(total_pax):
            role = "Adult" if i < adults else "Child"
            with st.expander(f"👤 Traveler {i+1} ({role})", expanded=False):
                tc1, tc2, tc3 = st.columns([2, 1, 1])
                with tc1:
                    st.text_input(f"Full Name", key=f"t_name_{i}", placeholder="e.g. John Doe")
                with tc2:
                    st.number_input(f"Age", min_value=0, max_value=120, key=f"t_age_{i}")
                with tc3:
                    st.selectbox(f"Gender", ["Male", "Female", "Other"], key=f"t_gen_{i}")
                
                # --- Row 2: Contact & Identification ---
                r2_c1, r2_c2, r2_c3 = st.columns(3)
                with r2_c1:
                    st.text_input(f"Phone", key=f"t_ph_{i}", placeholder="Contact Number")
                with r2_c2:
                    st.text_input(f"Email", key=f"t_email_{i}", placeholder="Optional")
                with r2_c3:
                    
                    st.date_input(f"DOB", value=ensure_date(st.session_state.get(f"t_dob_{i}")), min_value=date(1900, 1, 1), key=f"t_dob_{i}")

                # --- Row 3: ID Proof & Special ---
                r3_c1, r3_c2, r3_c3 = st.columns(3)
                with r3_c1:
                    st.selectbox(f"ID Type", ["Aadhar Card", "Passport", "Voter ID", "PAN Card"], key=f"t_id_type_{i}")
                with r3_c2:
                    st.text_input(f"ID Number", key=f"t_idn_{i}")
                with r3_c3:
                    st.text_input(f"Special Needs?", key=f"t_spl_{i}", placeholder="Wheelchair, Veg Meal...")
                
                # --- Row 4: ID Image ---
                st.file_uploader("Upload ID Proof (Image/PDF)", type=['png', 'jpg', 'jpeg', 'pdf'], key=f"t_img_{i}")

        # 3. Hotel Selection
        with st.expander("🏨 Hotel Selection", expanded=False):
            # Fetch specific hotel linked to this package
            linked_hotel = db.get_hotel_by_package_id(p_id)
            
            if linked_hotel:
                st.info(f"**Included Hotel:** {linked_hotel['hotel_name']}")
                
                # --- Display Full Hotel Details ---
                render_safe_image(linked_hotel.get('hotel_img'))
                
                hd1, hd2 = st.columns([2, 1])
                with hd1:
                    st.write(f"**City:** {linked_hotel.get('hotel_city')}")
                    # Description removed as per request
                    if linked_hotel.get('ex_req_hotel'):
                        st.caption(f"**Extras:** {linked_hotel['ex_req_hotel']}")
                with hd2:
                    st.write(f"**Room Type:** {linked_hotel.get('room_type', 'Standard')}")
                    st.write(f"**Meals:** {linked_hotel.get('meal_plan', 'N/A')}")
                    st.write(f"**Best Rate:** ₹{float(linked_hotel.get('price', 0)):,.0f}")
                
                # Auto-select this hotel
                st.session_state['bk_hotel_id'] = linked_hotel['h_id']
                hotel_price = float(linked_hotel['price'] or 0.0)
                selected_hotel_name = linked_hotel['hotel_name']
                
                # Hidden generic controls for compatibility if needed, or just set defaults
                room_type_def = linked_hotel.get('room_type', 'Standard')
                meal_plan_def = linked_hotel.get('meal_plan', 'Breakfast Only')

            else:
                # Fallback to City Search if no direct link (Legacy/Robustness)
                st.warning(f"No specific hotel linked. Showing options in {package['p_city']}.")
                city = package['p_city']
                hotels = db.get_hotels_by_city(city)
                
                if not hotels:
                    hotel_cat = st.selectbox("Hotel Category", ["3 Star", "4 Star", "5 Star"], key='bk_hotel_generic')
                    hotel_price = {"3 Star": 0, "4 Star": 1500, "5 Star": 3500}[hotel_cat]
                    selected_hotel_name = hotel_cat
                    room_type_def = "Standard" # Default
                    meal_plan_def = "Breakfast Only" # Default
                else:
                    hotel_options = {h['h_id']: f"{h['hotel_name']} (+₹{h['price']})" for h in hotels}
                    if 'bk_hotel_id' not in st.session_state or st.session_state['bk_hotel_id'] not in hotel_options:
                            st.session_state['bk_hotel_id'] = list(hotel_options.keys())[0]
                    
                    hotel_id = st.radio("Choose Hotel", list(hotel_options.keys()), 
                                        format_func=lambda x: hotel_options[x], key='bk_hotel_id')
                    
                    sel_hotel = next((h for h in hotels if h['h_id'] == hotel_id), None)
                    hotel_price = float(sel_hotel['price'] or 0.0) if sel_hotel else 0.0
                    selected_hotel_name = sel_hotel['hotel_name'] if sel_hotel else "Standard"
                    room_type_def = "Standard" # Default
                    meal_plan_def = "Breakfast Only" # Default

            st.divider()
            
            # Allow user to customize Room Count regardless of hotel source
            r1, r2, r3 = st.columns(3)
            with r1:
                # If linked hotel has fixed room type, show it as disabled or just text. 
                # For now, allowing override or read-only based on requirement. 
                # Let's keep it selectable for upgrades if logic permits, else lock it.
                # User asked to SHOW data, not necessarily lock it. But usually linked means fixed.
                # Let's show the dropdown but default to the linked one.
                room_type = st.selectbox("Room Type", ["Standard", "Deluxe", "Suite"], key='bk_room_type')
            with r2:
                rooms_count = st.number_input("Rooms", min_value=1, key='bk_rooms_count')
            with r3:
                meal_plan = st.selectbox("Meal Plan", ["Breakfast Only", "Half Board", "Full Board"], key='bk_meal_plan')

        # 4. Transport Details
        with st.expander("✈️ Transport Details", expanded=False):
            t1, t2, t3 = st.columns(3)
            with t1:
                trans_mode = st.selectbox("Mode", ["Flight", "Train", "Bus"], key='bk_trans_mode')
            
            # Dynamic Options based on Mode
            mode_config = {
                "Flight": {"classes": ["Economy", "Business", "First Class"], "label": "Airline Name"},
                "Train": {"classes": ["Sleeper", "3A", "2A", "1A", "CC"], "label": "Train Name/No."},
                "Bus": {"classes": ["Seater", "Sleeper", "Semi-Sleeper", "Volvo AC"], "label": "Bus Operator"},
            }
            
            # Default to Flight if something goes wrong, though selectbox handles it
            current_config = mode_config.get(trans_mode, mode_config["Flight"])
            
            with t2:
                trans_class = st.selectbox("Class", current_config["classes"], key='bk_trans_class')
            with t3:
                trans_name = st.text_input(current_config["label"], key='bk_trans_name', placeholder=f"Enter {current_config['label']}")
            
            t4, t5 = st.columns(2)
            with t4:
                st.text_input("Departure City", key='bk_dep_city', placeholder="e.g. Surat, Ahmedabad")
            with t5:
                st.text_input("Destination City", value=package['p_city'], key='bk_dest_city', placeholder="Trip Destination")
        
        # 5. Trip Plan & Activities
        with st.expander(f"📅 Trip Plan & Activities (in {package['p_city']})", expanded=True):
             st.caption("Customize your daily plan. Select items to add them to your itinerary:")
             
             city_data = db.get_city_activities_and_places(package['p_city'])
             activities = city_data.get('activities', [])
             places = city_data.get('places', [])
             
             total_days = package['days']
             selected_activity_ids = set() # Use set to avoid duplicates if selected on multiple days
             day_plans_text = []

             # Display Day-wise Plan
             for day in range(1, total_days + 1):
                 # Default expanded only for Day 1
                 with st.expander(f"Day {day}", expanded=(day==1)):
                     if not activities and not places:
                         st.info("No specific activities found for this city.")
                     
                     # --- Activities Section ---
                     if activities:
                         st.subheader("🏃 Activities")
                         for act in activities:
                             # Card-like Layout
                             with st.container(border=True):
                                 c1, c2 = st.columns([1, 3])
                                 with c1:
                                     # No image column in activity table, using generic placeholder
                                     st.image("https://cdn-icons-png.flaticon.com/512/3175/3175239.png", width=80) 
                                 with c2:
                                     st.write(f"**{act['activity_name']}**")
                                     st.caption(f"📍 {act.get('location', package['p_city'])} | ⏳ {act['duration']}")
                                     
                                     # Extra DB Details
                                     details = []
                                     if act.get('activity_type'): details.append(f"Type: {act['activity_type']}")
                                     if act.get('difficulty_level'): details.append(f"Level: {act['difficulty_level']}")
                                     if act.get('start_time'): details.append(f"Time: {act['start_time']} - {act.get('end_time', '')}")
                                     if details:
                                         st.write(" • ".join(details))
                                         
                                     st.write(f"**₹{act['price']} per person**")
                                     if act.get('notes'):
                                         st.info(f"ℹ️ {act['notes']}")
                                         
                                     # Unique key per day per activity
                                     if st.checkbox("Select", key=f"d{day}_act_{act['ac_id']}"):
                                         selected_activity_ids.add(str(act['ac_id']))
                     
                     # --- Places Section ---
                     if places:
                         st.subheader("📷 Places")
                         for plc in places:
                             with st.container(border=True):
                                 c1, c2 = st.columns([1, 3])
                                 with c1:
                                     # Use place_img from DB
                                     render_safe_image(plc.get('place_img'), fallback_url="https://images.unsplash.com/photo-1467269204594-9661b134dd2b?q=80&w=400")
                                 with c2:
                                     st.write(f"**{plc['place_name']}**")
                                     st.caption(f"🏛️ {plc['place_type']} | 📍 {plc.get('place_location', 'City Center')}")
                                     st.write(f"_{plc['description']}_")
                                     if st.checkbox("Select", key=f"d{day}_plc_{plc['pl_id']}"):
                                         selected_activity_ids.add(f"P{plc['pl_id']}")

                     # --- Custom Plan Input ---
                     st.subheader("📝 Add Your Plan")
                     custom_note = st.text_area(f"Describe your own plans for Day {day}...", key=f"note_d{day}")
                     if custom_note:
                         day_plans_text.append(f"Day {day}: {custom_note}")

             # Store for submission
             st.session_state['selected_activity_ids'] = ",".join(list(selected_activity_ids))
             # We might want to store day_plans_text somewhere, but currently schema limited.
             # For now, maybe append to special request if critical, or valid just for UI interaction as implies.
             
        # --- Value Calcs ---
        # Calculate Activity Cost dynamically
        activity_total_cost = 0
        act_price_map = {str(a['ac_id']): float(a['price']) for a in activities}
        for aid in selected_activity_ids:
             if aid in act_price_map:
                 activity_total_cost += act_price_map[aid] * (adults + children)

        try:
            base_price = float(package['per_person_price'] or 0.0)
        except:
            base_price = 0.0
            
        room_surcharge = {"Standard": 0, "Deluxe": 1500, "Suite": 4000}
        meal_surcharge = {"Breakfast Only": 0, "Half Board": 800, "Full Board": 1500}
        
        # Transport cost determined by Admin
        trans_cost = 0 

        pp_adult = base_price + hotel_price + meal_surcharge[meal_plan]
        pp_child = (base_price * 0.7) + (hotel_price * 0.5) + (meal_surcharge[meal_plan] * 0.7)
        room_total_cost = rooms_count * room_surcharge[room_type]
        
        total_trip_cost = (adults * pp_adult) + (children * pp_child) + room_total_cost + activity_total_cost
        gst = total_trip_cost * 0.05
        final_total = total_trip_cost + gst
        
        # Payment Method Removed as per request (Defaulting to 'Request/Online')
        payment_method = "Online Request"


    # --- RIGHT COLUMN: SUMMARY SIDEBAR ---
    with col_sidebar:
        st.subheader("🧾 Trip Summary")
        with st.container(border=True):
            render_safe_image(package.get('image_url'))
            
            st.write(f"**📍 Destination**")
            st.subheader(package['p_city'])
            st.caption(f"{package['p_name']}")
            
            st.divider()
            
            sd1, sd2 = st.columns(2)
            with sd1:
                st.write("**📅 Start Date**")
                st.write(f"{format_datetime(travel_date, '%d %b %Y')}")
            with sd2:
                st.write("**⏱️ Duration**")
                st.write(f"{package['days']} Days / {package['nights']} Nights")

            st.write("")
            st.write(f"**👥 Travelers:** {adults} Adults, {children} Children")
            
            st.divider()
            
            st.write("#### 🏨 Stay")
            st.success(f"{selected_hotel_name} ({rooms_count}x {room_type})")
            st.caption(f"Meal Plan: {meal_plan}")

            st.write("#### ✈️ Transport")
            if trans_mode != "None":
                st.info(f"{trans_mode} ({trans_class})")
            else:
                st.caption("Not selected")
            
            st.divider()
            st.subheader("💰 Price Summary")
            
            # Formatting helper
            def fmt(p): return f"₹{p:,.0f}"

            c1, c2 = st.columns([2, 1])
            
            # Base Package (Adults + Children)
            base_total = (adults * base_price) + (children * base_price * 0.7)
            c1.write(f"Package Base ({adults+children} pax)")
            c2.write(fmt(base_total))
            
            # Hotel Cost (if added separately in formula, currently part of pp_adult, simplifying display)
            # In current logic, hotel_price is per person. 
            # We will just show grouped line items as per user request to "make same custom package"
            # But here logic is per-person based. I will stick to existing math but format like Custom Package.
            
            # Breakdown by category for cleaner look
            hotel_total = (adults * hotel_price) + (children * hotel_price * 0.5)
            if hotel_total > 0:
                 c1.write(f"Hotel ({selected_hotel_name})")
                 c2.write(fmt(hotel_total))
                 
            # Add Room/Meal upgrades
            upgrades = room_total_cost + (adults * meal_surcharge[meal_plan]) + (children * meal_surcharge[meal_plan] * 0.7)
            if upgrades > 0:
                 c1.write("Upgrades (Room/Meal)")
                 c2.write(fmt(upgrades))
                 
            # Activities
            if activity_total_cost > 0:
                 c1.write("Activities")
                 c2.write(fmt(activity_total_cost))
                 
            # Transport
            c1.write(f"Transport ({trans_mode})")
            c2.caption("By Admin")
            
            st.divider()
            
            # Totals
            c1.write("**Subtotal**")
            c2.write(f"**{fmt(total_trip_cost)}**")
            
            c1.write("GST (5%)")
            c2.write(fmt(gst))
            
            st.divider()
            st.write(f"### Total: {fmt(final_total)}")
            st.caption("Total Payable Amount")
            
            # --- FINAL ACTION ---
            if st.button("Send Request ➔", type="primary", use_container_width=True):
                # 1. Trip Level Validation
                if travel_date < datetime.today().date():
                    st.error("❌ Travel date cannot be in the past.")
                    return

                # 2. Traveler Data Collection & Validation
                email_regex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
                
                travelers_data_collected = []
                missing_info = False
                
                for i in range(total_pax):
                    role = "Adult" if i < adults else "Child"
                    t_name = st.session_state.get(f"t_name_{i}", "").strip()
                    t_age = st.session_state.get(f"t_age_{i}", 0)
                    t_gen = st.session_state.get(f"t_gen_{i}")
                    t_ph = st.session_state.get(f"t_ph_{i}", "").strip()
                    t_email = st.session_state.get(f"t_email_{i}", "").strip()
                    t_dob = st.session_state.get(f"t_dob_{i}")
                    t_id_type = st.session_state.get(f"t_id_type_{i}")
                    t_idn = st.session_state.get(f"t_idn_{i}", "").strip()
                    t_spl = st.session_state.get(f"t_spl_{i}", "")
                    t_img_file = st.session_state.get(f"t_img_{i}")
                    
                    # --- Individual Field Validations ---
                    from views.utils import validate_name, validate_phone, validate_email
                    
                    if not validate_name(t_name):
                        st.error(f"❌ Traveler {i+1} ({role}): Please enter a valid full name (min 3 chars).")
                        missing_info = True; break
                        
                    if not validate_phone(t_ph):
                        st.error(f"❌ Traveler {i+1}: Please enter a valid 10-digit mobile number.")
                        missing_info = True; break
                        
                    if t_email and not validate_email(t_email):
                        st.error(f"❌ Traveler {i+1}: Please enter a valid email address.")
                        missing_info = True; break

                    if not t_idn or len(t_idn) < 5: # Basic length check for ID
                        st.error(f"❌ Traveler {i+1}: Valid ID Proof Number is mandatory.")
                        missing_info = True; break

                    if not t_img_file:
                        st.error(f"❌ Traveler {i+1}: Please upload a digital copy of the ID Proof.")
                        missing_info = True; break

                    # Age vs Role Validation
                    if role == "Adult" and t_age < 12:
                        st.error(f"❌ Traveler {i+1} is listed as Adult but age is {t_age} (Must be 12+).")
                        missing_info = True; break
                    if role == "Child" and (t_age < 5 or t_age > 11):
                        st.error(f"❌ Traveler {i+1} is listed as Child but age is {t_age} (Must be 5-11).")
                        missing_info = True; break

                    # Handle Image Save
                    img_path = None
                    if t_img_file:
                        try:
                            save_dir = "uploads"
                            if not os.path.exists(save_dir):
                                os.makedirs(save_dir)
                            
                            file_ext = t_img_file.name.split('.')[-1]
                            fname = f"id_{int(time.time())}_{i}.{file_ext}"
                            fpath = os.path.join(save_dir, fname)
                            
                            with open(fpath, "wb") as f:
                                f.write(t_img_file.getbuffer())
                            
                            img_path = fpath
                        except Exception as e:
                            st.error(f"Failed to save image for {t_name}: {e}")
                            missing_info = True; break

                    travelers_data_collected.append({
                        "name": t_name, "age": t_age, "gender": t_gen, 
                        "phone": t_ph, "email": t_email, "dob": t_dob,
                        "id_type": t_id_type, "id_number": t_idn, 
                        "special": t_spl, "id_img": img_path
                    })

                # 3. Transport Validation
                if not missing_info and trans_mode != "None":
                    if not trans_name.strip():
                        st.error(f"❌ Please enter the {trans_mode} Name/Operator details.")
                        missing_info = True

                if not missing_info:
                    # Execute Booking
                    try:
                        user_id = st.session_state['user']['u_id']
                        
                         # 1. Gather Itinerary Data (Activities, Places, Notes per Day)
                        itinerary_json = {}
                        all_selected_ids = set()
                        total_pax = adults + children
                        
                        for day in range(1, package['days'] + 1):
                            day_key = f"Day {day}"
                            
                            day_acts_names = []
                            first_act = None
                            day_cost = 0
                            for act in activities:
                                if st.session_state.get(f"d{day}_act_{act['ac_id']}"):
                                    day_acts_names.append(act['activity_name'])
                                    all_selected_ids.add(str(act['ac_id']))
                                    price = float(act.get('price', 0))
                                    day_cost += price * total_pax
                                    if not first_act:
                                        first_act = {
                                            "id": str(act['ac_id']),
                                            "name": act['activity_name'],
                                            "price": str(price)
                                        }
                            
                            day_plcs_names = []
                            first_place = None
                            for plc in places:
                                if st.session_state.get(f"d{day}_plc_{plc['pl_id']}"):
                                    day_plcs_names.append(plc['place_name'])
                                    all_selected_ids.add(f"P{plc['pl_id']}")
                                    if not first_place:
                                        first_place = {
                                            "id": str(plc['pl_id']),
                                            "name": plc['place_name'],
                                            "price": "0"
                                        }
                                    
                            day_note = st.session_state.get(f"note_d{day}", "").strip()
                            itinerary_json[day_key] = {
                                "notes": day_note,
                                "place": first_place,
                                "visits": day_plcs_names,
                                "activity": first_act,
                                "activities": day_acts_names,
                                "daily_estimated_cost": day_cost
                            }

                        # 2. Construct Payment Summary for Description
                        pay_summary = f"Package: {package['p_name']}\n"
                        pay_summary += f"Total Pax: {adults + children} ({adults}A, {children}C)\n\n"
                        pay_summary += f"💰 Price Summary:\n"
                        pay_summary += f"- Base Price: ₹{base_total:,.0f}\n"
                        if hotel_total > 0: 
                            hotel_name = selected_hotel_name if selected_hotel_name else "Selected Hotel"
                            pay_summary += f" - Hotel ({hotel_name}): ₹{hotel_total:,.0f}\n"
                        if upgrades > 0: pay_summary += f" - Upgrades: ₹{upgrades:,.0f}\n"
                        if activity_total_cost > 0: pay_summary += f" - Activities: ₹{activity_total_cost:,.0f}\n"
                        pay_summary += f"- GST (5%): ₹{gst:,.0f}\n"
                        pay_summary += f"-------------------\n"
                        pay_summary += f"✅ Grand Total: ₹{final_total:,.0f}"

                        res, data = db.create_initial_booking(user_id, p_id, travel_date)
                        
                        if res:
                            b_id = data['b_id']
                            act_ids_str = ",".join(all_selected_ids)
                            
                            update_data = {
                                'adults': adults, 'children': children,
                                'rooms': rooms_count, 'room_type': room_type,
                                'h_id': st.session_state.get('bk_hotel_id'),
                                'meal_plan': meal_plan,
                                'transport_type': trans_mode,
                                'total_amount': total_trip_cost,
                                'tax_amount': gst,
                                'final_amount': final_total,
                                'travel_date': travel_date,
                                'description': pay_summary,
                                'day_wise_plan': json.dumps(itinerary_json, default=json_serial)
                            }
                            payment_data = {
                                'u_id': user_id,
                                'method': payment_method,
                                'transaction_id': f"TXN{int(time.time())}",
                                'amount': total_trip_cost,
                                'tax': gst,
                                'final_amount': final_total,
                                'activity_ids': act_ids_str,
                                'payment_status': 'Pending',
                                'booking_status': 'Pending'
                            }
                            
                            transport_data = {
                                'type': trans_mode,
                                'name': trans_name,
                                'class': trans_class,
                                'price': trans_cost,
                                'departure_city': st.session_state.get('bk_dep_city', 'Local'),
                                'destination_city': st.session_state.get('bk_dest_city', package['p_city']),
                                'departure_date': travel_date
                            }
                            
                            succ, msg = db.complete_booking_transaction(b_id, update_data, travelers_data_collected, payment_data, transport_data)
                            
                            if succ:
                                st.balloons()
                                st.success("Booking Confirmed!")
                                time.sleep(2)
                                del st.session_state['booking_package_id']
                                # Clean up other session keys if needed
                                st.rerun()
                            else:
                                st.error(f"Failed: {msg}")
                        else:
                            st.error("Booking Init Failed")
                    except Exception as e:
                        st.error(f"Error: {e}")
