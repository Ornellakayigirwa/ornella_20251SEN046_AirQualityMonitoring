
import streamlit as st
import oracledb
import pandas as pd

st.set_page_config(
    page_title="Air Quality Monitoring",
    page_icon="🌍",
    layout="wide"
)

st.title("🌍Air Quality Monitoring System")
st.caption("PM2.5 monitoring dashboard | Oracle Database")

st.sidebar.header("Oracle Database Connection")

host = st.sidebar.text_input("Host", "localhost")
port = st.sidebar.text_input("Port", "1521")
service = st.sidebar.text_input(
    "Service Name",
    "mon_20251sen046_ornella_aqm_db"
)
username = st.sidebar.text_input("Username", "ORNELLA_ADMIN")
password = st.sidebar.text_input("Password", type="password")

if st.sidebar.button("Connect to Oracle"):

    try:
        dsn = f"{host}:{port}/{service}"

        connection = oracledb.connect(
            user=username,
            password=password,
            dsn=dsn
        )

        cursor = connection.cursor()

        cursor.execute("""
            SELECT
                MEASUREMENT_ID,
                MEASUREMENT_DATETIME,
                NOWCAST_CONC,
                AQI,
                AQI_CATEGORY_ID,
                QC_STATUS_ID
            FROM AIR_QUALITY_MEASUREMENT
            ORDER BY MEASUREMENT_DATETIME
        """)

        records = cursor.fetchall()

        columns = [
            description[0]
            for description in cursor.description
        ]

        cursor.close()
        connection.close()

        df = pd.DataFrame(records, columns=columns)

        df["MEASUREMENT_DATETIME"] = pd.to_datetime(
            df["MEASUREMENT_DATETIME"]
        )

        st.session_state["measurements"] = df

        st.success("Connected to Oracle successfully!")

    except Exception as error:
        st.error(f"Database error: {error}")


if "measurements" in st.session_state:

    df = st.session_state["measurements"].copy()

    st.subheader("Air Quality Overview")

    col1, col2, col3, col4 = st.columns(4)

    col1.metric("Total Measurements", f"{len(df):,}")

    average_pm25 = df["NOWCAST_CONC"].mean()
    col2.metric(
        "Average PM2.5",
        f"{average_pm25:.2f}" if pd.notna(average_pm25) else "N/A"
    )

    maximum_pm25 = df["NOWCAST_CONC"].max()
    col3.metric(
        "Maximum PM2.5",
        f"{maximum_pm25:.2f}" if pd.notna(maximum_pm25) else "N/A"
    )

    average_aqi = df["AQI"].mean()
    col4.metric(
        "Average AQI",
        f"{average_aqi:.2f}" if pd.notna(average_aqi) else "N/A"
    )

    st.divider()

    st.subheader("Measurement Filters")

    min_date = df["MEASUREMENT_DATETIME"].min().date()
    max_date = df["MEASUREMENT_DATETIME"].max().date()

    selected_dates = st.date_input(
        "Select measurement date range",
        value=(min_date, max_date),
        min_value=min_date,
        max_value=max_date
    )

    if isinstance(selected_dates, tuple) and len(selected_dates) == 2:

        start_date, end_date = selected_dates

        filtered_df = df[
            (df["MEASUREMENT_DATETIME"].dt.date >= start_date)
            & (df["MEASUREMENT_DATETIME"].dt.date <= end_date)
        ]

    else:
        filtered_df = df.copy()

    st.write(f"Showing {len(filtered_df):,} measurements.")

    st.subheader("PM2.5 Concentration Trend")

    trend_data = filtered_df[
        ["MEASUREMENT_DATETIME", "NOWCAST_CONC"]
    ].dropna()

    if not trend_data.empty:
        trend_data = trend_data.set_index("MEASUREMENT_DATETIME")
        st.line_chart(trend_data)
    else:
        st.info("No PM2.5 concentration data for this date range.")

    st.subheader("AQI Category Distribution")

    category_data = (
        filtered_df["AQI_CATEGORY_ID"]
        .value_counts(dropna=False)
        .sort_index()
    )

    if not category_data.empty:
        st.bar_chart(category_data)

    st.caption(
        "The chart currently groups AQI categories by their database IDs."
    )

    st.subheader("Measurement Records")

    st.dataframe(
        filtered_df,
        use_container_width=True,
        hide_index=True
    )

else:
    st.info("Enter your Oracle credentials and connect to load the dashboard.")
