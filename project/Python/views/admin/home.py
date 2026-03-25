import streamlit as st
import pandas as pd
import plotly.express as px
from views.utils import format_datetime, ensure_date

def render_admin_home(db):
    # --- Custom CSS for Premium Admin Dashboard ---
    # UI Header
    st.title("Admin Dashboard 📊")
    st.write("Welcome back. Here's your platform overview.")
    st.divider()
    
    # KPIs Data
    users = db.get_all_users()
    bookings = db.get_all_bookings_admin()
    payments = db.get_all_payments_admin()
    
    total_users = len(users)
    total_bookings = len(bookings)
    
    # Financials from Payments Table (Accurate)
    total_revenue = sum([float(p['amount'] or 0) for p in payments])
    total_package_rev = sum([float(p['amount'] or 0) for p in payments if p['booking_type'] == 'package'])
    
    # KPI Matrix
    k1, k2, k3, k4 = st.columns(4)
    k1.metric("Total Users", total_users)
    k2.metric("Total Bookings", total_bookings)
    k3.metric("Package Revenue", f"₹{total_package_rev:,.0f}")
    k4.metric("Total Overall", f"₹{total_revenue:,.0f}")

    st.write("")
    
    col_left, col_right = st.columns([2, 1])
    
    with col_left:
        st.subheader("🚀 Recent Activity")
        if bookings:
            recent = bookings[:8]
            display_data = []
            for b in recent:
                display_data.append({
                    "Date": format_datetime(b['booking_date'], '%d %b, %H:%M'),
                    "User": b['user'],
                    "Package": b['name'],
                    "Status": b['booking_status'],
                    "Amount": f"₹{float(b['final_amount'] or 0):,.0f}"
                })
            
            # Using st.dataframe for robustness but wrapping in a card-like divider
            with st.container(border=True):
                st.dataframe(pd.DataFrame(display_data), use_container_width=True, hide_index=True)
        else:
            st.info("No bookings recorded yet.")
            
    with col_right:
        st.subheader("⚡ Quick Control")
        with st.container(border=True):
            if st.button("➕ Add New Adventure", use_container_width=True, type="primary"):
                st.session_state['admin_menu'] = "Add/View Package"
                st.rerun()
            
            st.markdown("<div style='margin-bottom:10px'></div>", unsafe_allow_html=True)
            
            if st.button("📋 Process Requests", use_container_width=True):
                st.session_state['admin_menu'] = "Approve Requests"
                st.rerun()
            
            if st.button("👥 Customer Directory", use_container_width=True):
                 st.session_state['admin_menu'] = "Customer Management"
                 st.rerun()
            
            if st.button("📸 Manage Gallery", use_container_width=True):
                 st.session_state['admin_menu'] = "Gallery Management"
                 st.rerun()

    # Mini Chart for Bookings Trend
    st.markdown("---")
    st.subheader("📈 Booking Trajectory")
    if bookings:
        df_trend = pd.DataFrame([{"Date": ensure_date(b['booking_date']), "Count": 1} for b in bookings if b['booking_date']])
        if not df_trend.empty:
            df_trend = df_trend.groupby("Date").count().reset_index()
            fig = px.line(df_trend, x="Date", y="Count", title="Daily Bookings (Current Data)", color_discrete_sequence=['#1d4ed8'])
            fig.update_layout(plot_bgcolor='rgba(0,0,0,0)', paper_bgcolor='rgba(0,0,0,0)', xaxis=dict(showgrid=False), yaxis=dict(showgrid=True, gridcolor='#f1f5f9'))
            st.plotly_chart(fig, use_container_width=True)

