/* From ex_00.sas (WaffleBunny29/SAS), "Weighted Average" section —
   byte-identical, no substitution needed. Builds a small seeded sample
   with RANUNI/RANNOR, then computes a per-gender weighted average with
   a subquery + CASE in PROC SQL. */

 /* Weighted Average */

data Sample;
   do i=1 to 10;
      Value=2983*ranuni(135);
      Weight=120 + 33*rannor(135);
      if mod(i,2)=0 then Gender='M';
         else Gender='F';
      output;
   end;
   drop i;

PROC PRINT DATA= Sample;
RUN;

PROC SQL;
TITLE 'Weighted Average of Genders';
SELECT Gender, SUM(Value*Weight)/SUM(Weight) AS WeightedAverage
FROM(SELECT Value, Gender,
	CASE
		WHEN Weight > 0 THEN Weight ELSE 0
	END AS Weight
	FROM Sample)
GROUP BY Gender;
QUIT;
