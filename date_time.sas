/*Create Data*/
data irregular_time_data;
    format Time datetime20.;
    retain BaseTime '01JAN2024:00:00:00'dt;
    do ID = 1 to 15;
        RandomMinutes = int(ranuni(0) * 120); /* Random interval up to 120 minutes */
        Time = intnx('minute', BaseTime, sum(RandomMinutes, (ID - 1) * 60));
        BaseTime = Time; /* Update the base time */
        Value = round(ranuni(0) * 100, 0.01); /* Random value for cleaning */
        output;
    end;
run;

proc print data=irregular_time_data noobs;
run;

/*Split datetime*/
data outfile;
	set irregular_time_data;
    format Date date9. Time_1 time8.;
    /* Example datetime value */
    
    Date = datepart(Time); /* Extract the date part */
    Time_1 = timepart(Time); /* Extract the time part */
run;

/*Join datetime*/
proc print data=outfile; run;

data combine_datetime;
	set outfile;
    format Date date9. Time time8. combined_datetime datetime20.;

    /* Combine date and time into a datetime value */
    combined_datetime = dhms(Date,Time);
run;
proc print data=combine_datetime; run;


data original_dates;
    input original_date $11.;
    datalines;
	13-02-2024
	01-01-2025
	15-07-2024
	30-06-2023e
;
run;

/* Display the table */
proc print data=original_dates; 
run;



