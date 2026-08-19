/* Adapted from data_step.sas (WaffleBunny29/SAS).
   Original read two datasets via PROC IMPORT DATAFILE=<hardcoded local .xlsx path>.
   Substituted here with small inline DATA steps carrying the same column
   names the author uses for these two tables elsewhere in the repo
   (ex_00.sas joins "ng" and "g" on stu_id/name/gender/score1-3), so the
   PROC CONTENTS / PROC SORT / MERGE logic below is exercised unchanged. */

data ng;
   input stu_id name $ score1 score2 score3;
   datalines;
1 Alice 88 91 79
2 Ben 75 80 82
3 Carla 92 89 95
4 Dev 60 65 70
5 Elin 100 98 97
;
run;

data g;
   input stu_id name $ gender $ score1 score2 score3;
   datalines;
1 Alice F 88 91 79
2 Ben M 75 80 82
3 Carla F 92 89 95
4 Dev M 60 65 70
5 Elin F 100 98 97
;
run;

/* Step 1: Extract metadata for both datasets */
PROC CONTENTS DATA=ng OUT=contents1(KEEP=NAME) NOPRINT; RUN;
PROC CONTENTS DATA=g OUT=contents2(KEEP=NAME) NOPRINT; RUN;

/* Step 2: Sort metadata tables by column name */
PROC SORT DATA=contents1; BY NAME; RUN;
PROC SORT DATA=contents2; BY NAME; RUN;

/* Step 3: Merge metadata tables to find common column names */
DATA common_columns;
    MERGE contents1(IN=in1) contents2(IN=in2);
    BY NAME;
    IF in1 AND in2; /* Keep only names that exist in both datasets */
RUN;

/* Step 4: Print the common column names */
PROC PRINT DATA=common_columns; RUN;
