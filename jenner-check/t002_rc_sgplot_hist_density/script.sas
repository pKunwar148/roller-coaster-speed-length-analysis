/* TopSpeed distribution: histogram with a kernel-density overlay,
   showing the right-skewed shape of top speed.
   Adapted from RollerCosterAnalysis.sas (PROC SGPLOT histogram +
   density on TopSpeed), with an inline sample standing in for the CSV. */

/* Inline sample of the 635USrollercoasters dataset (stratified across
   Scale and Type, with NA values preserved as SAS missings). Length is
   read as character so the author's numlength conversion is reproduced
   exactly. */
data rcoaster_raw;
    length Coaster $48 Scale $12 Type $8 Design $16 length $9;
    infile datalines dlm='|' dsd missover;
    input Coaster $ TopSpeed MaxHeight Scale $ Type $ Design $ Drop length $ Duration;
    datalines;
Adrenaline Peak|45|72|Extreme|Steel|Sit Down|70|1050|66
Afterburn|62|113|Extreme|Steel|Inverted|110|2956|167
Aftershock|65.6|191.6|Extreme|Steel|Inverted|177|1204|92
Alpengeist|67|195|Extreme|Steel|Inverted|170|3828|190
Anaconda|50|128|Extreme|Steel|Sit Down|144|2700|110
Apollo's Chariot|73|170|Extreme|Steel|Sit Down|210|4882|135
Banshee|68|167|Extreme|Steel|Inverted|150|4124|160
Batman - The Dark Knight|55|117.8|Extreme|Steel|Sit Down|110.3|2600|140
Batman The Ride|50|105|Extreme|Steel|Inverted|84.5|2700|120
Batman The Ride|38|120|Extreme|Steel|Wing|55|1019|144
Batman The Ride|50|105|Extreme|Steel|Inverted|84.5|2700|120
Batman The Ride|50|100|Extreme|Steel|Inverted|84.5|2700|120
American Eagle|66|127|Extreme|Wood|Sit Down|147|4650|143
Apocalypse the Ride|50.1|95|Extreme|Wood|Sit Down|87.3|2877|180
Arkansas Twister|50|95|Extreme|Wood|Sit Down|92|3340|123
Beast|64.8|110|Extreme|Wood|Sit Down|141|7359|250
Boardwalk Bullet|51|96|Extreme|Wood|Sit Down|92|3236|120
Boss|66.3|122|Extreme|Wood|Sit Down|150|4631|186
Boulder Dash|60|110|Extreme|Wood|Sit Down|115|4725|150
Cheetah|52|92|Extreme|Wood|Sit Down|90|2680|126
Comet|55|95|Extreme|Wood|Sit Down|87|4197|120
Comet|50|84|Extreme|Wood|Sit Down|78|3360|105
Cyclops|58|70|Extreme|Wood|Sit Down|75|1900|60
El Toro|70|181|Extreme|Wood|Sit Down|176|4400|102
Air Grover|22|25|Family|Steel|Sit Down|22.5|628|47
Barnstormer|25|30|Family|Steel|Sit Down|20|.|60
Barnyard Dance|.|14|Family|Steel|Sit Down|.|190|.
Bat|26|48.6|Family|Steel|Inverted|.|1122.1|90
Bear Trax|15|15|Family|Steel|Sit Down|12|380|52
Black Diamond|12|35|Family|Steel|Sit Down|.|.|230
Blazin' Buckaroo|15|16|Family|Steel|Sit Down|13|337|.
Blazing Fury|22|22|Family|Steel|Sit Down|.|1520|189
Bobsleds|23|31|Family|Steel|Sit Down|16|1240|89
Bombora|31|45|Family|Steel|Sit Down|.|1040|71
Bubbles The Coaster|.|16|Family|Steel|Sit Down|.|.|84
Canyon Blaster|10|8|Family|Steel|Sit Down|6|416|52
Blue Streak|50|87|Family|Wood|Sit Down|79|2900|140
Coastersaurus|32|40|Family|Wood|Sit Down|.|1365|50
Comet|25|37|Family|Wood|Sit Down|25|1300|84
Dragon Coaster|45|80|Family|Wood|Sit Down|60|3400|120
Kentucky Flyer|35|47|Family|Wood|Sit Down|44|1288|.
Kiddy Coaster|.|18|Family|Wood|Sit Down|10|300|73
Lil' Dipper|.|17|Family|Wood|Sit Down|8|450|65
Little Dipper|25|28|Family|Wood|Sit Down|20|700|50
Meteor|20|28|Family|Wood|Sit Down|20|900|50
Oscar's Wacky Taxi|34|43|Family|Wood|Sit Down|39|1205|117
Pegasus|30|60|Family|Wood|Sit Down|45|1600|73
Rollo Coaster|25|27|Family|Wood|Sit Down|25|900|75
Dinosaur Canyon|.|8|Kiddie|Steel|Sit Down|.|.|154
Dragon Coaster|8|9|Kiddie|Steel|Sit Down|.|.|45
Flying Dragon|8|11|Kiddie|Steel|Sit Down|8|280|90
Freeway Coaster|.|16|Kiddie|Steel|Sit Down|13|280|57
Kiddie Coaster|.|18|Kiddie|Steel|Sit Down|10|300|73
Kiddie Coaster|.|18|Kiddie|Steel|Sit Down|10|300|73
Lil Dipper Roller Coaster|7|12|Kiddie|Steel|Sit Down|6|280|50
Lil' Phantom|15|7|Kiddie|Steel|Sit Down|6|154|30
Little Coaster|7|12|Kiddie|Steel|Sit Down|6|280|50
Little Dipper|7|12|Kiddie|Steel|Sit Down|6|280|50
Little Dipper|7|12|Kiddie|Steel|Sit Down|6|280|50
Little Dipper|7|12|Kiddie|Steel|Sit Down|6|280|50
Jack Rabbit|50|60|Kiddie|Wood|Sit Down|75|2130|115
Adventure Express|35|63|Thrill|Steel|Sit Down|47|2963|140
Alpine Bobsled|35|64|Thrill|Steel|Bobsled|20|1490|100
Apple Zapple|35|51.8|Thrill|Steel|Sit Down|49.8|1312.3|87
Avalanche|35|69|Thrill|Steel|Bobsled|12|1906|90
Back Lot Stunt Coaster|40|45.2|Thrill|Steel|Sit Down|31.2|1960|64
Backlot Stunt Coaster|40|45.2|Thrill|Steel|Sit Down|31.2|1960|64
Barracuda|.|25|Thrill|Steel|Sit Down|.|1200|49
Bat|51|78|Thrill|Steel|Suspended|70|2352|112
Big Bad John|37|32|Thrill|Steel|Sit Down|41|2349|180
Big Thunder Mountain Railroad|28|.|Thrill|Steel|Sit Down|.|2671|.
Big Thunder Mountain Railroad|36|45|Thrill|Steel|Sit Down|35|2780|210
Big Timber Log Ride|30|50|Thrill|Steel|Sit Down|40|.|330
American Thunder|48|82|Thrill|Wood|Sit Down|80|2713|110
Big Dipper|.|50|Thrill|Wood|Sit Down|35|.|100
Blue Streak|40|78|Thrill|Wood|Sit Down|72|2558|105
Cannon Ball|50|70|Thrill|Wood|Sit Down|70|2272|94
Classic Coaster|50|55|Thrill|Wood|Sit Down|52|2650|105
Cornball Express|45|55|Thrill|Wood|Sit Down|78|2100|93
Cyclone|55|80|Thrill|Wood|Sit Down|80|2800|120
Cyclone|60|75|Thrill|Wood|Sit Down|58.6|2850.3|110
Flying Turns|24|50|Thrill|Wood|Bobsled|.|1300|113
Giant Dipper|55|70|Thrill|Wood|Sit Down|65|2640|112
Giant Dipper|55|73|Thrill|Wood|Sit Down|62|2600|113
Hoosier Hurricane|51|77|Thrill|Wood|Sit Down|98|2891|136
;
run;

/* Convert Length (character) to numlength (numeric) */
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
