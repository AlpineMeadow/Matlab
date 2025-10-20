function rgbTriplet = getColorTriplet(color)

%This function will return the color triplet rgb color values.  This can be
%used to pull out colors for plotting lots of different lines or data
%points. 

%The color string should be entered as a string with no spaces. 
%Matlab will search a string and use spaces but the file I used to contain
%the colors has no spaces in the color names.
%Example : red = getColorTriplet('red') or 
%plot(x, y, 'Color', getColorTriplet('red'))


%First convert the input color to lower case.
color = lower(color);

%First generate the filename.
fileName = '/SS1/Matlab/rgbcolors.txt';

%Read in the file as a table.
table = readtable(fileName);

%Lets remove the last variable.
colorTable = removevars(table, 'Var5');

%Now get the rgb triplets into an array.  We divide by 255 because matlab
%wants these value to range between 0 and 1 and the largest value in this
%table is 255.
rgbTriplets = [colorTable.Var1/255 colorTable.Var2/255 colorTable.Var3/255];

%Now generate the color names.
colorName = lower(string(colorTable.Var4));

%Now find the colorg
colorIndex = find(colorName == color);

%Check to see if the color exists.
if length(colorIndex) == 0
    disp("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%")
    disp(' ')
    disp(['The color you entered : "', ...
        color, '" does not exist in the table']);
    disp(' ')
    disp("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%")
end

%Now return the rgb color triplet.
rgbTriplet = rgbTriplets(colorIndex, :);

end  %End of the function getColorTriplet.m