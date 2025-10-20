%Find a way to easily average a set of array sections without looping.

clearvars;
close all;
fclose('all'); 

%Set the length of the array.
arrayLength = 100;

%Now generate an array of numbers from 1 : arrayLength;
A = linspace(1,arrayLength);

%Create a variable that will set the number of elements to average.
averageLength = 5;

%Create a vector that holds the resulting average.
averageA = zeros(1, fix(arrayLength/averageLength));

%Loop over the array.
for index = 1 : averageLength : arrayLength
    averageA(fix(index/averageLength) + 1) = mean(A(index : index + averageLength - 1));
end


joe = 1