/* Adapted from ex_00.sas (WaffleBunny29/SAS), "Duplicates" section.
   Original read /home/u64083310/Data/score_data_id_dups.xlsx via PROC
   IMPORT. Substituted with a small inline DATALINES block carrying
   duplicate rows (mirroring the "dupli" table's evident shape: an id
   column plus repeated rows) so PROC SQL SELECT DISTINCT below runs
   against real duplicate data. */

data dupli;
    input stu_id name $ score1;
    datalines;
1 Alice 88
2 Ben 75
3 Carla 92
1 Alice 88
2 Ben 75
4 Dev 60
;
run;

/* Duplicates */

PROC SQL;
CREATE TABLE no_dup AS
SELECT DISTINCT *
FROM dupli;
QUIT;

PROC PRINT DATA= no_dup NOOBS;
RUN;
