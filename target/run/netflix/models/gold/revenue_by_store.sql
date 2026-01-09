
  
    

        create or replace transient table RETAIL_DB.public_retail_gold.revenue_by_store
         as
        (

SELECT
    st.Store_ID,
    st.Store_Name,
    SUM(s.Quantity) AS Total_Quantity,
    SUM(s.Total_Amount) AS Total_Revenue
FROM RETAIL_DB.public_retail_silver.silver_sales s
JOIN RETAIL_DB.public_retail_silver.silver_stores st
  ON s.Store_ID = st.Store_ID
GROUP BY 1,2
        );
      
  