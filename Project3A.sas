/*--------------------------------------------------------------
Name: Johnny Sewell
Assignment: M03ProjectA - Visualization of Time Series Data (SAS for Finance)*/

FILENAME REFFILE '/home/u64366633/stock.csv';
PROC IMPORT DATAFILE=REFFILE 
    DBMS=CSV 
    OUT=WORK.RAW 
    REPLACE; 
    GETNAMES=YES; 
RUN; 

/*--------------------------------------------------------------
STEP 1: Data quality check using PROC UNIVARIATE (book code)
--------------------------------------------------------------*/
title "PROC UNIVARIATE - Data Quality Check (RAW)";
proc univariate data=raw;
  id date;
  var stock;
run;

/*--------------------------------------------------------------
STEP 2: Normal distribution plot
--------------------------------------------------------------*/
title "RAW: Histogram with Normal Curve (Check for Outliers)";
proc univariate data=raw;
  histogram stock / normal(percents=20 40 60 80 midpercents)
                   name='MyPlot';
  inset n normal(ksdpval) / pos=ne format=6.3;
run;

/*--------------------------------------------------------------
STEP 3:create MODEL dataset
--------------------------------------------------------------*/
data model;
  set raw;
  if date = '13JUL2016'd then stock = 4.37;
run;

/*--------------------------------------------------------------
STEP 4: Normal distribution plot (after data cleansing)
--------------------------------------------------------------*/
title "Normal Distribution Plot After Data Cleansing";
PROC UNIVARIATE DATA=model; 
  HISTOGRAM Stock / normal(percents=20 40 60 80 midpercents) 
                       name='MyPlot'; 
  INSET n normal(ksdpval) / pos = ne format = 6.3; 
RUN;

/*--------------------------------------------------------------
STEP 5: Re-run PROC UNIVARIATE after cleansing 
--------------------------------------------------------------*/
title "PROC UNIVARIATE - After Data Cleansing (MODEL)";
proc univariate data=model;
  id date;
  var stock;
run;

title "MODEL: Histogram with Normal Curve (After Fix)";
proc univariate data=model;
  histogram stock / normal(percents=20 40 60 80 midpercents)
                   name='MyPlot';
  inset n normal(ksdpval) / pos=ne format=6.3;
run;

