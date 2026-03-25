import streamlit as st
from views.utils import format_datetime

def render_notifications(db, user):
    st.title("Alert Center 🔔")
    st.write("Real-time trajectory updates and synchronization alerts.")
    st.divider()
    
    if st.button("🔄 Sync Feed"):
        st.rerun()
    
    notifs = db.get_user_notifications(user['u_id'])
    
    if notifs:
        for n in notifs:
            with st.container(border=True):
                icon = "🆕" if not n['is_read'] else "📌"
                col1, col2 = st.columns([0.1, 0.9])
                with col1:
                    st.write(icon)
                with col2:
                    st.write(f"**{n['msg']}**")
                    st.caption(f"Received: {format_datetime(n['created_at'], '%d %b %H:%M')}")
            
            if not n['is_read']:
                db.mark_notification_read(n['nt_id'])
    else:
        st.info("Your alert feed is currently synchronized and clear.")
