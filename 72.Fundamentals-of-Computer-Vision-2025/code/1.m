clc;
clear;
close all;

% Mouse-move callback (defined before use: Octave scripts define functions in order).
% Shows the pixel under the cursor, like MATLAB's imtool pixel info.
function showPixelValue(fig, img)
    ax = get(fig, 'CurrentAxes');
    point = get(ax, 'CurrentPoint');
    col = round(point(1, 1));
    row = round(point(1, 2));
    if row >= 1 && row <= size(img, 1) && col >= 1 && col <= size(img, 2)
        title(ax, sprintf('Pixel (x=%d, y=%d)  value = %.3f', col, row, img(row, col)));
    end
end

% The 'image' package provides im2double and the image processing functions;
% ~/.octaverc already loads it, this keeps the script self-contained.
pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'car.jpg');

% imread always returns integers for JPEG/PNG files (uint8: 0..255).
% im2double rescales to double in 0..1: 0 = black, 1 = white. In double,
% subtraction can go negative instead of being clipped to 0.
image1 = im2double(imread(imagePath));

% figure('Name', 'Car image');
% imshow(image1);
% title('Orange Lamborghini in the forest');

image1 = rgb2gray(image1); % Convert to grayscale (stays double, 0..1)

% figure('Name', 'Grayscale car image');
% imshow(image1);

image2 = image1;
image2(1000:1500, 1000:1500) = 1; % white square: 1 = white for double images

% Subtraction: in double, image1 - image2 is negative inside the square,
% so abs gives the real absolute difference.
absolute_diff = abs(image1 - image2);

% Hover over the image: the title shows (x, y) and the pixel value
% (1.000 inside the white square).
fig = figure('Name', 'Grayscale car image with a white square');
imshow(image2);
title('Hover over the image to see pixel values');
set(fig, 'WindowButtonMotionFcn', @(src, ~) showPixelValue(src, image2));

figure('Name', 'Image subtraction');
subplot(1, 3, 1); imshow(image1);        title('Original');
subplot(1, 3, 2); imshow(image2);        title('Masked');
subplot(1, 3, 3); imshow(absolute_diff); title('Absolute difference');

% Keep the Octave task alive until the hover figure is closed.
waitfor(fig);
