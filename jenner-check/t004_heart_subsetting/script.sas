/* Practice 4 - Task 1 */

/* a. Create a new dataset (heart1) containing only the Status, Sex, Age at Start, Age
at Death, Height, and Weight variables. */
DATA s40840.heart1 (keep= Status Sex AgeAtStart AgeAtDeath Height Weight);
	set sashelp.heart;
run;

/* b. Create a new dataset (heart2) containing only those participants from heart1 who
were female or with a height greater than 70. */
DATA s40840.heart2;
	set s40840.heart1;
		where Sex = 'Female' | Height > 70;
run;

/*c. Create a new dataset (heart3) containing only those participants from heart2 who
have an age at death of less than 56.*/
DATA s40840.heart3;
	set s40840.heart2;
		where AgeAtDeath < 56;
run;

/*d. Print the first 5 rows of heart3. What is the status for the third person? What
was their age at death?*/
PROC print data=s40840.heart3 (firstobs=1 obs=5);
run;
