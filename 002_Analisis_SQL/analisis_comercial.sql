SELECT country, ROUND(SUM(profit),2) AS total_profit FROM financials
GROUP BY country;


SELECT product, ROUND(SUM(profit),2) AS total_profit FROM financials
GROUP BY product;


SELECT segment, ROUND(SUM(profit),2) AS total_profit FROM financials
GROUP BY segment;


SELECT
    product,
    ROUND(SUM(sales), 2) AS ingresos,
    ROUND(SUM(cogs), 2) AS costos,
    ROUND(SUM(profit), 2) AS beneficio,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0),
        2
    ) AS margen_pct
FROM financials
GROUP BY product
ORDER BY beneficio DESC;


SELECT
    country,
    ROUND(SUM(sales), 2) AS ingresos,
    ROUND(SUM(cogs), 2) AS costos,
    ROUND(SUM(profit), 2) AS beneficio,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0),
        2
    ) AS margen_pct
FROM financials
GROUP BY country
ORDER BY beneficio DESC;


SELECT
    segment,
    ROUND(SUM(sales), 2) AS ingresos,
    ROUND(SUM(cogs), 2) AS costos,
    ROUND(SUM(profit), 2) AS beneficio,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0),
        2
    ) AS margen_pct
FROM financials
GROUP BY segment
ORDER BY beneficio DESC;


SELECT
    segment,
    ROUND(SUM(sales), 2) AS ingresos,
	ROUND(SUM(cogs), 2) AS costos,
    ROUND(SUM(profit), 2) AS beneficio
FROM financials
GROUP BY segment
ORDER BY beneficio ASC LIMIT 3;


SELECT
    country,
    ROUND(SUM(sales), 2) AS ingresos,
	ROUND(SUM(cogs), 2) AS costos,
    ROUND(SUM(profit), 2) AS beneficio
FROM financials
GROUP BY country
ORDER BY beneficio ASC LIMIT 3;


SELECT
    product,
    ROUND(SUM(sales), 2) AS ingresos,
	ROUND(SUM(cogs), 2) AS costos,
    ROUND(SUM(profit), 2) AS beneficio
FROM financials
GROUP BY product
ORDER BY beneficio ASC LIMIT 3;


SELECT
	month_number,
    month_name,
    ROUND(SUM(sales), 2) AS ingresos,
	ROUND(SUM(cogs), 2) AS costos,
    ROUND(SUM(profit), 2) AS beneficio
FROM financials
GROUP BY month_number, month_name
ORDER BY month_number ASC;


SELECT 
	month_number,
	month_name,
	ROUND(SUM(profit) FILTER (WHERE country = 'France'), 2) AS France,
	ROUND(SUM(profit) FILTER (WHERE country = 'Germany'), 2) AS Germany,
	ROUND(SUM(profit) FILTER (WHERE country = 'United States of America'), 2) AS USA,
	ROUND(SUM(profit) FILTER (WHERE country = 'Mexico'), 2) AS Mexico,
	ROUND(SUM(profit) FILTER (WHERE country = 'Canada'), 2) AS Canada
FROM financials
GROUP BY month_number, month_name
ORDER BY month_number;


SELECT 
	month_number,
	month_name,
	ROUND(SUM(profit) FILTER (WHERE product = 'Amarilla'), 2) AS Amarilla,
	ROUND(SUM(profit) FILTER (WHERE product = 'Carretera'), 2) AS Carretera,
	ROUND(SUM(profit) FILTER (WHERE product = 'Montana'), 2) AS Montana,
	ROUND(SUM(profit) FILTER (WHERE product = 'Velo'), 2) AS Velo,
	ROUND(SUM(profit) FILTER (WHERE product = 'Paseo'), 2) AS Paseo,
	ROUND(SUM(profit) FILTER (WHERE product = 'VTT'), 2) AS VTT
FROM financials
GROUP BY month_number, month_name
ORDER BY month_number;


SELECT 
	month_number,
	month_name,
	ROUND(SUM(profit) FILTER (WHERE segment = 'Enterprise'), 2) AS Enterprise,
	ROUND(SUM(profit) FILTER (WHERE segment = 'Small Business'), 2) AS Small_Business,
	ROUND(SUM(profit) FILTER (WHERE segment = 'Channel Partners'), 2) AS Ch_Partners,
	ROUND(SUM(profit) FILTER (WHERE segment = 'Midmarket'), 2) AS Midmarket,
	ROUND(SUM(profit) FILTER (WHERE segment = 'Government'), 2) AS Government
FROM financials
GROUP BY month_number, month_name
ORDER BY month_number;


SELECT 
	country,
	ROUND(SUM(discounts),2) AS descuentos
FROM financials
GROUP BY country
ORDER BY descuentos DESC LIMIT 3;


SELECT 
	product,
	ROUND(SUM(discounts),2) AS descuentos
FROM financials
GROUP BY product
ORDER BY descuentos DESC LIMIT 3;


SELECT 
	segment,
	ROUND(SUM(discounts),2) AS descuentos
FROM financials
GROUP BY segment
ORDER BY descuentos DESC LIMIT 3;


SELECT 
	country,
	ROUND(
        SUM(gross_sales) / NULLIF(SUM(discounts), 0),
        2
    ) AS porcentaje_descuento
FROM financials
GROUP BY country
ORDER BY porcentaje_descuento DESC LIMIT 3;


SELECT 
	product,
	ROUND(
        SUM(gross_sales) / NULLIF(SUM(discounts), 0),
        2
    ) AS porcentaje_descuento
FROM financials
GROUP BY product
ORDER BY porcentaje_descuento DESC LIMIT 3;


SELECT 
	segment,
	ROUND(
        SUM(gross_sales) / NULLIF(SUM(discounts), 0),
        2
    ) AS porcentaje_descuento
FROM financials
GROUP BY segment
ORDER BY porcentaje_descuento DESC LIMIT 3;


SELECT 
	sale_year AS year_number,
	month_number AS N,
	month_name AS month_report,
	ROUND(SUM(profit),2) AS actual_month_profit,
	LAG(ROUND(SUM(profit), 2)) OVER (
        ORDER BY sale_year, month_number
    ) AS last_month_profit,
	ROUND(ROUND(SUM(profit),2) / LAG(ROUND(SUM(profit), 2)) OVER (
        ORDER BY sale_year, month_number
    ),2) AS month_variation
FROM financials
GROUP BY N, month_report, year_number
ORDER BY year_number, N;
