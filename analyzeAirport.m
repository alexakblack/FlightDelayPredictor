function [delayResults, avgByHour, flightsByHour,  onTimePct, avgDelay] = analyzeAirport(data, airport)

% checks to see if input airport is in dataset
isOrigin = strcmpi(data.ORIGIN, airport);
dataSubset = data(isOrigin,:);

% convert departure time to hour
depData = dataSubset.DEP_TIME;
n = height(dataSubset);
depHour = zeros(n,1);
for i = 1:n
    dataTime = depData(i);
    if isnumeric(dataTime)
        h = floor(dataTime/100);
    else
        % if no given departure time (ie cancelled flight) set to 0 for
        % calculation purposes
        h = 0;
    end
    depHour(i) = h;
end
% get delay stats
depDelay = dataSubset.DEP_DELAY_NEW;

% Remove invalid delays (cancelled flights may have NaNs)
valid = ~isnan(depDelay);
depDelay = depDelay(valid);
avgDelay =  mean(depDelay);
depHour = depHour(valid);
dataSubset = dataSubset(valid,:);

% Find average departure delays by hour
avgByHour = zeros(24,1);
flightsByHour = zeros(24,1);
for hour = 0:23
    idx = (depHour==hour);
    flightsByHour(hour+1) = sum(idx);
    if flightsByHour(hour+1)>0
        avgByHour(hour+1) = mean(depDelay(idx));
    else
        avgByHour(hour+1) = 0;
    end
end

% Delay causes data
weatherDelay = dataSubset.WEATHER_DELAY;
carrierDelay = dataSubset.CARRIER_DELAY;
nasDelay = dataSubset.NAS_DELAY;
lateDelay = dataSubset.LATE_AIRCRAFT_DELAY;

% calculate percentages for delays
sumDelays = sum(weatherDelay>0)+sum(carrierDelay>0)+sum(nasDelay>0)+sum(lateDelay>0);
pctWeather = sum(weatherDelay>0)/sumDelays;
pctCarrier = sum(carrierDelay>0)/sumDelays;
pctNas = sum(nasDelay>0)/sumDelays;
pctLate = sum(lateDelay>0)/sumDelays;
% if arrival delay < 10 minutes, considered on time
onTimeCount = sum(dataSubset.ARR_DELAY <= 10);
onTimePct = onTimeCount / height(dataSubset);

% create results table
delayResults = [pctWeather; pctCarrier; pctNas; pctLate];
