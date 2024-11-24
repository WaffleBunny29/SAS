
PROC IMPORT DATAFILE= "/home/u64083310/Data/score_data_id_no_gender_1l.xlsx"
DBMS=xlsx OUT=ng;
RUN;

PROC IMPORT DATAFILE='/home/u64083310/Data/score_data_id_gender_only_1l.xlsx'
DBMS=xlsx OUT=g;
RUN;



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

/*----------------------------------------*/
/* Create the random_data table */
DATA random_data;
    INPUT ID Column_A $20.;
    DATALINES;
1 cd3-bro
2 2.akjdfh_32
3 xyz_cd2-foo_99
4 cd3
5 abc_cd1_bar
;
RUN;

/*----------------------------------------*/
data example;
    x = 42;      /* Numeric variable */
    y = 'Hello'; /* Character variable */
    
	num_type  = vtype(y);
	put num_type;
run;

/*----------------------------------------*/
data animals;
    input animal $10.;
    datalines;
cat
dog
potato
cat
;

data animals_capitalized;
    set animals;
    /* Capitalize the letter 'a' in 'cat' */
    if animal = 'cat' then 
        animal = translate(animal, 'A', 'a'); /* Replace 'a' with 'A' */
run;

proc print data=animals_capitalized;
run;
