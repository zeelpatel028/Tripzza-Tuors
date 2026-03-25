import streamlit as st
import pandas as pd
from views.utils import format_datetime

def render_transactions(db):
    st.title("Transaction Ledger 💳")
    st.write("Complete history of financial exchanges and settlements.")
    st.divider()
    
    payments = db.get_all_payments_admin()
    
    if payments:
        # Metrics
        success_payments = [p for p in payments if p['status'] == 'Success']
        total_success = sum([float(p['amount'] or 0) for p in success_payments])
        total_volume = sum([float(p['amount'] or 0) for p in payments])
        
        col1, col2, col3 = st.columns(3)
        col1.metric("Successful Settlements", f"₹{total_success:,.2f}")
        col2.metric("Total Volume", f"₹{total_volume:,.2f}")
        col3.metric("Transaction Count", len(payments))
        
        st.divider()

        df_data = []
        for p in payments:
            df_data.append({
                "Date": format_datetime(p['created_at'], '%d %b, %Y %H:%M'),
                "Transaction ID": p['transaction_id'],
                "Customer": p['user_name'] or "Unknown",
                "Item": p['item_name'],
                "Method": p['payment_method'],
                "Amount": f"₹{float(p['amount'] or 0):,.2f}",
                "Status": p['status']
            })
        
        st.dataframe(
            pd.DataFrame(df_data), 
            use_container_width=True, 
            hide_index=True,
            column_config={
                "Status": st.column_config.TextColumn("Status", help="Payment Status", width="small")
            }
        )
    else:
        st.info("No transaction history recorded in the ledger.")
