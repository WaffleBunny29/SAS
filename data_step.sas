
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
/* Step 1: Create the random_data table */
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

/* Step 2: Apply multiple regex patterns */
DATA multiple_regex;
    SET random_data;

    /* Compile multiple regex patterns */
    RETAIN regex_id1 regex_id2 regex_id3;
    IF _N_ = 1 THEN DO;
        regex_id1 = PRXPARSE("/cd\d+/");   /* Matches 'cd' followed by digits */
        regex_id2 = PRXPARSE("/ak\d+/");   /* Matches 'ak' followed by digits */
        regex_id3 = PRXPARSE("/xyz/");     /* Matches 'xyz' */
    END;

    /* Apply regex patterns and extract matches */
    LENGTH Extracted_Group $10;
    IF PRXMATCH(regex_id1, Column_A) THEN DO;
        CALL PRXPOSN(regex_id1, 0, start, length);
        Extracted_Group = SUBSTR(Column_A, start, length);
    END;
    ELSE IF PRXMATCH(regex_id2, Column_A) THEN DO;
        CALL PRXPOSN(regex_id2, 0, start, length);
        Extracted_Group = SUBSTR(Column_A, start, length);
    END;
    ELSE IF PRXMATCH(regex_id3, Column_A) THEN DO;
        CALL PRXPOSN(regex_id3, 0, start, length);
        Extracted_Group = SUBSTR(Column_A, start, length);
    END;
    ELSE Extracted_Group = "No Match"; /* Default if no regex matches */
RUN;

/* Step 3: View the updated dataset */
PROC PRINT DATA=multiple_regex; RUN;
