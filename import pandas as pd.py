import pandas as pd
import streamlit as st

st.set_page_config(page_title="Zippto Night Owl - Draft Metrics", layout="wide")
st.title("Zippto Night Owl — Draft Validation Dashboard")
st.caption("Placeholder validation figures matching analysis_notebook.ipynb; replace with live data before final review.")

data = [
    {"month": "2026-07", "orders": 1240, "buyers": 980, "net_rev": 1840000, "discount_pct": 6.2},
    {"month": "2026-08", "orders": 1310, "buyers": 1025, "net_rev": 1965000, "discount_pct": 7.1},
    {"month": "2026-09", "orders": 1190, "buyers": 910, "net_rev": 1720000, "discount_pct": 9.4},
    {"month": "2026-10", "orders": 1520, "buyers": 1180, "net_rev": 2390000, "discount_pct": 8.0},
    {"month": "2026-11", "orders": 1640, "buyers": 1260, "net_rev": 2580000, "discount_pct": 7.5},
]

df = pd.DataFrame(data)
df["aov"] = (df["net_rev"] / df["orders"]).round(2)
df["mom_rev_pct"] = (df["net_rev"].pct_change() * 100).round(2)

c1, c2, c3, c4 = st.columns(4)
c1.metric("Latest Net Revenue (INR)", f"{df.iloc[-1]['net_rev']:,}")
c2.metric("Latest Orders", f"{df.iloc[-1]['orders']:,}")
c3.metric("Latest AOV (INR)", f"{df.iloc[-1]['aov']:,}")
c4.metric("Latest Discount %", f"{df.iloc[-1]['discount_pct']}%")

st.subheader("Monthly Net Revenue")
st.line_chart(df.set_index("month")["net_rev"])

st.subheader("Discount Rate by Month (%)")
st.bar_chart(df.set_index("month")["discount_pct"])

st.dataframe(df, use_container_width=True)