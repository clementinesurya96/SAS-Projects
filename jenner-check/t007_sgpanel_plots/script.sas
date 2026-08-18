/* Practice 5 - Task 2: Plotting */

/* a. Create a plot showing two histograms: the first is the Height of the Female partic-
ipants in dataset; the second is the Height of the Male participants in the dataset.*/
PROC sgpanel data=SASHELP.HEART;
	panelby Sex / columns=2;
	histogram height;
	title "Height Distribution by Sex";
run;

/* b. Create a plot showing two barcharts: the first is the blood pressure status of
the Female participants in the dataset; the second is the blood pressure status of
the Male participants in the dataset. */
PROC sgpanel data=SASHELP.HEART;
	panelby Sex / columns=2;
	vbar  BP_Status;
	title "Blood Pressure Status by Sex";
run;
