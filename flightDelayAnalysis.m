clear;
clc;
close all;

inputData = readtable('T_ONTIME_REPORTING.csv');
airport = upper(input('Enter 3 letter origin airport code (example: DEN): ','s'));
airline = upper(input('Enter 2 letter airline code (example: AA for American Airlines): ', 's'));
flightTime = input('Enter hour of flight departure (0-24): ', 's');
flightTime = str2double(flightTime);

[delayResults, avgByHour, flightsByHour, onTimePct, avgDelay] = analyzeAirport(inputData, airport);

predictDelay(inputData, airport, airline, flightTime);

plotAirportData(delayResults, avgByHour, airport);

dispAirportData(airport, avgDelay, onTimePct, flightsByHour);