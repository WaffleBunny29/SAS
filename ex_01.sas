PROC IMPORT DATAFILE='/home/u64083310/Data/sale_by_state_miss.xlsx'
DBMS=xlsx OUT=state_sale_miss;
RUN;

PROC PRINT DATA =state_sale_miss (OBS=18);
RUN;

/*SELECT DISTINCT(year) FROM state_sale_miss;*/

/*PROC SQL;
SELECT 	year, state, 
		ROUND(AVG(sale1),0.1) AS Average_1, 
		ROUND(AVG(sale2),0.1) AS Average_2, 
		ROUND(AVG(sale3),0.1) AS Average_3
		FROM(SELECT year, state,
	   	COALESCE(sale1,0) AS Sale1, 
	   	COALESCE(sale2,0) AS Sale2, 
	   	COALESCE(sale3,0) AS Sale3
	   	FROM state_sale_miss)
GROUP BY state;
QUIT;*/


PROC SQL;
SELECT year,state, ROUND(MEAN(sale1, sale2, sale3)) AS Yearly_mean,
	MAX(CALCULATED Yearly_mean) AS Max_mean,
	MIN(CALCULATED Yearly_mean) AS Min_mean,
	CASE
		WHEN CALCULATED Yearly_mean >= 900 THEN 'Top'
		WHEN 600 <= CALCULATED Yearly_mean < 900 THEN 'Met'
		ELSE 'Improve'
	END AS KPI
	FROM(SELECT year, state,
				 COALESCE(sale1,0) AS sale1,
				 COALESCE(sale2,0) AS sale2,
				 COALESCE(sale3,0) AS sale3
	FROM state_sale_miss) 
WHERE CALCULATED Yearly_mean <> 0
GROUP BY state
ORDER BY KPI DESC;
QUIT;

PROC SQL;
SELECT 'This is text', year LABEL = 'YEAR' 
FROM state_sale_miss;
QUIT();