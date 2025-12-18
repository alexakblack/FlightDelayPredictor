function plotAirportData(delayResults, avgByHour, airport)

% Bar graph of delay by hour
 bar(0:23, avgByHour, 'FaceAlpha', .9);
 xlabel('Scheduled Departure Hour');
 ylabel('Average Departure Delay (min)');
 title(sprintf('Average Departure Delay by Hour: %s', airport));
 subtitle('January 2025 - July 2025');
 grid on;

% Pie graph of delay causes
figure;
causeLabels = {'Weather','Carrier','National Air System','Late Aircraft'};
delayResults = delayResults.';
piechart(delayResults,causeLabels);
title(sprintf("Delay Cause Distribution: %s", airport))


