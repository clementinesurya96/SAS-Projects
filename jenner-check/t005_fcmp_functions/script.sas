/* Practice 4 - Task 2: Create Function in SAS */

/*a. Create a function 'firstletter' which takes a character variable called 'Division'
and returns the first letter of that variable in a new character variable.*/
PROC fcmp outlib=s40840.functions.myfunctions;
	function firstletter(Division $) $;
		length division_name $ 1;
			division_name = substr(Division, 1, 1);
		return(division_name);
	endsub;
quit;

options CMPLIB=s40840.functions;
/* Testing the function using CARS Dataset */
DATA s40840.cars;
	set sashelp.cars;
	Origin_Division = firstletter(Origin);
run;

/*b. Create a function called 'namelength' which takes a character variable called
'Name' and finds the length of the string in each entry, after removing all spaces
and commas. Store this length in a new numeric variable.*/
PROC FCMP outlib=s40840.functions.myfunctions;
	function namelength(Name $) $;
	length length_name $ 20;
		length_name = compress(tranwrd(Name, ',', ''), ' ');
		length_count = length(length_name);
		return(length_count);
	endsub;
QUIT;

options CMPLIB=s40840.functions;
/* Testing the function using CARS Dataset */
DATA s40840.cars;
	set sashelp.cars;
	Model_Count = namelength(Model);
run;

/* c. Create a function called 'nbrmisses', which finds the number of misses by taking
the difference between two numeric variables nAtBat and nHits, and finds and
stores the difference of these two in a new variable. */
PROC FCMP outlib=s40840.functions.myfunctions;
	function nbrmisses(a, b);
		diff = a - b;
		return(diff);
	endsub;
QUIT;

options CMPLIB=s40840.functions;
/* Testing the function using BASEBALL Dataset */
DATA s40840.baseball;
	set sashelp.baseball;
	diff_nAtBat_nHits = nbrmisses(nAtBat, nHits);
run;
