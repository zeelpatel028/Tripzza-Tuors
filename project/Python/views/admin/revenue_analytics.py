import streamlit as st
import pandas as pd
import plotly.express as px
from collections import defaultdict
from datetime import datetime, timedelta
from views.utils import format_datetime, ensure_date, ensure_datetime

def render_revenue_analytics(db):
    st.title("Financial Analytics 📈")
    st.write("Track your platform's growth and revenue streams.")
    st.divider()

    c1, c2 = st.columns([5, 1])
    with c2:
        if st.button("📄 Print Report", use_container_width=True):
            st.info("Please use Ctrl+P to print the report.")

    if st.button("🔄 Refresh Real-time Data", type="primary"):
        st.rerun()

    # Data Fetching from Payment Table
    payments = db.get_all_payments_admin()
    
    if not payments:
        st.info("No successful transaction history found in the database.")
        return

    # Advanced Data Processing
    total_rev = 0
    total_pkg = 0
    total_count = 0
    
    daily_data = defaultdict(lambda: {"revenue": 0, "count": 0, "packageRev": 0})
    weekly_data = defaultdict(lambda: {"revenue": 0, "count": 0, "packageRev": 0})
    monthly_data = defaultdict(lambda: {"revenue": 0, "count": 0, "packageRev": 0})
    yearly_data = defaultdict(lambda: {"revenue": 0, "count": 0, "packageRev": 0})

    processed_dates = []
    for p in payments:
        amt = float(p.get('amount') or 0)
        dt = p.get('created_at')
        is_pkg = p.get('booking_type') == 'package'
        
        if dt and amt > 0:
            total_rev += amt
            total_count += 1
            if is_pkg: total_pkg += amt
            processed_dates.append(ensure_date(dt))
            
            # 1. Daily
            d_key = format_datetime(dt, '%Y-%m-%d')
            daily_data[d_key]["revenue"] += amt
            daily_data[d_key]["count"] += 1
            if is_pkg: daily_data[d_key]["packageRev"] += amt
            
            # 2. Weekly
            dt_obj = ensure_datetime(dt)
            if dt_obj:
                year, week, _ = dt_obj.isocalendar()
                w_key = f"{year}-W{week:02d}"
                weekly_data[w_key]["revenue"] += amt
                weekly_data[w_key]["count"] += 1
                weekly_data[w_key]["packageRev"] += amt if is_pkg else 0
            
            # 3. Monthly
            m_key = format_datetime(dt, '%Y-%m')
            monthly_data[m_key]["revenue"] += amt
            monthly_data[m_key]["count"] += 1
            monthly_data[m_key]["packageRev"] += amt if is_pkg else 0
            
            # 4. Yearly
            y_key = format_datetime(dt, '%Y')
            yearly_data[y_key]["revenue"] += amt
            yearly_data[y_key]["count"] += 1
            yearly_data[y_key]["packageRev"] += amt if is_pkg else 0

    # Zero Filling Logic for Daily Data
    if processed_dates:
        start_date = min(processed_dates)
        end_date = datetime.now().date()
        delta = end_date - start_date
        
        for i in range(delta.days + 1):
            day = start_date + timedelta(days=i)
            d_key = format_datetime(day, '%Y-%m-%d')
            if d_key not in daily_data:
                daily_data[d_key] = {"revenue": 0, "count": 0, "packageRev": 0}

    avg_val = total_rev / total_count if total_count > 0 else 0

    # KPI Matrix (Simplified)
    k1, k2 = st.columns(2)
    k1.metric("Total Overall Revenue", f"₹{total_rev:,.0f}")
    k2.metric("Avg Trans. Value", f"₹{avg_val:,.0f}")

    st.divider()

    # Dynamic Control Center
    st.subheader("📈 Performance Trajectory")
    granularity = st.radio("View Granularity", ["Daily", "Weekly", "Monthly", "Yearly"], horizontal=True, key="analytics_gran")

    # Chart Data Preparation
    if granularity == "Daily":
        chart_dict = daily_data
        x_label = "Date"
    elif granularity == "Weekly":
        chart_dict = weekly_data
        x_label = "Week"
    elif granularity == "Monthly":
        chart_dict = monthly_data
        x_label = "Month"
    else:
        chart_dict = yearly_data
        x_label = "Year"

    chart_rows = []
    for k in sorted(chart_dict.keys()):
        d = chart_dict[k]
        chart_rows.append({
            x_label: k, 
            "Revenue": d["revenue"],
            "Bookings": d["count"]
        })
    df_chart = pd.DataFrame(chart_rows)

    if not df_chart.empty:
        v_col1, v_col2 = st.columns(2)
        
        with v_col1:
            # Graph 1: Revenue Flow
            fig_rev = px.area(df_chart, x=x_label, y="Revenue", 
                             title=f"Overall Revenue Flow ({granularity})",
                             color_discrete_sequence=['#FF6700'])
            fig_rev.update_layout(height=400, margin=dict(l=20, r=20, t=40, b=20),
                                 xaxis_title=granularity, yaxis_title="Income (₹)")
            st.plotly_chart(fig_rev, use_container_width=True)

        with v_col2:
            # Graph 2: Booking Velocity
            fig_count = px.bar(df_chart, x=x_label, y="Bookings", 
                              title=f"Booking Volume ({granularity})",
                              color_discrete_sequence=['#1d4ed8'])
            fig_count.update_layout(height=400, margin=dict(l=20, r=20, t=40, b=20),
                                  xaxis_title=granularity, yaxis_title="Transactions")
            st.plotly_chart(fig_count, use_container_width=True)
    else:
        st.warning("Insufficient data to generate trends for the selected period.")

    st.divider()
    # Optional Data Table Summary
    with st.expander("📝 View Raw Ledger Data"):
        st.dataframe(df_chart.sort_values(by=x_label, ascending=False), 
                    use_container_width=True, hide_index=True)
