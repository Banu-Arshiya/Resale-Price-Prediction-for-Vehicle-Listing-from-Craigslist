/* Simulated listings with the same variable names as gproject.sas (98 rows, under the 100-row anonymous cap). */
data usedcars7;
  length manufacturer $8;
  do i = 1 to 98;
    if i <= 60 then do; manufacturer = 'ford';   logPrice = 9.60 + mod(i, 5) * 0.05; end;
    else if i <= 85 then do; manufacturer = 'toyota'; logPrice = 9.80 + mod(i, 5) * 0.05; end;
    else do; manufacturer = 'bmw'; logPrice = 10.40 + mod(i, 5) * 0.05; end;
    output;
  end;
  drop i;
run;

/* What the bar shows today: vbar ... / response=logPrice with no STAT= uses SUM. */
proc sgplot data=usedcars7;
  vbar manufacturer / response=logPrice nostatlabel;
  title "Before: bar height = sum of logPrice";
run;

/* What the title says: the typical logPrice per manufacturer. */
proc sgplot data=usedcars7;
  vbar manufacturer / response=logPrice stat=mean nostatlabel;
  title "After: bar height = mean of logPrice";
run;

/* The numbers behind the two charts. */
proc sql;
  select manufacturer,
         count(*)      as n,
         sum(logPrice) as bar_before format=8.2,
         mean(logPrice) as bar_after format=8.2
  from usedcars7
  group by manufacturer
  order by bar_before desc;
quit;
