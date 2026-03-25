import streamlit as st
import plotly.express as px
from collections import defaultdict
from views.utils import format_datetime, ensure_date

def render_customers(db):
    st.title("Customer Management 👥")
    st.write("Manage your traveling community and monitor growth.")
    st.divider()
    
    users = db.get_all_users()
    
    # KPIs for Customers
    k1, k2, k3 = st.columns(3)
    k1.metric("Total Customers", len(users))
    
    # ------------------ User Growth Analytics ------------------
    with st.expander("📊 User Growth Intelligence"):
        if users:
            daily_counts = defaultdict(int)
            for u in users:
                dt = u.get('created_at')
                if dt:
                    try:
                        d_key = ensure_date(dt)
                        if d_key:
                            daily_counts[d_key] += 1
                    except: pass

            if daily_counts:
                sorted_dates = sorted(daily_counts.keys())
                counts = [daily_counts[d] for d in sorted_dates]
                
                fig = px.area(x=sorted_dates, y=counts, markers=True, 
                             title="New User Onboarding Trend", 
                             color_discrete_sequence=['#FF6700'])
                fig.update_layout(plot_bgcolor='rgba(0,0,0,0)', paper_bgcolor='rgba(0,0,0,0)', 
                                 xaxis=dict(showgrid=False, title="Date"), 
                                 yaxis=dict(showgrid=True, gridcolor='#f1f5f9', title="New Signups"))
                st.plotly_chart(fig, use_container_width=True)
        else:
            st.info("No data available for growth insights.")
            
    st.write("")
    
    # ------------------ Search & List ------------------
    search_query = st.text_input("🔍 Search Customers by name or email", placeholder="Type here to filter list...")
    
    filtered_users = [u for u in users if search_query.lower() in u.get('full_name', '').lower() or search_query.lower() in u.get('email', '').lower()] if search_query else users

    if filtered_users:
        for u in filtered_users:
            fullname = u.get('full_name', 'Unknown')
            email = u['email']
            u_id = u['u_id']
            phone = u.get('phone') or 'N/A'
            joined = format_datetime(u.get('created_at'), '%d %b %Y') or 'Recent'
            
            with st.container(border=True):
                # Premium User Item
                col_img, col_info, col_msg, col_del = st.columns([1, 4, 1, 1])
                
                with col_img:
                    st.image(f"https://ui-avatars.com/api/?name={fullname}&background=random", use_container_width=True)
                
                with col_info:
                    st.subheader(fullname)
                    st.write(f"**{u.get('status', 'Active')}**")
                    st.write(f"📧 {email}  |  📞 {phone}")
                    st.caption(f"📅 Customer since {joined}")
                
                with col_msg:
                    with st.popover("📩 Msg", use_container_width=True):
                        st.write(f"Send alert to {fullname}")
                        msg_text = st.text_area("Message Content", key=f"notif_{u_id}")
                        if st.button("🚀 Push", key=f"btn_{u_id}", type="primary", use_container_width=True):
                            if msg_text.strip():
                                if db.create_notification(u_id, msg_text):
                                    st.success("Delivered!")
                                else:
                                    st.error("Failed.")
                            else:
                                st.warning("Empty.")

                with col_del:
                    if st.button("🗑️", key=f"del_{u_id}", help=f"Delete {fullname}", use_container_width=True):
                        if db.delete_user_admin(u_id):
                            st.success(f"Removed {fullname}")
                            st.rerun()
                        else:
                            st.error("Failed.")
    else:
        st.info("No customers matching your search criteria.")
