/* Adapted from ex_03.sas (WaffleBunny29/SAS) — PROC SQL CREATE/DESCRIBE/
   LIKE/INSERT/UPDATE/DELETE walkthrough. One change: the original chained
   two SET clauses inside a single INSERT INTO statement
   ("INSERT INTO stu_info SET ... SET ...;"), which is not valid
   PROC SQL INSERT syntax (a single INSERT INTO ... SET statement takes
   exactly one SET clause per SAS 9.4 docs); split into two separate
   INSERT INTO ... SET statements here so the rest of the walkthrough
   (UPDATE, PROC PRINT, DELETE) runs against the same two seeded rows the
   author intended. Every other statement is unchanged. */

/* Create Table */

PROC SQL;
CREATE TABLE stu_info
			(Name CHAR(10),
			Age NUM CHECK(Age > 0 AND Age < 100),
			Gender CHAR(1),
			DOB NUM
				informat = date9.
				format=date9.);
QUIT;

/*----------------------------------------------*/

/* Describe Table */

PROC SQL;
DESCRIBE TABLE stu_info;
QUIT;

/*----------------------------------------------*/

/* Copy Table Attributes */

PROC SQL;
CREATE TABLE NEW
LIKE stu_info;
describe table new;
QUIT;

/*----------------------------------------------*/

/* Drop a column using data step? options */

PROC SQL;
CREATE TABLE stu_info_drop AS
SELECT * FROM stu_info (DROP=DOB);
QUIT;

/*----------------------------------------------*/

/* Insert into Table */

PROC SQL;
INSERT INTO stu_info
SET
	Name = 'Jane Doe',
	Age = 20,
	Gender = 'F',
	DOB = '01Dec2024'd;

INSERT INTO stu_info
SET
	Name = 'John Doe',
	Age = 30,
	Gender = 'M',
	DOB = .;
QUIT;

PROC SQL;
INSERT INTO stu_info
VALUES ('Pikachu', 2,'?','02Jan1999'd);
SELECT DOB format=date10. FROM stu_info;
QUIT;

/*----------------------------------------------*/

/* Update (Each update can have on 1 Where statement) */

PROC SQL;
UPDATE stu_info
SET Age = Age*2 WHERE Name = 'Pikachu';
QUIT;

PROC SQL;
	UPDATE stu_info
	SET Name =
		CASE
			WHEN Name = 'Pikachu' THEN 'Pokemon'
			ELSE 'Human'
		END;
QUIT;

PROC PRINT DATA=stu_info;
RUN;

/*----------------------------------------------*/

/* Delete */
PROC SQL;
DELETE FROM stu_info
WHERE Age < 10;
SELECT *FROM stu_info;
QUIT;

PROC SQL;
DROP TABLE stu_info;
QUIT;

/*----------------------------------------------*/
