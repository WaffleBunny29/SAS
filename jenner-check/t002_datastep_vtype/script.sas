/* From data_step.sas (WaffleBunny29/SAS) — byte-identical, no substitution
   needed. Demonstrates VTYPE() distinguishing a numeric var from a
   character var inside a DATA step. */

data example;
    x = 42;      /* Numeric variable */
    y = 'Hello'; /* Character variable */

	num_type  = vtype(y);
	put num_type;
run;
