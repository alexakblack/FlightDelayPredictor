function dispAirportData(airport, avgDelay, onTimePct, flightsByHour)

fprintf("Average Delay at %s (min): %.0f\n", airport, avgDelay);
fprintf("Percentage of Flights departing on time from %s: %.2f\n", airport, onTimePct*100);

%determinie if there are hour(s) when there are no flights
idxs = find(flightsByHour == 0);
for i = 1:length(idxs)
    idxs(i) = idxs(i)-1;
end
if ~isempty(idxs)
    if isscalar(idxs)
        fprintf("There are no flights during the hour: ");
        disp(idxs);
    else
        fprintf("There are no flights during the following hours:")
        disp(idxs.');
    end
else
    fprintf("There are flights departing during all hours.");
end