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

/*----------------------------------------------*/

/* Coalesce Leagues */

/*data league1;
input @1 Fullname $20. @21 Bowler $4. @29 AvgScore 3.;
cards;
Alexander Delarge   4224    164
John T Chance       4425
Jack T Colton       4264
                    1412    141
Andrew Shepherd     4189    185
;
data league2;
input @1 FirstName $10. @12 LastName $15. @28 AMFNo $4. @38 AvgScore 3.;
cards;
Alex       Delarge         4224      156
Mickey     Raymond         1412
                           4264      174
Jack       Chance          4425
Patrick    O'Malley        4118      164
; */

PROC SQL;
title 'Bowling Averages from League1';
select * from league1;
title 'Bowling Averages from League2';
select * from league2;
QUIT;

PROC SQL;
SELECT COALESCE(League1.Fullname,CAT(League2.FirstName, League2.Lastname)) AS Name,
COALESCE(League1.Bowler, League2.AMFNo) AS ID,
COALESCE(League1.AvgScore, League2.AvgScore, 0) AS Average
FROM League1 FULL JOIN League2 ON League1.Bowler=League2.AMFNo
ORDER BY ID;
QUIT;

/*----------------------------------------------*/

/* Case */

PROC SQL;
SELECT Value, Weight,
	CASE 
	WHEN Gender = 'F' THEN 'Female'
	WHEN Gender = 'M' THEN 'Male' 
	END AS Gender
FROM Sample
ORDER BY Gender;
QUIT;

/*----------------------------------------------*/

PROC IMPORT DATAFILE= "/home/u64083310/Data/score_data_id_no_gender_1l.xlsx"
DBMS=xlsx OUT=ng;
RUN;

PROC IMPORT DATAFILE='/home/u64083310/Data/score_data_id_gender_only_1l.xlsx'
DBMS=xlsx OUT=g;
RUN;

/* Inner joins */

PROC SQL;
SELECT 
	g.name, 
	gender,
	g.stu_id,
	score1,
	score2,
	score3
FROM ng, g
WHERE ng.stu_id = g.stu_id;
QUIT;

PROC SQL;
SELECT 
	g.name, 
	gender, 
	g.stu_id, 
	score1, 
	score2, 
	score3
	FROM ng INNER JOIN g ON ng.stu_id = g.stu_id;
QUIT;

/* Comparison Operators */

PROC SQL;
SELECT 
	g.name,
	g.stu_id,
	gender,
	score1, 
	score2, 
	score3
FROM g, ng 
WHERE ng.stu_id = g.stu_id = 7;
QUIT;

/* OUTER JOIN = LEFT, RIGHT, FULL */ 

PROC PRINT DATA=ng NOOBS;
RUN;
PROC PRINT DATA=g NOOBS;
RUN;

PROC SQL;
SELECT 
	COALESCE(ng.stu_id, g.stu_id) AS ID,
	COALESCE(ng.name, g.name) AS Name,
	gender,
	score1,
	score2,
	score3
	FROM ng FULL JOIN g ON ng.stu_id = g.stu_id;
QUIT;

/*----------------------------------------------*/

/* Duplicates */

PROC IMPORT DATAFILE= '/home/u64083310/Data/score_data_id_dups.xlsx'
DBMS=xlsx OUT=dupli;
RUN;

PROC SQL;
CREATE TABLE no_dup AS
SELECT DISTINCT *
FROM dupli;
QUIT;

PROC PRINT DATA= no_dup NOOBS;
RUN;



























