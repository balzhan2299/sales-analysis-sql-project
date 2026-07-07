WITH warehouse_revenue AS (
	SELECT 
        pw.warehouse_name,
        pw.location_city,
        SUM(ps.sale_amount) AS revenue
   FROM public_stocks pbs
   JOIN public_sales ps
   ON pbs.item_id = ps.item_id
   JOIN public_wb pw 
	ON pw.warehouse_id = pbs.warehouse_id
   GROUP BY
        pw.warehouse_name,
        pw.location_city
)

SELECT
    warehouse_name,
    location_city,
    revenue,

    RANK() OVER(
        ORDER BY revenue DESC
    ) AS rank_position

FROM warehouse_revenue;
    
/* долю каждого склада от общей выручки */
    
WITH warehouse_revenue AS (

    SELECT 
        pw.warehouse_name,
        pw.location_city,
        SUM(ps.sale_amount) AS revenue

    FROM public_stocks pbs

    JOIN public_sales ps
        ON pbs.item_id = ps.item_id

    JOIN public_wb pw 
        ON pw.warehouse_id = pbs.warehouse_id

    GROUP BY 
        pw.warehouse_name,
        pw.location_city
)

SELECT
    warehouse_name,
    location_city,
    revenue,

    RANK() OVER(
        ORDER BY revenue DESC
    ) AS rank_position,

    ROUND(
        revenue / SUM(revenue) OVER() * 100,
        2
    ) AS '%'

FROM warehouse_revenue;