import streamlit as st
import datetime
import json
import re
import time
import os
from views.utils import render_safe_image, format_datetime, json_serial

def render_custom_package(db, user):
    st.title("Design Your Dream Journey")
    st.write("Tell us your preferences and we'll craft the perfect itinerary.")
    
    # Init session state variables for dynamic summary
    if 'cp_dest' not in st.session_state: st.session_state['cp_dest'] = "Select..."
    if 'cp_date' not in st.session_state: st.session_state['cp_date'] = "Not Set"
    if 'cp_days' not in st.session_state: st.session_state['cp_days'] = "0 Days"
    if 'cp_travelers' not in st.session_state: st.session_state['cp_travelers'] = "0 Person(s)"

    # --- AUTO-FILL TRAVELER 1 FROM PROFILE ---
    if 'user' in st.session_state:
        u = st.session_state['user']
        if f"cp_t_name_0" not in st.session_state or not st.session_state[f"cp_t_name_0"]:
            st.session_state[f"cp_t_name_0"] = u.get('full_name', '')
        if f"cp_t_ph_0" not in st.session_state or not st.session_state[f"cp_t_ph_0"]:
            st.session_state[f"cp_t_ph_0"] = u.get('phone', '')
        if f"cp_t_email_0" not in st.session_state or not st.session_state[f"cp_t_email_0"]:
            st.session_state[f"cp_t_email_0"] = u.get('email', '')
        if f"cp_t_age_0" not in st.session_state or st.session_state[f"cp_t_age_0"] == 0:
            st.session_state[f"cp_t_age_0"] = u.get('age', 20)
        if f"cp_t_gen_0" not in st.session_state:
            st.session_state[f"cp_t_gen_0"] = u.get('gender', 'Male')
        if f"cp_t_id_num_0" not in st.session_state or not st.session_state[f"cp_t_id_num_0"]:
            st.session_state[f"cp_t_id_num_0"] = u.get('aadhaar_number', '') if u.get('aadhaar_number') else u.get('passport_number', '')

    # Layout: Main Form (Left) + Summary (Right)
    main_col, summary_col = st.columns([0.7, 0.3])
    
    # Placeholder for Summary
    summary_placeholder = summary_col.empty()

    # --- INITIALIZE VARIABLES TO PREVENT UnboundLocalError ---
    trans_mode = "None"
    trans_class = "N/A"
    trans_name = ""
    dep_city = ""
    cp_h_id = None
    cp_rooms = 1
    cp_meal_plan = "Breakfast Only"
    cp_hotel_notes = ""

    with main_col:
        # 1. MAKE CUSTOM PACKAGE
        st.subheader("🎒 Make Custom Package")
        
        pkg_name = st.text_input("Package Name*", placeholder="e.g. Magical Kashmir, Bali Paradise")
        
        # Fetch cities
        available_cities = db.get_all_cities()
        
        c1, c2 = st.columns(2)
        with c1:
            # key is needed to persist state on rerun
            city = st.selectbox("Destination City*", ["Select..."] + available_cities, key="cp_city_select")
            if city == "Select...": city = ""
            
            days = st.number_input("Days*", min_value=1, value=5)
            pkg_type = st.selectbox("Package Type*", ["Honeymoon", "Family", "Adventure", "Religious", "Solo", "Corporate"])
            adults = st.number_input("Adults (12+)*", min_value=1, value=1)
            
        with c2:
            category = st.selectbox("Category*", ["Domestic", "International"])
            nights = st.number_input("Nights*", min_value=0, value=4)
            travel_date = st.date_input("Traveling Date*", min_value=datetime.date.today())
            children = st.number_input("Children (0-11)*", min_value=0, value=0)

        st.divider()
        
        # 2. TRAVELER DETAILS
        st.subheader("👨‍👩‍👧‍👦 Traveler Details")
        
        total_pax = int(adults + children)
        collected_travelers = {} # To store valid keys to retrieve later
        
        for i in range(total_pax):
            role = "Adult" if i < adults else "Child"
            with st.expander(f"👤 Traveler {i+1} ({role})*", expanded=(i==0)):
                tc1, tc2, tc3 = st.columns([2, 1, 1])
                with tc1:
                    t_name = st.text_input(f"Full Name*", key=f"cp_t_name_{i}", placeholder="e.g. John Doe")
                with tc2:
                    t_age = st.number_input(f"Age*", min_value=0, max_value=120, key=f"cp_t_age_{i}")
                with tc3:
                    t_gen = st.selectbox(f"Gender*", ["Male", "Female", "Other"], key=f"cp_t_gen_{i}")
                
                # Row 2: Contact/ID
                r2_c1, r2_c2, r2_c3 = st.columns(3)
                with r2_c1:
                    st.text_input(f"Phone Number*", key=f"cp_t_ph_{i}", placeholder="10-digit mobile")
                with r2_c2:
                    st.text_input(f"Email ID", key=f"cp_t_email_{i}", placeholder="Optional")
                with r2_c3:
                    st.selectbox(f"ID Type*", ["Aadhaar", "Passport", "Voter ID", "Driving License"], key=f"cp_t_id_type_{i}")
                
                # Row 3: ID Num & Special
                r3_c1, r3_c2, r3_c3 = st.columns(3)
                with r3_c1:
                    st.text_input(f"ID Number*", key=f"cp_t_id_num_{i}", placeholder="Official ID Number")
                with r3_c2:
                    st.text_input(f"Special Needs?", key=f"cp_t_spl_{i}", placeholder="e.g. Wheelchair")
                with r3_c3:
                    st.file_uploader(f"Digital ID Copy", type=['png', 'jpg', 'pdf'], key=f"cp_t_doc_{i}")
            
        st.divider()
        
        # DYNAMIC SECTIONS
        selected_hotel_info = None
        selected_hotel_price = 0
        selected_logistics_info = None
        selected_activities_list = []
        selected_activities_cost = 0

        if not city:
             st.info("👈 Select a **Destination City** above to unlock Hotels, Transport, and Itinerary planning.")
        else:
            # 3. HOTEL SELECTION
            st.subheader(f"🏨 Available Hotels in {city}")
            hotels = db.get_hotels_by_city(city)
            
            if not hotels:
                st.warning(f"No specific hotels found in {city}. You can request a custom one below.")
                st.info("💡 You can specify your preferred hotel and room requirements in the 'Additional Requirements' section at the bottom.")
            else:
                # Map options to hotel data for price retrieval
                # Filter hotels with available rooms
                available_hotels = [h for h in hotels if h.get('total_room', 0) > 0]
                
                if not available_hotels:
                    st.warning(f"All listed hotels in {city} are currently fully booked.")
                    st.info("💡 You can request a custom hotel in the 'Additional Requirements' section.")
                    sel_hotel_str = "I want to choose my own / Not Listed"
                else:
                    hotel_map = {f"{h['hotel_name']} (₹{h['price']}/night) - {h['total_room']} Left": h for h in available_hotels}
                    hotel_options = list(hotel_map.keys())
                    hotel_options.append("I want to choose my own / Not Listed")
                    
                    sel_hotel_str = st.selectbox("Select Preferred Hotel", hotel_options, key="cp_hotel_sel_box")
                
                if "Not Listed" not in sel_hotel_str:
                    chosen_hotel = hotel_map[sel_hotel_str]
                    cp_h_id = chosen_hotel['h_id']
                    selected_hotel_info = chosen_hotel['hotel_name']
                    
                    # Show Hotel Details
                    with st.container(border=True):
                        h_col1, h_col2 = st.columns([1, 2])
                        with h_col1:
                            render_safe_image(chosen_hotel.get('hotel_img'))
                        with h_col2:
                            st.write(f"### {chosen_hotel['hotel_name']}")
                            st.write(f"📍 **Location:** {chosen_hotel['hotel_city']}")
                            st.write(f"🛏️ **Room Types:** {chosen_hotel.get('room_type', 'Standard')}")
                            st.write(f"🍴 **Default Meal Plan:** {chosen_hotel.get('meal_plan', 'Breakfast')}")
                            if chosen_hotel.get('details_for_hotel'):
                                st.write(f"📝 **Details:** {chosen_hotel['details_for_hotel']}")
                            st.write(f"💰 **Base Price:** ₹{chosen_hotel['price']}/night")
                            st.warning(f"⚡ **Available Rooms:** {chosen_hotel['total_room']}")
                    
                    st.write("#### 📝 Booking Preferences for this Hotel")
                    hc1, hc2 = st.columns(2)
                    with hc1:
                        max_rooms = int(chosen_hotel['total_room'])
                        default_rooms = min(max_rooms, max(1, total_pax // 2))
                        cp_rooms = st.number_input("Number of Rooms Required", min_value=1, max_value=max_rooms, value=default_rooms, key="cp_hotel_rooms")
                        cp_meal_plan = st.selectbox("Meal Plan Preference", 
                                                   ["Room Only", "Breakfast Only", "Half Board (BF+Dinner)", "Full Board (All Meals)"], 
                                                   index=1, key="cp_hotel_meal")
                    with hc2:
                        cp_hotel_notes = st.text_area("Specific Hotel Requests", placeholder="e.g. Higher floor, pool view, extra bed...", key="cp_hotel_notes")
                    
                    # Calculate Hotel Cost: Price * Nights * Rooms
                    selected_hotel_price = float(chosen_hotel.get('price', 0)) * (nights if nights > 0 else 1) * cp_rooms
                else:
                    st.info("Please describe your preferred hotel and room requirements in the notes below.")
            
            st.divider()

            # 4. TRANSPORT
            with st.expander("✈️ Transport Details", expanded=False):
                t1, t2, t3 = st.columns(3)
                with t1:
                    trans_mode = st.selectbox("Mode*", ["None", "Flight", "Train", "Bus"], key='cp_trans_mode')
                
                # Dynamic Options based on Mode
                mode_config = {
                    "None": {"classes": ["N/A"], "label": "N/A"},
                    "Flight": {"classes": ["Economy", "Business", "First Class"], "label": "Airline Name"},
                    "Train": {"classes": ["Sleeper", "3A", "2A", "1A", "CC"], "label": "Train Name/No."},
                    "Bus": {"classes": ["Seater", "Sleeper", "Semi-Sleeper", "Volvo AC"], "label": "Bus Operator"},
                }
                
                current_config = mode_config.get(trans_mode, mode_config["Flight"])
                
                with t2:
                    trans_class = st.selectbox("Class", current_config["classes"], key='cp_trans_class')
                with t3:
                    trans_name = st.text_input(current_config["label"], key='cp_trans_name', placeholder=f"Enter {current_config['label']}")
                
                t4, t5 = st.columns(2)
                with t4:
                    dep_city = st.text_input("Departure City*", key='cp_dep_city', placeholder="e.g. Surat, Ahmedabad")
                with t5:
                    st.text_input("Destination City", value=city, key='cp_dest_city', disabled=True)

            selected_logistics_info = f"{trans_mode} ({trans_class})" if trans_mode != "None" else "None"
            
            # Transport data for DB
            transport_data_payload = {
                'type': trans_mode,
                'name': trans_name,
                'class': trans_class,
                'departure_city': dep_city if dep_city else "Local",
                'destination_city': city
            }
            
            st.divider()
            
            # 5. ITINERARY & ACTIVITIES
            st.subheader(f"📅 Plan Your Itinerary: {city}")
            city_data = db.get_city_activities_and_places(city)
            acts = city_data.get('activities', [])
            plcs = city_data.get('places', [])
                 
            # Store selections per day
            selected_activity_ids_only = []
            selected_place_ids_only = []
            
            if not acts and not plcs:
                 st.info("No specific activities found. You can describe your plans in notes.")
            else:
                 # Loop through days
                 for day in range(1, days + 1):
                     with st.expander(f"Day {day}", expanded=(day==1)):
                         
                         # --- Activities ---
                         if acts:
                             st.write("##### 🏃 Activities")
                             for act in acts:
                                 with st.container(border=True):
                                     ac1, ac2 = st.columns([1, 3])
                                     with ac1:
                                         st.image("https://cdn-icons-png.flaticon.com/512/3175/3175239.png", width=60)
                                     with ac2:
                                         st.write(f"**{act['activity_name']}**")
                                         st.caption(f"📍 {act.get('location', city)} | ⏳ {act['duration']}")
                                         st.write(f"**₹{act['price']} per person**")
                                         if act.get('notes'): st.info(f"ℹ️ {act['notes']}")
                                         
                                         # Unique key: cp_d{day}_act_{id}
                                         if st.checkbox("Add to itinerary", key=f"cp_d{day}_act_{act['ac_id']}"):
                                             selected_activities_list.append(f"Day {day}: Activity - {act['activity_name']}")
                                             selected_activity_ids_only.append(str(act['ac_id']))
                                             # Add cost: Price * Pax
                                             selected_activities_cost += float(act.get('price', 0)) * total_pax

                         # --- Places ---
                         if plcs:
                             st.write("##### 📷 Places")
                             for plc in plcs:
                                 with st.container(border=True):
                                     pc1, pc2 = st.columns([1, 3])
                                     with pc1:
                                         render_safe_image(plc.get('image_url'), fallback_url="https://via.placeholder.com/150")
                                     with pc2:
                                         st.write(f"**{plc['place_name']}**")
                                         st.caption(f"🏛️ {plc['place_type']} | 📍 {plc.get('place_location', 'City Center')}")
                                         st.write(f"_{plc.get('description', 'No description available')}_")
                                         
                                         if st.checkbox("Add to itinerary", key=f"cp_d{day}_plc_{plc['pl_id']}"):
                                             selected_activities_list.append(f"Day {day}: Visit - {plc['place_name']}")
                                             selected_place_ids_only.append(str(plc['pl_id']))
                                             # Places usually free or ticket included? Let's assume 0 for places unless specified
                         
                         # Day Note
                         st.text_area(f"Day {day} custom plan / notes", key=f"cp_day_note_{day}", height=70)

        st.divider()
        st.subheader("📝 Additional Requirements")
        notes = st.text_area("Any other special requests?", placeholder="e.g. Diet preferences, specific stopovers, etc.")
        
    # --- RENDER DYNAMIC SUMMARY ---
    with summary_placeholder.container():
        with st.container(border=True):
            st.subheader("📋 Plan Summary")
            
            st.write(f"**📍 Destination:** {city if city else 'Not Selected'}")
            
            st.divider()
            
            # Date & Duration
            sd1, sd2 = st.columns(2)
            with sd1:
                st.write("**📅 Start Date**")
                st.write(f"{format_datetime(travel_date, '%d %b %Y')}")
            with sd2:
                st.write("**⏱️ Duration**")
                st.write(f"{days} Days / {nights} Nights")

            st.write(f"**👥 Travelers:** {adults} Adults, {children} Children")
            
            st.divider()
            
            # Preferences
            st.write("#### 🏨 Hotel")
            if selected_hotel_info:
                st.success(f"**{selected_hotel_info}**")
                st.write(f"- Rooms: {cp_rooms}")
                st.write(f"- Plan: {cp_meal_plan}")
            else:
                st.caption("Not selected")

            st.write("#### ✈️ Transport")
            if trans_mode != "None":
                st.info(f"{trans_mode} ({trans_class})")
            else:
                st.caption("Not selected") # Price handled by admin
                
            if selected_activities_list:
                st.write(f"#### 🏄 Activities ({len(selected_activities_list)})")
                with st.expander("View List"):
                    for item in selected_activities_list:
                        st.write(f"- {item}")
            
            st.divider()
            
            # PRICE SUMMARY
            st.subheader("💰 Price Summary")
            
            # Constants
            PACKAGE_BASE_PRICE = 5000 * total_pax # Assuming 5000 per person base fee
            
            # Formatting helper
            def fmt(p): return f"₹{p:,.0f}"
            
            col_p1, col_p2 = st.columns([2, 1])
            with col_p1: st.write(f"Package Base ({total_pax} pax)")
            with col_p2: st.write(fmt(PACKAGE_BASE_PRICE))
            
            if selected_hotel_price > 0:
                with col_p1: st.write(f"Hotel ({nights} nts, {cp_rooms} rms)")
                with col_p2: st.write(fmt(selected_hotel_price))
                
            if selected_activities_cost > 0:
                with col_p1: st.write(f"Activities")
                with col_p2: st.write(fmt(selected_activities_cost))
            
            with col_p1: st.write("Transport")
            with col_p2: st.caption("By Admin")
            
            st.divider()
            
            # Totals
            subtotal = PACKAGE_BASE_PRICE + selected_hotel_price + selected_activities_cost
            tax = subtotal * 0.05
            final_total = subtotal + tax
            
            with col_p1: st.write("**Subtotal**")
            with col_p2: st.write(f"**{fmt(subtotal)}**")
            
            with col_p1: st.write("Tax (5%)")
            with col_p2: st.write(fmt(tax))
            
            st.divider()
            st.write(f"### Total: {fmt(final_total)}")
            st.caption("*Transport cost will be added by Admin upon approval.")
            
            # Action Buttons
            # Stacked vertically as requested
            send_req = st.button("Send Request ➔", type="primary", use_container_width=True)
            
            if st.button("🔄 Reset Plan", use_container_width=True):
                keys_to_clear = [k for k in st.session_state.keys() if k.startswith('cp_')]
                for k in keys_to_clear: del st.session_state[k]
                st.rerun()

    # --- SUBMISSION LOGIC ---
    # Trigger if "Send Request" is clicked in sidebar
    if send_req:
         errors = []
         
         # 1. Basic Form Validation
         if not pkg_name or len(pkg_name.strip()) < 5:
            errors.append("❌ Package Name must be at least 5 characters.")
         
         if not city or city == "Select...":
            errors.append("❌ Please select a Destination City.")
         
         if trans_mode != "None" and st.session_state.get('cp_dep_city', '').strip() == "":
            errors.append("❌ Please enter a Departure City for transport.")

         if travel_date < datetime.date.today():
            errors.append("❌ Traveling date cannot be in the past.")

         if days < 1:
            errors.append("❌ Minimum 1 day required for the trip.")
         
         # 2. Traveler Validation & Collection
         email_regex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
         collected_travelers = {}

         for i in range(total_pax):
            role = "Adult" if i < adults else "Child"
            t_name = st.session_state.get(f"cp_t_name_{i}", "").strip()
            t_age = st.session_state.get(f"cp_t_age_{i}", 0)
            t_ph = st.session_state.get(f"cp_t_ph_{i}", "").strip()
            t_email = st.session_state.get(f"cp_t_email_{i}", "").strip()
            t_idn = st.session_state.get(f"cp_t_id_num_{i}", "").strip()
            t_img_file = st.session_state.get(f"cp_t_doc_{i}")

            # --- Validation Checks ---
            from views.utils import validate_name, validate_phone, validate_email

            if not validate_name(t_name):
                errors.append(f"❌ Traveler {i+1} ({role}): Valid full name (min 3 characters) is required.")
            
            if not validate_phone(t_ph):
                errors.append(f"❌ Traveler {i+1}: Valid 10-digit mobile number is required.")
            
            if t_email and not validate_email(t_email):
                errors.append(f"❌ Traveler {i+1}: Please enter a valid email address.")
            
            if not t_idn or len(t_idn) < 5:
                errors.append(f"❌ Traveler {i+1}: Valid ID Proof Number is mandatory.")
            
            if role == "Adult" and t_age < 12:
                errors.append(f"❌ Traveler {i+1} is listed as an Adult but age is {t_age} (Must be 12+).")
            elif role == "Child" and (t_age < 0 or t_age > 11):
                errors.append(f"❌ Traveler {i+1} is listed as a Child but age is {t_age} (Must be 0-11).")

            # Save Doc if uploaded
            doc_path = None
            if t_img_file:
                try:
                    save_dir = "uploads"
                    if not os.path.exists(save_dir): os.makedirs(save_dir)
                    fname = f"cp_id_{int(time.time())}_{i}_{t_img_file.name}"
                    fpath = os.path.join(save_dir, fname)
                    with open(fpath, "wb") as f: f.write(t_img_file.getbuffer())
                    doc_path = fpath
                except: pass

            collected_travelers[f"traveler_{i+1}"] = {
                "name": t_name, "age": t_age, "gender": st.session_state.get(f"cp_t_gen_{i}"),
                "phone": t_ph, "email": t_email, "id_type": st.session_state.get(f"cp_t_id_type_{i}"),
                "id_num": t_idn, "doc_path": doc_path, "special": st.session_state.get(f"cp_t_spl_{i}")
            }

         if errors:
            st.error("### ⚠️ Please fix the following errors:")
            for err in errors: st.markdown(err)
            return

         if True:
             # Update session summary display
             st.session_state['cp_dest'] = city
             st.session_state['cp_date'] = str(travel_date)
             
             # Construct Full Itinerary for day_wise_plan
             full_itinerary = {}
             for d in range(1, days+1):
                 day_key = f"Day {d}"
                 
                 # Find activities for this day
                 day_acts = []
                 first_act = None
                 day_cost = 0
                 
                 for act in acts:
                     if st.session_state.get(f"cp_d{d}_act_{act['ac_id']}"):
                         day_acts.append(act['activity_name'])
                         price = float(act.get('price', 0))
                         day_cost += price * total_pax
                         if not first_act:
                             first_act = {
                                 "id": str(act['ac_id']),
                                 "name": act['activity_name'],
                                 "price": str(price)
                             }
                             
                 # Find places for this day
                 day_visits = []
                 first_place = None
                 for plc in plcs:
                     if st.session_state.get(f"cp_d{d}_plc_{plc['pl_id']}"):
                         day_visits.append(plc['place_name'])
                         if not first_place:
                             first_place = {
                                 "id": str(plc['pl_id']),
                                 "name": plc['place_name'],
                                 "price": "0"
                             }

                 day_data = {
                     "notes": st.session_state.get(f"cp_day_note_{d}", "").strip(),
                     "place": first_place,
                     "visits": day_visits,
                     "activity": first_act,
                     "activities": day_acts,
                     "daily_estimated_cost": day_cost
                 }
                 full_itinerary[day_key] = day_data

             full_req = {
                "travelers": collected_travelers,
                "departure_city": st.session_state.get('cp_dep_city', 'Local'),
                "preferences": {
                    "hotel": {
                        "h_id": cp_h_id,
                        "name": selected_hotel_info,
                        "rooms": cp_rooms,
                        "meal_plan": cp_meal_plan,
                        "special_requests": cp_hotel_notes
                    },
                    "transport": selected_logistics_info,
                    "activities_requested": selected_activities_list,
                    "activity_ids": ",".join(list(set(selected_activity_ids_only + selected_place_ids_only)))
                },
                "itinerary": full_itinerary,
                "notes": notes,
                "price_estimate": {
                    "subtotal": subtotal, "tax": tax, "final": final_total
                }
             }
             req_json = json.dumps(full_req, default=json_serial)
             
             # Construct Detailed Price Summary for Description
             price_summary_text = f"💰 Price Summary:\n"
             price_summary_text += f"- Base Package ({total_pax} pax): ₹{PACKAGE_BASE_PRICE:,.2f}\n"
             if selected_hotel_price > 0:
                 price_summary_text += f"- Hotel ({selected_hotel_info}): ₹{selected_hotel_price:,.2f}\n"
             if selected_activities_cost > 0:
                 price_summary_text += f"- Activities: ₹{selected_activities_cost:,.2f}\n"
             price_summary_text += f"- Subtotal: ₹{subtotal:,.2f}\n"
             price_summary_text += f"- Tax (5%): ₹{tax:,.2f}\n"
             price_summary_text += f"-------------------\n"
             price_summary_text += f"✅ Grand Total: ₹{final_total:,.2f}"

             combined_desc = f"Custom Package Request: {pkg_name or 'Untitled Trip'}\nDestination: {city}\n\n{price_summary_text}"
             
             # Combined Activity & Place IDs
             activity_id_str = ",".join(list(set(selected_activity_ids_only + selected_place_ids_only)))

             # Day Wise Plan: Use 'full_itinerary' which contains notes, activities and places per day
             db_day_wise_plan = json.dumps(full_itinerary, default=json_serial)

             # Assuming budget is Base + Hotel + Activities
             est_budget = PACKAGE_BASE_PRICE + selected_hotel_price + selected_activities_cost

             # Convert collected_travelers dict to list for DB method
             travelers_list = list(collected_travelers.values())

             success = False
             msg = ""
             
             with st.spinner("🚀 Designing your dream journey... Please wait..."):
                 success, msg = db.create_custom_booking_request(  
                    user['u_id'], destination=city, days=days, budget=est_budget, 
                    requirements=req_json, adults=adults, children=children, 
                    start_date=travel_date,
                    package_name=pkg_name, category=category, package_type=pkg_type, nights=nights,
                    travelers_list=travelers_list,
                    h_id=cp_h_id, num_rooms=cp_rooms, meal_plan=cp_meal_plan,
                    room_type="Standard", # Defaulting to standard for custom
                    tax=tax, final_total=final_total,
                    transport_data=transport_data_payload,
                    activity_ids=activity_id_str,
                    description=combined_desc,
                    day_wise_plan=db_day_wise_plan
                 )
            
             if success:
                 st.toast("Request Created Successfully!", icon="🎉")
                 st.success("✅ Your custom journey is being designed! It now appears in 'My Bookings'.")
                 st.balloons()
                 # Optional: Reset after success
            #      time.sleep(2)
            #      st.rerun()
             else:
                 st.error(f"Error: {msg}")
