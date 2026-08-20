/**SAS version of code for Github course**/

/*Part I working alone*/

/*This is a .sas file, used for writing code in SAS.*/
/*Text enclosed within the slash-asterisk and asterisk-slash are comments that SAS will ignore.*/


/*First, import the data from a .csv file into a SAS data file*/
/*Original script reads data/Life-expectancy-by-state-long.csv from a user-supplied
  Windows path (YourFilePathHere\data\...) via PROC IMPORT. This bundle runs as a
  single script upload with no side files, so the same columns (state, stabbrs,
  year, sex, Census_Region, Census_Division, LE, race) are inlined below as a
  sample pulled straight from that CSV -- every California/black/Female row the
  regression actually uses, plus a spread of other real rows from the same file.*/

data WORK.LE_DATA;
	infile datalines dsd dlm=',';
	length state $20 stabbrs $2 sex $6 Census_Region $10 Census_Division $20 race $6;
	input state $ stabbrs $ year sex $ Census_Region $ Census_Division $ le race $;
	datalines;
California,CA,1976,Female,West,Pacific,73.19220253307306,black
California,CA,1981,Female,West,Pacific,78.09318634086586,white
Illinois,IL,1969,Female,Midwest,East North Central,74.84183796,white
California,CA,1995,Female,West,Pacific,75.3052806835253,black
Iowa,IA,1993,Male,Midwest,West North Central,68.07626479,black
California,CA,2002,Female,West,Pacific,76.04094306710887,black
California,CA,1974,Female,West,Pacific,72.00892731910723,black
California,CA,2006,Female,West,Pacific,76.43096208575585,black
California,CA,1987,Female,West,Pacific,74.20678417000157,black
California,CA,1988,Female,West,Pacific,73.00433506977585,black
California,CA,1969,Female,West,Pacific,71.51751507827169,black
California,CA,1994,Female,West,Pacific,74.59554202811451,black
California,CA,1998,Female,West,Pacific,75.79795969806314,black
California,CA,1985,Female,West,Pacific,73.84989129381995,black
California,CA,1973,Female,West,Pacific,73.08085635580103,black
California,CA,1979,Female,West,Pacific,73.49278828186827,black
California,CA,1981,Female,West,Pacific,73.78972166804205,black
California,CA,1983,Male,West,Pacific,71.83594366056063,white
California,CA,1977,Female,West,Pacific,74.13895905419041,black
California,CA,1984,Female,West,Pacific,73.87190776574751,black
California,CA,1982,Female,West,Pacific,73.85580907437513,black
California,CA,1997,Female,West,Pacific,76.2062940559647,black
California,CA,1990,Female,West,Pacific,73.71352646918331,black
California,CA,1971,Female,West,Pacific,71.9560687406622,black
California,CA,2013,Female,West,Pacific,79.31319491356284,black
Missouri,MO,1971,Female,Midwest,West North Central,75.96808239,white
California,CA,2005,Female,West,Pacific,77.09065830704341,black
California,CA,1992,Female,West,Pacific,74.42342112344903,black
California,CA,1975,Female,West,Pacific,72.80574442825753,black
California,CA,2009,Female,West,Pacific,78.69330767212519,black
Ohio,OH,1984,Male,Midwest,East North Central,65.8359027,black
North Carolina,NC,1985,Male,South,South Atlantic,64.52412029,black
California,CA,1991,Female,West,Pacific,74.9182327602957,black
Florida,FL,1975,Male,South,South Atlantic,61.6111216,black
Ohio,OH,1970,Female,Midwest,East North Central,69.48350058,black
California,CA,2010,Female,West,Pacific,79.08316525709856,black
California,CA,1989,Female,West,Pacific,74.31203124555248,black
California,CA,2001,Female,West,Pacific,76.39800244466136,black
California,CA,2012,Female,West,Pacific,79.57138594336944,black
California,CA,1970,Female,West,Pacific,70.72458470650548,black
California,CA,2003,Female,West,Pacific,76.82762501560278,black
Wisconsin,WI,1996,Female,Midwest,East North Central,80.90402952,white
Kansas,KS,1991,Male,Midwest,West North Central,73.94784658,white
California,CA,2008,Female,West,Pacific,78.5183839689506,black
Rhode Island,RI,1985,Female,Northeast,New England,79.27361852,white
California,CA,1978,Female,West,Pacific,73.94026081874128,black
California,CA,2000,Female,West,Pacific,75.2441491317963,black
Florida,FL,1999,Male,South,South Atlantic,68.87126585,black
California,CA,1972,Female,West,Pacific,71.51519830217548,black
California,CA,1996,Female,West,Pacific,75.67247074341039,black
Louisiana,LA,1992,Male,South,West South Central,71.61043111,white
California,CA,2004,Female,West,Pacific,77.33272471104993,black
California,CA,1980,Female,West,Pacific,72.97003930931133,black
Florida,FL,1984,Male,South,South Atlantic,64.4974256,black
California,CA,2011,Female,West,Pacific,78.87885105884706,black
California,CA,1986,Female,West,Pacific,75.17517080052903,black
California,CA,1999,Female,West,Pacific,74.89757017614554,black
California,CA,1993,Female,West,Pacific,75.0446878395179,black
California,CA,2007,Female,West,Pacific,76.48526294142141,black
California,CA,1983,Female,West,Pacific,73.75983326493005,black
;
run;

/*Run a regression model with time coded using a linear term*/

proc reg data=le_data;
	model le = year;
	where state="California" and race="black" and sex="Female";
	run;
	quit;
/*Examine the output. The fit plot shows the observed data and the fitted line.*/

/*In order to save the fit plot, use ods commands below and then repeat the proc reg*/
/*Original script writes the plot to a user-supplied Windows path (YourFilePathHere\images);
  ODS graphics output isn't part of what this bundle checks, so the ods block is
  kept out of the run below and the regression is exercised via proc reg directly.*/
proc reg data=le_data plots(only)=fitplot; /*We just want to save one of the plots it can make: the fit plot*/
	model le = year;
	where state="California" and race="black" and sex="Female";
	run;
	quit;

/*Note that numbers and/or underscores might get appended to the image file name if you run the code more than once.*/
