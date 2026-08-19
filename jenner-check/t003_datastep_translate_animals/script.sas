/* From data_step.sas (WaffleBunny29/SAS) — byte-identical, no substitution
   needed. Inline DATALINES + a conditional TRANSLATE() call that
   capitalizes the leading letter of every "cat" row. */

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
