****************************************************************;
*Author: POONAM KUNWAR                                          ;
*Collaborators: None                                            ;
*Program Purpose: (ST 13 Project 1: Student Dataset Analysis)   ;
*Date: February 10, 2026                                        ;
****************************************************************;


*Creating a permanent library;
LIBNAME RLib '/home/u64430269/MyLib';

proc import datafile="/home/u64430269/635USrollercoasters.csv"
    dbms=csv
    out=rcoaster_raw
    replace;
    guessingrows=max;
    getnames=yes;
run;

*Convert length (character) to numlength (numeric);
data rcoaster;
    set rcoaster_raw;
    numlength = input(length, comma9.);
run;

/* TopSpeed distribution */
proc sgplot data=rcoaster;
    histogram TopSpeed;
    density TopSpeed / type=kernel;
    xaxis label="Top Speed (mph)";
    yaxis label="Frequency";
run;

/* numlength distribution */
proc sgplot data=rcoaster;
    histogram numlength;
    density numlength / type=kernel;
    xaxis label="Length (feet)";
    yaxis label="Frequency";
run;

*Panel scatter: Length vs TopSpeed by Scale;
proc sgpanel data=rcoaster;
    panelby Scale / columns=4;
    scatter x=numlength y=TopSpeed;
    colaxis label="Length (feet)";
    rowaxis label="Top Speed (mph)";
run;


*Filtered panel plot (Length < 1000 ft);
proc sgpanel data=rcoaster;
    where numlength < 1000;
    panelby Scale / columns=4;
    scatter x=numlength y=TopSpeed;
    colaxis label="Length (feet)";
    rowaxis label="Top Speed (mph)";
run;

****************************************;
*Summaries using categorical variables;
*****************************************;


*By Scale: Mean/Median for TopSpeed and numlength;
proc means data=rcoaster n mean median;
    class Scale;
    var TopSpeed numlength;
run;

*By Type (Steel vs Wood): Mean/Median for TopSpeed and numlength;
proc means data=rcoaster n mean median;
    class Type;
    var TopSpeed numlength;
run;

*By Design: Mean/Median for TopSpeed and numlength;


*Correlation analysis (PROC CORR);
proc corr data=rcoaster pearson nosimple;
    var TopSpeed numlength Drop MaxHeight Duration;
run;