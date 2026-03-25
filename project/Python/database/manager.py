import hashlib
import uuid
import time
import json
from datetime import datetime, date, timedelta
from supabase import create_client, Client
import streamlit as st

class DBManager:
    """
    Unified Database Manager using Supabase.
    Consolidated from manager.py (MySQL) and supabase_manager.py.
    """
    def __init__(self):
        # Configuration
        import os
        print(f"Tripzza DBManager (Supabase) Loaded from: {os.path.abspath(__file__)}")
        self.url = "https://pihmczncaqiuelzplxhe.supabase.co"
        self.key = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBpaG1jem5jYXFpdWVsenBseGhlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjgzODYzNTcsImV4cCI6MjA4Mzk2MjM1N30.JGtq1EzeYdMyuJGnOdlRHdSiGE-7iA4AgR4aGVrBjfY"
        self.supabase: Client = create_client(self.url, self.key)

    def hash_password(self, password):
        return hashlib.sha256(password.encode()).hexdigest()

    def _stringify_dates(self, data):
        """Recursively convert date/datetime objects to ISO strings in a dictionary or list."""
        if isinstance(data, dict):
            return {k: self._stringify_dates(v) for k, v in data.items()}
        elif isinstance(data, list):
            return [self._stringify_dates(v) for v in data]
        elif isinstance(data, (date, datetime)):
            return data.isoformat()
        return data

    # ---------- User Management ----------

    def create_user(self, full_name, email, password, phone=""):
        try:
            # Check if user exists
            res = self.supabase.table("user").select("u_id").eq("email", email).execute()
            if res.data:
                return False, "Email already exists"

            u_id = str(uuid.uuid4())
            hashed_pw = self.hash_password(password)
            
            data = {
                "u_id": u_id,
                "full_name": full_name,
                "email": email,
                "password": hashed_pw,
                "phone": phone,
                "role": "user"
            }
            
            self.supabase.table("user").insert(self._stringify_dates(data)).execute()
            return True, "User registered successfully"
        except Exception as e:
            return False, f"Database error: {e}"

    def verify_user(self, email, password):
        try:
            hashed_pw = self.hash_password(password)
            res = self.supabase.table("user").select("u_id, full_name, email, password, phone, role, dob, gender, age, address, city, state, aadhaar_number, pan_number, passport_number, passport_expiry, admin_delete, status, last_login, created_at").eq("email", email).eq("password", hashed_pw).execute()
            
            if res.data:
                return True, res.data[0]
            return False, "Invalid email or password"
        except Exception as e:
            return False, f"Database error: {e}"

    def get_all_users(self):
        try:
            res = self.supabase.table("user").select("u_id, full_name, email, phone, created_at, status").eq("admin_delete", False).execute()
            return res.data
        except Exception as e:
            print(f"Error fetching users: {e}")
            return []

    def get_user_by_id(self, u_id):
        try:
            query = "u_id, full_name, email, password, phone, role, dob, gender, age, address, city, state, aadhaar_number, pan_number, passport_number, passport_expiry, admin_delete, status, last_login, created_at"
            res = self.supabase.table("user").select(query).eq("u_id", u_id).execute()
            return res.data[0] if res.data else None
        except Exception as e:
            print(f"Error fetching user profile: {e}")
            return None

    def update_user_profile(self, u_id, data):
        try:
            update_data = {
                "full_name": data.get('full_name') or data.get('fullname') or data.get('fullName'),
                "phone": data.get('phone') or data.get('phoneno') or data.get('phoneNo'),
                "dob": str(data.get('dob')) if data.get('dob') else None,
                "gender": data.get('gender'),
                "address": data.get('address'),
                "city": data.get('city'),
                "state": data.get('state'),
                "aadhaar_number": data.get('aadhaar_number'),
                "pan_number": data.get('pan_number'),
                "passport_number": data.get('passport_number'),
                "passport_expiry": str(data.get('passport_expiry')) if data.get('passport_expiry') else None
            }
            self.supabase.table("user").update(self._stringify_dates(update_data)).eq("u_id", u_id).execute()
            return True, "Profile updated successfully!"
        except Exception as e:
            return False, f"Database Error: {e}"

    def delete_user_admin(self, u_id):
        try:
            self.supabase.table("user").update({"status": "Deleted", "admin_delete": True}).eq("u_id", u_id).execute()
            return True
        except Exception as e:
            print(f"Error deleting user: {e}")
            return False

    # ---------- Contact ----------

    def create_contact_message(self, u_id, full_name, email, phone, subject, msg):
        try:
            data = {
                "u_id": u_id if u_id else None,
                "full_name": full_name,
                "email": email,
                "phone": phone,
                "sub": subject,
                "msg": msg,
                "status": "Pending"
            }
            self.supabase.table("contact").insert(self._stringify_dates(data)).execute()
            return True, "Message sent successfully"
        except Exception as e:
            return False, f"Database error: {e}"

    # ---------- Package Management ----------

    @st.cache_data(ttl=600)
    def get_all_packages(_self):
        try:
            res = _self.supabase.table("package_details").select("*").eq("is_active", True).execute()
            return res.data
        except Exception as e:
            print(f"Error fetching packages: {e}")
            return []

    @st.cache_data(ttl=600)
    def get_package_details(_self, p_id):
        try:
            res = _self.supabase.table("package_details").select("*").eq("p_id", p_id).execute()
            return res.data[0] if res.data else None
        except Exception as e:
            print(f"Error fetching package details: {e}")
            return None

    @st.cache_data(ttl=600)
    def get_hotels_by_city(_self, city):
        try:
            res = _self.supabase.table("hotel").select("*").ilike("hotel_city", f"%{city}%").execute()
            return res.data
        except Exception as e:
            print(f"Error fetching hotels for city: {e}")
            return []

    def update_hotel_inventory(self, h_id, delta):
        try:
            res = self.supabase.table("hotel").select("total_room").eq("h_id", h_id).execute()
            if res.data:
                current = res.data[0]['total_room']
                new_total = current + delta
                self.supabase.table("hotel").update(self._stringify_dates({"total_room": new_total})).eq("h_id", h_id).execute()
                return True
            return False
        except Exception as e:
            print(f"Error updating hotel inventory: {e}")
            return False

    def process_expired_bookings(self):
        try:
            today = datetime.now().date().isoformat()
            res = self.supabase.table("booking").select("b_id, h_id, number_of_rooms").lt("e_date", today).eq("rooms_released", False).execute()
            
            expired_bookings = res.data
            for b in expired_bookings:
                if b.get('h_id') and b.get('number_of_rooms'):
                    self.update_hotel_inventory(b['h_id'], b['number_of_rooms'])
                    self.supabase.table("booking").update(self._stringify_dates({"rooms_released": True})).eq("b_id", b['b_id']).execute()
            return True, f"Processed {len(expired_bookings)} expired bookings."
        except Exception as e:
            print(f"Error processing expired bookings: {e}")
            return False, str(e)

    @st.cache_data(ttl=600)
    def get_hotel_by_package_id(_self, p_id):
        try:
            res = _self.supabase.table("hotel").select("*").eq("p_id", p_id).execute()
            return res.data[0] if res.data else None
        except Exception as e:
            print(f"Error fetching hotel for package: {e}")
            return None

    @st.cache_data(ttl=600)
    def get_city_activities_and_places(_self, city):
        try:
            act_res = _self.supabase.table("activity").select("*").ilike("city", f"%{city}%").execute()
            places_res = _self.supabase.table("toure_city_places").select("*").ilike("city", f"%{city}%").execute()
            return {'activities': act_res.data, 'places': places_res.data}
        except Exception as e:
            print(f"Error fetching city data: {e}")
            return {'activities': [], 'places': []}

    @st.cache_data(ttl=3600)
    def get_all_cities(_self):
        try:
            c1 = _self.supabase.table("package_details").select("p_city").execute().data
            c2 = _self.supabase.table("toure_city_places").select("city").execute().data
            c3 = _self.supabase.table("activity").select("city").execute().data
            
            cities = set()
            for r in c1: cities.add(r['p_city'])
            for r in c2: cities.add(r['city'])
            for r in c3: cities.add(r['city'])
            return sorted(list(cities))
        except Exception as e:
            print(f"Error fetching cities: {e}")
            return []

    @st.cache_data(ttl=600)
    def get_package_itinerary(_self, p_id):
        try:
            pkg_res = self.supabase.table("package_details").select("p_city, days, p_name").eq("p_id", p_id).execute()
            if not pkg_res.data: return []
            package = pkg_res.data[0]
            city = package['p_city']
            total_days = package['days']
            act_res = self.supabase.table("activity").select("activity_name, description").eq("city", city).execute()
            activities = act_res.data
            itinerary = []
            itinerary.append({
                "day_number": 1,
                "day_title": "Arrival & Leisure",
                "activity_details": f"Arrive in {city}. Transfer to hotel. Rest of the day at leisure to explore local markets."
            })
            used_activities = 0
            for day in range(2, total_days):
                if used_activities < len(activities):
                    act = activities[used_activities]
                    title = f"City Tour: {act['activity_name']}"
                    desc = f"Enjoy {act['activity_name']}. {act['description']}"
                    used_activities += 1
                else:
                    title = "Free Day"
                    desc = "Explore the city at your own pace or relax at the hotel."
                itinerary.append({"day_number": day, "day_title": title, "activity_details": desc})
            if total_days > 1:
                itinerary.append({
                    "day_number": total_days,
                    "day_title": "Departure",
                    "activity_details": "Check out from hotel and transfer to airport for onward journey."
                })
            return itinerary
        except Exception as e:
            print(f"Error fetching itinerary: {e}")
            return []

    def add_package_admin(self, name, category, p_type, city, days, nights, price, description, 
                           hotel_name, meal_plan, transport_provided, image_url, hotel_stars,
                           total_rooms, room_type, hotel_img, hotel_price, ex_req_hotel, details_for_hotel):
        try:
            # 1. Insert into package_details
            pkg_data = {
                "p_name": name,
                "category": category,
                "p_type": p_type,
                "p_city": city,
                "days": days,
                "nights": nights,
                "per_person_price": price,
                "description": description,
                "image_url": image_url,
                "hotel_stars": hotel_stars,
                "is_active": True
            }
            res_pkg = self.supabase.table("package_details").insert(self._stringify_dates(pkg_data)).execute()
            if not res_pkg.data:
                return False, "Failed to create package record"
            
            p_id = res_pkg.data[0]['p_id']
            
            # 2. Insert into hotel
            hotel_data = {
                "p_id": p_id,
                "hotel_name": hotel_name,
                "hotel_city": city,
                "hotel_stars": hotel_stars,
                "total_room": total_rooms,
                "room_type": room_type,
                "meal_plan": meal_plan,
                "ex_req_hotel": ex_req_hotel,
                "details_for_hotel": details_for_hotel,
                "hotel_img": hotel_img,
                "price": hotel_price
            }
            self.supabase.table("hotel").insert(self._stringify_dates(hotel_data)).execute()
            
            return True, "Package and Hotel created successfully!"
        except Exception as e:
            return False, f"Database error: {e}"

    def delete_package_admin(self, p_id):
        try:
            self.supabase.table("package_details").update({"is_active": False}).eq("p_id", p_id).execute()
            return True
        except Exception as e:
            print(f"Error deleting package: {e}")
            return False

    # ---------- Booking Management ----------

    def create_initial_booking(self, u_id, p_id, s_date):
        try:
            pkg_res = self.supabase.table("package_details").select("per_person_price, days").eq("p_id", p_id).execute()
            if not pkg_res.data: return False, "Package not found"
            pkg = pkg_res.data[0]
            price = pkg['per_person_price']
            from datetime import timedelta
            if hasattr(s_date, 'strftime'):
                s_str = s_date.isoformat()
                date_obj = s_date
            else:
                s_str = s_date
                date_obj = datetime.strptime(s_date, "%Y-%m-%d").date()
            days = pkg.get('days', 1)
            e_date = date_obj + timedelta(days=max(0, days - 1))
            data = {
                "p_id": p_id, "u_id": u_id, "s_date": s_str, "e_date": e_date.isoformat(),
                "amount": price, "total_amount": price, "booking_status": "Pending", "payment_status": "Pending"
            }
            res = self.supabase.table("booking").insert(self._stringify_dates(data)).execute()
            if res.data:
                return True, {"message": "Booking initiated", "b_id": res.data[0]['b_id']}
            return False, "Failed to insert booking"
        except Exception as e: return False, f"Error: {e}"

    def get_user_bookings(self, u_id):
        try:
            res = self.supabase.table("booking").select("""
                *,
                package_details (p_name, image_url, days, nights),
                custom_packages (package_name, destination_city, days, nights),
                transport (transport_name, transport_number, transport_type, departure_city, destination_city)
            """).eq("u_id", u_id).neq("booking_status", "Deleted").order("created_at", desc=True).execute()
            bookings = []
            for b in res.data:
                display_name = "Custom Trip"
                img = ""
                days = (b.get('package_details') or {}).get('days') or (b.get('custom_packages') or {}).get('days') or 0
                nights = (b.get('package_details') or {}).get('nights') or (b.get('custom_packages') or {}).get('nights') or 0
                if b.get('package_details'):
                    display_name = b['package_details'].get('p_name')
                    img = b['package_details'].get('image_url')
                elif b.get('custom_packages'):
                    display_name = b['custom_packages'].get('package_name') or b['custom_packages'].get('destination_city')
                t_name, t_num, t_type = "", "", ""
                if b.get('transport'):
                    t = b['transport'][0] if isinstance(b['transport'], list) and b['transport'] else b['transport']
                    if t:
                        t_name, t_num, t_type = t.get('transport_name'), t.get('transport_number'), t.get('transport_type')
                b.update({'display_name': display_name, 'image_url': img, 'days': days, 'nights': nights,
                          'transport_name': t_name, 'transport_number': t_num, 'assigned_t_type': t_type})
                bookings.append(b)
            return bookings
        except Exception as e: return []

    def complete_booking_transaction(self, b_id, update_data, travelers_list, payment_data, transport_data=None):
        try:
            bk_data = {
                "payment_status": payment_data.get('payment_status', 'Pending'),
                "booking_status": payment_data.get('booking_status', 'Pending'),
                "amount": payment_data['amount'], "tax": payment_data['tax'], "total_amount": payment_data['final_amount'],
                "activity_id": payment_data.get('activity_ids', ''),
                "number_of_adults": update_data.get('adults', 1), "number_of_children": update_data.get('children', 0),
                "num_of_person": int(update_data.get('adults', 1)) + int(update_data.get('children', 0)),
                "number_of_rooms": update_data.get('rooms', 1), "room_type": update_data.get('room_type', 'Standard'),
                "meal_plan": update_data.get('meal_plan', 'Breakfast Only'), "transport_type": update_data.get('transport_type', 'None'),
                "h_id": update_data.get('h_id'), "description": update_data.get('description'), "day_wise_plan": update_data.get('day_wise_plan')
            }
            self.supabase.table("booking").update(self._stringify_dates(bk_data)).eq("b_id", b_id).execute()
            pay_data = {
                "u_id": payment_data['u_id'], "b_id": b_id, "booking_type": 'package', "payment_method": payment_data['method'],
                "amount": payment_data['amount'], "tax": payment_data.get('tax', 0), "status": payment_data.get('status', 'Success'),
                "transaction_id": payment_data['transaction_id'], "payer_name": payment_data.get('payer_name'),
                "payer_email": payment_data.get('payer_email'), "gateway_name": payment_data.get('gateway_name'), "description": payment_data.get('description')
            }
            self.supabase.table("payments_transactions").insert(self._stringify_dates(pay_data)).execute()
            for t in travelers_list:
                trav_data = {
                    "b_id": b_id, "full_name": t['name'], "gender": t['gender'],
                    "dob": t['dob'].isoformat() if hasattr(t['dob'], 'isoformat') else t['dob'],
                    "age": t['age'], "id_proof_type": t['id_type'], "id_proof_num": t['id_number'],
                    "id_proof_img": t.get('id_img'), "contact_phone": t.get('phone', ''),
                    "contact_email": t.get('email', ''), "special_assistance": t.get('special', '')
                }
                self.supabase.table("travelers").insert(self._stringify_dates(trav_data)).execute()
            if update_data.get('h_id'): self.update_hotel_inventory(update_data['h_id'], -int(update_data.get('rooms', 1)))
            if transport_data:
                self.supabase.table("transport").insert(self._stringify_dates({
                    "b_id": b_id, "transport_type": transport_data['type'], "transport_name": transport_data.get('name'),
                    "travel_class": transport_data['class'], "price": transport_data['price'],
                    "departure_city": transport_data.get('departure_city'), "destination_city": transport_data.get('destination_city'),
                    "departure_date": transport_data.get('departure_date')
                })).execute()
            self.supabase.table("notifications").insert(self._stringify_dates({"u_id": payment_data['u_id'], "title": "Booking Confirmed", "msg": f"Booking #{b_id} Confirmed! Amount: {payment_data['final_amount']}"})).execute()
            return True, "Booking completed successfully!"
        except Exception as e: return False, f"Error: {e}"

    # ---------- Photo Gallery ----------

    @st.cache_data(ttl=600)
    def get_all_photos(_self):
        try:
            res = _self.supabase.table("photo_gallery").select("*, user(u_id, full_name, email, phone)").eq("is_active", True).order("created_at", desc=True).execute()
            photos = []
            for p in res.data:
                # Try to get name from user join first
                user_data = p.get('user')
                if user_data:
                    # Handle both cases (Postgres folding vs Supabase UI casing)
                    p['user_full_name'] = user_data.get('full_name')
                
                # If still no user_full_name, it's a real guest/anonymous upload
                photos.append(p)
            return photos
        except Exception as e: return []

    def add_gallery_photo(self, title, description, img_url, category, city_name, uploaded_by="Guest", u_id=None):
        try:
            self.supabase.table("photo_gallery").insert(self._stringify_dates({"title": title, "description": description, "img_url": img_url, "category": category, "city_name": city_name, "uploaded_by": uploaded_by, "u_id": u_id})).execute()
            return True, "Photo added successfully!"
        except Exception as e: return False, str(e)

    def delete_gallery_photo(self, g_id):
        try:
            self.supabase.table("photo_gallery").update({"is_active": False}).eq("g_id", g_id).execute()
            return True
        except: return False

    # ---------- Admin Management ----------

    def get_all_bookings_admin(self):
        try:
            res = self.supabase.table("booking").select("""
                *,
                package_details (*),
                custom_packages (*),
                user (u_id, full_name, email, phone),
                hotel!h_id (*),
                transport!b_id (*)
            """).neq("booking_status", "Deleted").order("created_at", desc=True).execute()

            final_res = []
            for b in res.data:
                # Name resolution (Package -> Custom -> Description -> Default)
                name = (b.get('package_details') or {}).get('p_name') or \
                       (b.get('custom_packages') or {}).get('package_name') or \
                       b.get('description') or "Custom Trip"
                
                user = (b.get('user') or {}).get('full_name') or "Unknown"
                h_stars = (b.get('hotel') or {}).get('hotel_stars') or \
                          (b.get('package_details') or {}).get('hotel_stars', 3)
                
                t_pref = b.get('transport_pref') or b.get('transport_type', 'None')
                
                # Transport Detail Resolution (from assigned logistics if available)
                t_name, t_num, t_type, t_from, t_to = "", "", "None", "", ""
                t_data = b.get('transport')
                if t_data:
                    # Handle both list and dict results from Supabase joins
                    t = t_data[0] if isinstance(t_data, list) and t_data else t_data
                    if t and isinstance(t, dict):
                        t_name = t.get('transport_name', '')
                        t_num = t.get('transport_number', '')
                        t_type = t.get('transport_type', 'None')
                        t_from = t.get('departure_city', '')
                        t_to = t.get('destination_city', '')
                
                item = {
                    "id": b['b_id'], 
                    "booking_status": b['booking_status'], 
                    "payment_status": b['payment_status'],
                    "final_amount": b.get('final_amount') or b.get('total_amount', 0), 
                    "booking_date": b['created_at'], 
                    "s_date": b['s_date'], 
                    "e_date": b['e_date'],
                    "name": name, 
                    "image_url": (b.get('package_details') or {}).get('image_url') or "",
                    "user": user, 
                    "type": "Package" if b.get('p_id') else ("Custom" if b.get('cp_id') else "Service"), 
                    "description": b.get('description'),
                    "transport": t_data[0] if isinstance(t_data, list) and t_data else t_data, # Pass whole dict
                    "transport_name": t_name, 
                    "transport_number": t_num, 
                    "assigned_t_type": t_type, 
                    "transport_pref": t_pref,
                    "departure_city": t_from, 
                    "destination_city": t_to, 
                    "destination": (b.get('custom_packages') or {}).get('destination_city') or "Trip",
                    "hotel_stars": h_stars
                }
                final_res.append(item)
            return final_res
        except Exception as e: return []

    def get_booking_full_details(self, b_id):
        try:
            res_b = self.supabase.table("booking").select("*, package_details(*), custom_packages(*), user(u_id, full_name, email, phone), hotel!h_id(*), transport!b_id(*)").eq("b_id", b_id).execute()
            if not res_b.data: return None
            b = res_b.data[0]
            # Unify fields
            b['p_name'] = (b.get('package_details') or {}).get('p_name') or (b.get('custom_packages') or {}).get('package_name') or b.get('description') or 'Trip'
            b['days'] = (b.get('package_details') or {}).get('days') or (b.get('custom_packages') or {}).get('days') or 0
            b['nights'] = (b.get('package_details') or {}).get('nights') or (b.get('custom_packages') or {}).get('nights') or 0
            b['p_type'] = (b.get('package_details') or {}).get('p_type') or (b.get('custom_packages') or {}).get('package_type') or 'Holiday'
            b['p_city'] = (b.get('package_details') or {}).get('p_city') or (b.get('custom_packages') or {}).get('destination_city')
            
            if b.get('user'):
                b.update({'full_name': b['user']['full_name'], 'user_email': b['user']['email'], 'user_phone': b['user']['phone']})
            if b.get('hotel'): b['hotel_name'] = b['hotel']['hotel_name']
            
            res_t = self.supabase.table("travelers").select("*").eq("b_id", b_id).execute()
            res_p = self.supabase.table("payments_transactions").select("*").eq("b_id", b_id).execute()
            res_trans = self.supabase.table("transport").select("*").eq("b_id", b_id).execute()

            # City Places fetch
            city_places = []
            if b.get('p_city'):
                cp_res = self.supabase.table("toure_city_places").select("*").eq("city", b['p_city']).execute()
                city_places = cp_res.data

            return {"booking": b, "travelers": res_t.data, "payment": res_p.data[0] if res_p.data else None,
                    "transport": res_trans.data[0] if res_trans.data else None, "activities": [], "city_places": city_places,
                    "itinerary": self.get_package_itinerary(b['p_id']) if b.get('p_id') else []}
        except Exception as e: return None

    def get_all_payments_admin(self):
        try:
            res = self.supabase.table("payments_transactions").select("""
                *,
                user (full_name),
                booking (
                    package_details (p_name),
                    custom_packages (package_name)
                )
            """).order("created_at", desc=True).execute()
            
            for p in res.data:
                p['user_name'] = (p.get('user') or {}).get('full_name') or "Unknown User"
                
                # Resolve Item Name
                bk = p.get('booking') or {}
                if isinstance(bk, list) and bk: bk = bk[0]
                
                p['item_name'] = (bk.get('package_details') or {}).get('p_name') or \
                                 (bk.get('custom_packages') or {}).get('package_name') or \
                                 p.get('description') or "General Payment"
                                 
            return res.data
        except Exception as e: return []

    def delete_booking_admin(self, b_id, type_):
        try:
            self.supabase.table("booking").update({"booking_status": "Deleted"}).eq("b_id", b_id).execute()
            return True
        except: return False

    def update_booking_status(self, b_id, status, type_=""):
        try:
            self.supabase.table("booking").update(self._stringify_dates({"booking_status": status})).eq("b_id", b_id).execute()
            return True
        except: return False

    # ---------- Custom Packages ----------

    def get_custom_bookings_admin(self):
        try:
            # Join with booking and then transport via booking!cp_id
            res = self.supabase.table("custom_packages").select("*, user(full_name), booking(b_id, transport!b_id(*))").order("created_at", desc=True).execute()
            final = []
            for cp in res.data:
                cp.update({'id': cp['cp_id'], 'destination': cp['destination_city'], 'username': cp['user']['full_name'] if cp.get('user') else "Unknown"})
                
                # Transport Resolution for Custom
                t_name, t_num, t_type, t_from, t_to = "", "", "None", "", ""
                if cp.get('booking'):
                    b_ref = cp['booking'][0] if isinstance(cp['booking'], list) and cp['booking'] else cp['booking']
                    cp['booking_ref_id'] = b_ref.get('b_id')
                    
                    t_data = b_ref.get('transport')
                    if t_data:
                        t = t_data[0] if isinstance(t_data, list) and t_data else t_data
                        if t and isinstance(t, dict):
                            t_name = t.get('transport_name', '')
                            t_num = t.get('transport_number', '')
                            t_type = t.get('transport_type', 'None')
                            t_from = t.get('departure_city', '')
                            t_to = t.get('destination_city', '')
                
                cp.update({
                    "transport_name": t_name,
                    "transport_number": t_num,
                    "assigned_t_type": t_type,
                    "departure_city": t_from,
                    "destination_city": t_to
                })
                final.append(cp)
            return final
        except: return []

    def get_booking_by_cp_id(self, cp_id):
        """Find associated booking b_id for a custom package quest"""
        try:
            res = self.supabase.table("booking").select("b_id").eq("cp_id", cp_id).execute()
            return res.data[0]['b_id'] if res.data else None
        except: return None

    def approve_custom_booking(self, cp_id):
        try:
            self.supabase.table("custom_packages").update(self._stringify_dates({"status": "Approved"})).eq("cp_id", cp_id).execute()
            return True, "Approved!"
        except Exception as e: return False, str(e)

    def create_custom_booking_request(self, u_id, destination, days, budget, requirements, **kwargs):
        try:
            # Ensure all dates/datetimes in cp_data are stringified for Supabase JSON serialization
            cp_data = {
                "u_id": u_id, 
                "destination_city": destination, 
                "days": days, 
                "budget": budget, 
                "requirements": requirements, 
                "status": "Pending"
            }
            
            # Unpack allowed kwargs and ensure date string conversion
            allowed_keys = ['adults', 'children', 'start_date', 'package_name', 'category', 'package_type', 'nights', 'tax', 'final_total', 'activity_ids', 'description', 'day_wise_plan']
            for k, v in kwargs.items():
                if k in allowed_keys:
                    if hasattr(v, 'isoformat'):
                        cp_data[k] = v.isoformat()
                    else:
                        cp_data[k] = v
            
            res_cp = self.supabase.table("custom_packages").insert(self._stringify_dates(cp_data)).execute()
            if not res_cp.data:
                return False, "Failed to create custom package record"
                
            cp_id = res_cp.data[0]['cp_id']
            
            s_date = kwargs.get('start_date')
            s_obj = s_date if hasattr(s_date, 'strftime') else datetime.strptime(s_date, "%Y-%m-%d").date()
            e_date = s_obj + timedelta(days=max(0, int(days) - 1))
            
            bk_data = {
                "u_id": u_id, 
                "cp_id": cp_id, 
                "s_date": str(s_date), 
                "e_date": str(e_date), 
                "amount": budget, 
                "tax": kwargs.get('tax', 0),
                "total_amount": kwargs.get('final_total', budget), 
                "booking_status": "Pending", 
                "payment_status": "Pending", 
                "description": kwargs.get('description', f"Custom Trip to {destination}"),
                "activity_id": kwargs.get('activity_ids'),
                "day_wise_plan": kwargs.get('day_wise_plan'),
                "number_of_adults": kwargs.get('adults', 1),
                "number_of_children": kwargs.get('children', 0),
                "num_of_person": int(kwargs.get('adults', 1)) + int(kwargs.get('children', 0)),
                "h_id": kwargs.get('h_id'),
                "meal_plan": kwargs.get('meal_plan'),
                "room_type": kwargs.get('room_type'),
                "transport_type": kwargs.get('transport_data', {}).get('type', 'None')
            }
            res_bk = self.supabase.table("booking").insert(self._stringify_dates(bk_data)).execute()
            if not res_bk.data:
                # Rollback idea: could delete res_cp but Supabase doesn't have transactions in the same way
                return False, "Failed to create booking record"
                
            b_id = res_bk.data[0]['b_id']
            
            # --- Store Travelers ---
            travelers = kwargs.get('travelers_list', [])
            for t in travelers:
                trav_data = {
                    "b_id": b_id, 
                    "full_name": t['name'], 
                    "gender": t['gender'],
                    "dob": t.get('dob'), 
                    "age": t['age'], 
                    "id_proof_type": t['id_type'], 
                    "id_proof_num": t['id_num'], 
                    "id_proof_img": t.get('doc_path'),
                    "contact_phone": t.get('phone', ''), 
                    "contact_email": t.get('email', ''), 
                    "special_assistance": t.get('special', '')
                }
                self.supabase.table("travelers").insert(self._stringify_dates(trav_data)).execute()
            
            # --- Store Transport Data if provided ---
            t_data = kwargs.get('transport_data')
            if t_data and t_data.get('type') != "None":
                transport_payload = {
                    "b_id": b_id,
                    "transport_type": t_data.get('type'),
                    "transport_name": t_data.get('name'),
                    "departure_city": t_data.get('departure_city'),
                    "destination_city": t_data.get('destination_city'),
                    "departure_date": str(s_date), 
                    "travel_class": t_data.get('class'),
                    "price": 0,
                    "transport_description": f"Custom transport request from {t_data.get('departure_city')}"
                }
                self.supabase.table("transport").insert(self._stringify_dates(transport_payload)).execute()

            # Create Notification
            self.supabase.table("notifications").insert(self._stringify_dates({
                "u_id": u_id, 
                "title": "Inquiry Received", 
                "msg": f"We've received your inquiry for '{kwargs.get('package_name', destination)}'. Our team will contact you soon!"
            })).execute()

            return True, "Your custom journey request has been submitted successfully!"
        except Exception as e:
            print(f"Error in create_custom_booking_request: {e}")
            return False, f"Submission Error: {str(e)}"

    def add_custom_booking_logistics(self, cp_id, data):
        """Handle assignments for Custom Requests"""
        try:
            # 1. Approve CP
            self.approve_custom_booking(cp_id)
            
            # 2. Find Booking 
            res = self.supabase.table("booking").select("b_id, u_id").eq("cp_id", cp_id).execute()
            if not res.data:
                return False, "Link Error: No associated booking found for this request."
                
            b_id = res.data[0]['b_id']
            u_id = res.data[0]['u_id']
            
            # Consolidate logistics into description
            logistics_info = f"\n\n--- Assigned Logistics ---\n"
            if data.get('pickup_address'):
                logistics_info += f"🚗 Pickup: {data['pickup_address']} | Captain: {data.get('pickup_captain')} ({data.get('pickup_model')}) | Ph: {data.get('pickup_contact')} | Plate: {data.get('pickup_plate')}\n"
            if data.get('drop_address'):
                logistics_info += f"🏨 Drop-off: {data['drop_address']} | Local Driver: {data.get('drop_captain')} ({data.get('drop_model')}) | Ph: {data.get('drop_contact')} | Plate: {data.get('drop_plate')}\n"
            
            # 3. Upsert Transport
            # NOTE: Logistics details are merged into transport_description to support legacy schemas
            self.supabase.table("transport").upsert(self._stringify_dates({
                "b_id": b_id, 
                "transport_type": data['type'], 
                "transport_name": data.get('name'),
                "transport_number": data.get('number'),
                "travel_class": data['class'], 
                "price": data.get('fare', 0),
                "departure_city": data.get('from_city'), 
                "destination_city": data.get('to_city'),
                "departure_date": data.get('date'),
                "departure_time": data.get('dep_time'),
                "arrival_time": data.get('arr_time'),
                "seat_numbers": data.get('seats'),
                "transport_description": (data.get('desc') or "") + logistics_info
            }), on_conflict='b_id').execute()
            
            # 4. Update Final Price & Status
            res_b = self.supabase.table("booking").select("total_amount").eq("b_id", b_id).execute()
            if res_b.data:
                # Check for existing transport price (idempotency)
                old_trans = self.supabase.table("transport").select("price").eq("b_id", b_id).execute()
                old_price = float(old_trans.data[0]['price'] or 0) if old_trans.data else 0
                
                curr_tot = float(res_b.data[0]['total_amount'] or 0)
                new_fare = float(data.get('fare', 0))
                
                new_tot = curr_tot - old_price + new_fare
                self.supabase.table("booking").update(self._stringify_dates({
                    "total_amount": new_tot,
                    "final_amount": new_tot,
                    "booking_status": "Approved"
                })).eq("b_id", b_id).execute()
            
            # 5. Notify
            self.create_notification(u_id, f"Journey Authorized! Your custom itinerary to {data.get('to_city')} has been authorized. Transport assigned.")
            return True, "Logistics Assigned & Package Approved!"
        except Exception as e:
            print(f"Error in add_custom_booking_logistics: {e}")
            return False, f"Assignment Error: {str(e)}"

    def add_transport_details(self, b_id, data):
        """Standard Package Transport Assignment"""
        try:
            # Consolidate logistics into description
            logistics_info = f"\n\n--- Assigned Logistics ---\n"
            if data.get('pickup_address'):
                logistics_info += f"🚗 Pickup: {data['pickup_address']} | Captain: {data.get('pickup_captain')} ({data.get('pickup_model')}) | Ph: {data.get('pickup_contact')} | Plate: {data.get('pickup_plate')}\n"
            if data.get('drop_address'):
                logistics_info += f"🏨 Drop-off: {data['drop_address']} | Local Driver: {data.get('drop_captain')} ({data.get('drop_model')}) | Ph: {data.get('drop_contact')} | Plate: {data.get('drop_plate')}\n"

            # 2. Add/Update Transport Record
            # NOTE: Logistics details are merged into transport_description to support legacy schemas
            self.supabase.table("transport").upsert(self._stringify_dates({
                "b_id": b_id,
                "transport_type": data['type'],
                "transport_name": data.get('name'),
                "transport_number": data.get('number'),
                "travel_class": data['class'],
                "price": data.get('fare', 0),
                "departure_city": data.get('from_city'),
                "destination_city": data.get('to_city'),
                "departure_date": data.get('date'),
                "departure_time": data.get('dep_time'),
                "arrival_time": data.get('arr_time'),
                "seat_numbers": data.get('seats'),
                "transport_description": (data.get('desc') or "") + logistics_info
            }), on_conflict='b_id').execute()

            # 3. Update Total Amount & Status
            res = self.supabase.table("booking").select("u_id, total_amount").eq("b_id", b_id).execute()
            if res.data:
                u_id = res.data[0]['u_id']
                # Check for existing transport price (idempotency)
                old_trans = self.supabase.table("transport").select("price").eq("b_id", b_id).execute()
                old_price = float(old_trans.data[0]['price'] or 0) if old_trans.data else 0
                
                curr_tot = float(res.data[0]['total_amount'] or 0)
                new_fare = float(data.get('fare', 0))
                
                new_tot = curr_tot - old_price + new_fare
                self.supabase.table("booking").update(self._stringify_dates({
                    "total_amount": new_tot,
                    "final_amount": new_tot,
                    "booking_status": "Approved"
                })).eq("b_id", b_id).execute()

                # 4. Notify User
                self.create_notification(u_id, f"Logistics assigned for your booking #{b_id}. Please proceed to final payment.")

            return True, "Transport details assigned and booking authorized!"
        except Exception as e:
            return False, f"Error assigning transport: {e}"

    # ---------- Others ----------

    def get_contact_messages_admin(self):
        try:
            res = self.supabase.table("contact").select("*").order("created_at", desc=True).execute()
            return [{**c, 'contact_id': c['c_id'], 'subject': c['sub'], 'message': c['msg']} for c in res.data]
        except: return []

    def update_request_status(self, req_id, status, type_):
        try:
            table, id_col = ("custom_packages", "cp_id") if type_ == "Custom" else ("contact", "c_id")
            self.supabase.table(table).update(self._stringify_dates({"status": status})).eq(id_col, req_id).execute()
            return True
        except: return False

    def get_user_stats(self, u_id):
        try:
            res = self.supabase.table("booking").select("*", count="exact").eq("u_id", u_id).execute()
            return {"total_trips": res.count or 0}
        except: return {"total_trips": 0}

    def submit_feedback(self, u_id, title, msg):
        try:
            # Since no feedback table exists, we'll store it in notifications as an Inquiry/Review
            data = {
                "u_id": u_id,
                "title": title,
                "msg": msg,
                "notification_type": "Inquiry",
                "is_read": False
            }
            self.supabase.table("notifications").insert(self._stringify_dates(data)).execute()
            return True, "Feedback submitted successfully!"
        except Exception as e:
            return False, str(e)

    def get_user_notifications(self, u_id):
        try: return self.supabase.table("notifications").select("*").eq("u_id", u_id).order("created_at", desc=True).execute().data
        except: return []

    def mark_notification_read(self, nt_id):
        try:
            self.supabase.table("notifications").update(self._stringify_dates({"is_read": True})).eq("nt_id", nt_id).execute()
        except: pass

    def create_notification(self, u_id, message):
        try:
            self.supabase.table("notifications").insert(self._stringify_dates({"u_id": u_id, "msg": message})).execute()
            return True
        except: return False
