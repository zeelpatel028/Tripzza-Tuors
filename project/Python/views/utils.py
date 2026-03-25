import streamlit as st
import os
import random
import re

def validate_email(email):
    """Simple regex for email validation."""
    if not email: return False
    pattern = r'^[a-zA-Z0-9.+_-]+@[a-zA-Z0-9._-]+\.[a-zA-Z]+$'
    return re.match(pattern, email) is not None

def validate_phone(phone):
    """Check if phone number is 10 digits."""
    if not phone: return False
    return phone.isdigit() and len(phone) == 10

def validate_password(password):
    """
    Strong password requirement:
    - At least 8 characters
    - At least one uppercase letter
    - At least one lowercase letter
    - At least one digit
    - At least one special character
    """
    if not password: return False, "Password is required."
    if len(password) < 8:
        return False, "Password must be at least 8 characters long."
    if not re.search(r'[A-Z]', password):
        return False, "Password must contain at least one uppercase letter."
    if not re.search(r'[a-z]', password):
        return False, "Password must contain at least one lowercase letter."
    if not re.search(r'\d', password):
        return False, "Password must contain at least one digit."
    if not re.search(r'[!@#$%^&*(),.?":{}|<>]', password):
        return False, "Password must contain at least one special character (!@#$%^&*)."
    return True, ""

def validate_name(name):
    """Check if name is at least 3 characters."""
    return name and len(name.strip()) >= 3

# Curated array of 15 high-quality travel-related fallback images
TRAVEL_FALLBACK_IMAGES = [
    "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=800", # Mountains
    "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=800", # Beach
    "https://images.unsplash.com/photo-1441974231531-c6227db76b6e?q=80&w=800", # Forest
    "https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?q=80&w=800", # City Night
    "https://images.unsplash.com/photo-1473580044384-7ba9967e16a0?q=80&w=800", # Desert
    "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?q=80&w=800", # Paris
    "https://images.unsplash.com/photo-1514890547357-a9ee288728e0?q=80&w=800", # Venice
    "https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?q=80&w=800", # New York
    "https://images.unsplash.com/photo-1516426122078-c23e76319801?q=80&w=800", # Safari
    "https://images.unsplash.com/photo-1531366936337-7c912a4589a7?q=80&w=800", # Northern Lights
    "https://images.unsplash.com/photo-1559128010-7c1ad6e1b6a5?q=80&w=800", # Tropical Island
    "https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=800", # Mountain Lake
    "https://images.unsplash.com/photo-1528127269322-539801943592?q=80&w=800", # Ancient Temple
    "https://images.unsplash.com/photo-1467269204594-9661b134dd2b?q=80&w=800", # European Village
    "https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?q=80&w=800"  # Road Trip
]

def render_safe_image(img_path, fallback_url=None, caption=None, use_container_width=True):
    # 1. Try to show the primary image if it's valid
    if img_path and isinstance(img_path, str):
        if img_path.startswith('http') or os.path.exists(img_path):
            try:
                st.image(img_path, caption=caption, use_container_width=use_container_width)
                return # Successfully shown
            except:
                pass # Streamlit failed to render (e.g. broken URL)

    # 2. If primary failed or is missing, use fallback
    # If no specific fallback provided, pick from the 15 travel images array
    if not fallback_url:
        fallback_url = random.choice(TRAVEL_FALLBACK_IMAGES)
    
    st.image(fallback_url, caption=f"{caption} (Preview)" if caption else "Image Preview", use_container_width=use_container_width)

from datetime import datetime, date
import json

def json_serial(obj):
    """JSON serializer for objects not serializable by default json code"""
    if isinstance(obj, (datetime, date)):
        return obj.isoformat()
    raise TypeError ("Type %s not serializable" % type(obj))

def ensure_datetime(dt_obj):
    if not dt_obj:
        return None
    if isinstance(dt_obj, datetime):
        return dt_obj
    if isinstance(dt_obj, date):
        return datetime.combine(dt_obj, datetime.min.time())
    if isinstance(dt_obj, str):
        try:
            # Supabase strings: "2024-05-24T12:34:56.789+00:00" or just "2024-05-24"
            clean_str = dt_obj.replace('Z', '+00:00')
            return datetime.fromisoformat(clean_str)
        except:
            # Fallback for other common formats if needed
            for fmt in ("%Y-%m-%d %H:%M:%S", "%Y-%m-%d", "%d/%m/%Y", "%Y/%m/%d"):
                try:
                    return datetime.strptime(dt_obj, fmt)
                except:
                    continue
            return None
    return None

def ensure_date(dt_obj):
    if isinstance(dt_obj, date) and not isinstance(dt_obj, datetime):
        return dt_obj
    dt = ensure_datetime(dt_obj)
    if dt:
        return dt.date()
    return None

def format_datetime(dt_obj, format_str="%d %b %Y"):
    dt = ensure_datetime(dt_obj)
    if dt and hasattr(dt, 'strftime'):
        return dt.strftime(format_str)
    return str(dt_obj) if dt_obj else ""
