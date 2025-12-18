function prediction = predictDelay(data, airport, airline, flightTime)

% Check to see if time input is valid
if 0>flightTime || flightTime>23
    disp("Time of departure is incorrect.");
    return
end

% filter by airport and airline
airportFilter = strcmpi(data.ORIGIN, airport);
airlineFilter = strcmpi(data.OP_UNIQUE_CARRIER, airline);

% convert time into hours and make time filter
depData = data.DEP_TIME;
n = height(data);
h = zeros(n,1);
for i = 1:n
    val = depData(i);
    if isnumeric(val)
        h(i) = floor(val/100);
    else
        s = string(val);
        h(i) = str2double(extractBefore(s, strlength(s)-1));
    end
end
hourFilter = (h==flightTime);

filter = airportFilter & airlineFilter & hourFilter;

%new array with given airport, airline, and time filter
delays = data.DEP_DELAY_NEW(filter);

if isempty(delays)
    disp("Not enough data to predict delay.")
    return
else
    prediction = mean(delays,'omitnan');
end

fprintf('Your flight from %s on %s airline at hour %d\nwill have an approximate delay of %.0f minutes.\n', airport, airline, flightTime, prediction);
