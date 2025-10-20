function boundingBox = getBoundingBox(hotPixelX, hotPixelY, maxXPixels, ...
    maxYPixels, boundingBoxXSize, boundingBoxYSize)

%This function will return a structure containing the coordinates of a
%bounding box around the "hot pixel" as determined by some process.  

%The function will need the actual location of the hot pixel in terms of
%the x- and y-coordinate.  These variables are given as hotPixelX and
%hotPixelY.

%The function needs to size of the actual image(typically this would be
%720x1280 but we may decide to change that so I have included those sizes
%as input variables.  These are the variables : maxXPixels and maxYPixels.

%The function also can generate different size bounding boxes depending on
%the user's needs.  These variables are given as boundingBoxXSize and
%boundingBoxYSize.

%The output is a structure with the following fields : 
%upperLeft which holds the [x,y] coordinates of the upper left corner of
%the bounding box.
%upperRight which holds the [x,y] coordinates of the upper right corner of
%the bounding box.
%lowerLeft which holds the [x,y] coordinates of the lower left corner of
%the bounding box.
%LowerRight which holds the [x,y] coordinates of the lower right corner of
%the bounding box.

%First make sure that the hot pixel locations are actually integers.  We do
%not know how the hot pixel values are determined.  We will round here but
%we do not need to, that is just what I have chosen.  We could fix or floor
%as well.  My suspicion is that this is not the biggest source of error.
hotPixelX = round(hotPixelX);
hotPixelY = round(hotPixelY);

%Next check to see that the hot pixel is within the confines of the image.
if hotPixelX < 0 
    disp('The x-coordinate of the hot pixel is less than zero')
    disp(['x-coordinate : ', hotPixelX])
end

if hotPixelX > maxXPixels 
    disp(['The x-coordinate of the hot pixel is greater than the', ...
        'maximum size of the image'])
    disp(['x-coordinate : ', hotPixelX])
end

if hotPixelY < 0 
    disp('The y-coordinate of the hot pixel is less than zero')
    disp(['y-coordinate : ', hotPixelY])
end

if hotPixelY > maxYPixels 
    disp(['The y-coordinate of the hot pixel is greater than the', ...
        'maximum size of the image'])
    disp(['y-coordinate : ', hotPixelY])
end

%Calculate the x-coordinates of the bounding box.
xLeft = hotPixelX - boundingBoxXSize;
xRight = HotPixelX + boundingBoxXSize;

%Check to see that the bounding coordinates are not beyond the image size. 
if xLeft < 0
    xLeft = 0
end

if xRight > maxXPixels
    xRight = maxXPixels
end

%Calculate the y-coordinates of the bounding box.
yUp = hotPixelY + boundingBoxYSize;
yDown = hotPixelY - boundingBoxYSize;

%Check to see that the bounding coordinates are not beyond the image size.
if yUp > maxYPixels
    yUp = maxYPixels
end

if yDown < 0
    yDown = 0
end

%Now fill the structure.
boundingBox.upperLeftCoordinates = [xLeft, yUp];
boundingBox.upperRightCoordinates = [xRight, yUp];
boundingBox.lowerLeftCoordinates = [xLeft, yDown];
boundingBox.lowerRightCoordinates = [xRight, yDown];

end  %End of the function getBoundingBox.m