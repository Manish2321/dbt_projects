{{ config(materialized='table') }}

SELECT
    st.Store_ID,
    st.Store_Name,
    SUM(s.Quantity) AS Total_Quantity,
    SUM(s.Total_Amount) AS Total_Revenue
FROM {{ ref('silver_sales') }} s
JOIN {{ ref('silver_stores') }} st
  ON s.Store_ID = st.Store_ID
GROUP BY 1,2
